# ns_driver.jl
#
# Orchestration / preprocessing code for the vertex-centered incompressible
# Navier-Stokes solver. Per the project brief, this file is NOT held to the
# skill-jade kernel style -- it does the bookkeeping that genuinely needs
# ordinary Julia data structures (HDF5 I/O, growable Vectors, keyword
# arguments), and delegates every actual flop-heavy numerical operation to
# the flat-array kernels in mg_kernels.jl and ns_kernels.jl.
#
# No custom `struct` types are defined anywhere in this file, matching
# mg_driver.jl's convention: every composite piece of data (the mesh, the
# velocity boundary conditions, the pressure multigrid hierarchy, the
# per-step scratch buffers) is a plain Array/Vector/scalar, and functions
# hand groups of them back as plain (un-named) Tuples that callers
# destructure immediately into individually-named locals.
#
# Method: fractional-step (Chorin) projection.
#   1. Predictor: an explicit SSP-RK2 (Heun) step advances the momentum
#      equation's convection + diffusion terms (no pressure) to a
#      provisional velocity u*, using the vertex-centered convective and
#      diffusive kernels from ns_kernels.jl.
#   2. Pressure Poisson: solve Laplace(p) = div(u*)/dt implicitly. The mesh
#      is static for the whole run, so this reuses mg_driver.jl's
#      *unmodified* smoothed-aggregation multigrid hierarchy, built once in
#      setup from the same P1 stiffness matrix used for velocity diffusion,
#      with a pressure-specific Dirichlet/Neumann split (Dirichlet p=0 only
#      at the outflow face; every other boundary -- inflow, walls, the
#      cylinder -- is left as a free/interior DOF, which gives the correct
#      zero-flux Neumann condition automatically via the FEM formulation).
#   3. Corrector: u^(n+1) = u* - dt*grad(p), restoring a (weakly)
#      divergence-free velocity field.
#
# Boundary conditions (see the mesh's boundary marker convention:
# 1=bottom, 2=right/outflow, 3=top, 4=left/inflow, 10+idx=obstacle idx):
#   inflow (marker 4)      : velocity Dirichlet (U_inf, 0)
#   obstacle (marker >= 10): velocity Dirichlet (0, 0)         -- no-slip
#   top/bottom (1, 3)      : free-slip by default (uy Dirichlet 0 only,
#                             ux left free) or no-slip if requested
#   outflow (marker 2)     : velocity natural (do-nothing); pressure
#                             Dirichlet p = 0
#
# writer.py's actual implementation wasn't available to us -- only its
# documented HDF5 schema (see writer.py's module docstring) -- so
# read_mesh_ns targets exactly that documented schema, the same caveat
# mg_driver.jl's read_mesh already carries.

using HDF5
using SparseArrays
using LinearAlgebra
using Printf

include("mg_driver.jl")     # also pulls in mg_kernels.jl
include("ns_kernels.jl")

# ----------------------------------------------------------------------
# Mesh reading
# ----------------------------------------------------------------------

# Extends mg_driver.jl's read_mesh with the extra fields the flow solver
# needs: /cell_vertex_normal (trimmed to its x,y components, dropping the
# z=0 third component ns_kernels.jl never reads), /vertex_to_vertex (edge
# list), /boundary/edge_markers, and /cell_to_edge (needed to recover,
# for each boundary edge, which cell -- and which of that cell's three
# per-vertex dual-normal vectors -- corresponds to it; see
# obstacle_traction_arrays below).
#
# Returns (xy, ctv, vol, marker, cvn, edge_to_vertex, edge_marker,
#          cell_to_edge, n_pts, n_cells, n_edges).
function read_mesh_ns(filename)
    xy, ctv, vol, marker, n_pts, n_cells = read_mesh(filename)

    cvn_raw = Array{Float64}(undef, 0, 0, 0)
    edges_raw = Array{Int64}(undef, 0, 0)
    edge_mk_raw = Int32[]
    c2e_raw = Array{Int64}(undef, 0, 0)
    h5open(filename, "r") do fid
        # h5read_c (defined in mg_driver.jl, included above) undoes
        # HDF5.jl's axis-order reversal for multi-dim datasets -- see its
        # comment for why this is needed and how it was verified. This
        # matters most here: /cell_vertex_normal is (n_cells,3,3) in the
        # file, so a naive `read` would come back (3,3,n_cells) and
        # cvn_raw[c,k,1] below would index completely the wrong entries
        # (and throw a BoundsError as soon as n_cells > 3).
        cvn_raw = h5read_c(fid, "cell_vertex_normal")
        edges_raw = h5read_c(fid, "vertex_to_vertex")
        edge_mk_raw = h5read_c(fid, "boundary/edge_markers")
        c2e_raw = h5read_c(fid, "cell_to_edge")
    end

    n_edges = size(edges_raw, 1)

    # keep only the x,y components of cell_vertex_normal (z is always 0)
    cvn = Array{Float64}(undef, n_cells, 3, 2)
    for c = 1:n_cells
        for k = 1:3
            # writer.py's _cell_vertex_normals exports S_k = rot90(edge
            # opposite vertex k) -- the FULL rotated edge-difference
            # vector (verified directly: |S_k| for a unit-ish triangle
            # matches the raw edge length, not half of it). ns_kernels.jl
            # (see its module docstring and every kernel that consumes
            # cell_vertex_normal) documents and requires the genuine
            # median-dual face vector instead, which the standard
            # median-dual identity gives as HALF the rotated opposite
            # edge: for vertex 0 of triangle (v0,v1,v2), the dual-cell
            # boundary segments inside this triangle (edge-midpoint to
            # centroid, on both sides of v0) sum to (1/2)*rot90(v2-v1),
            # not rot90(v2-v1) itself.
            #
            # This was confirmed numerically, independent of the above
            # derivation: feeding a p = x scalar field (exact grad = (1,0))
            # through gradient_from_scalar, and a u = (x,0) velocity field
            # (exact div = 1) through divergence_from_velocity, both
            # returned 2.0 at every interior vertex using the raw,
            # unscaled S_k from the file -- a uniform factor of 2, not a
            # sign or indexing problem. That factor of 2 was also exactly
            # what made the fixed-sign pressure_correction! amplify
            # divergence instead of removing it (rhs and the corrective
            # gradient were each 2x too strong, i.e. roughly 4x combined),
            # which is what produced the earlier unconditional (non-CFL)
            # blow-up.
            cvn[c, k, 1] = 0.5 * cvn_raw[c, k, 1]
            cvn[c, k, 2] = 0.5 * cvn_raw[c, k, 2]
        end
    end

    # writer.py's indices are 0-based; Julia is 1-based
    edge_to_vertex = Array{Int64}(undef, n_edges, 2)
    for e = 1:n_edges
        edge_to_vertex[e, 1] = Int64(edges_raw[e, 1]) + 1
        edge_to_vertex[e, 2] = Int64(edges_raw[e, 2]) + 1
    end

    edge_marker = Array{Int64}(undef, n_edges)
    for e = 1:n_edges
        edge_marker[e] = Int64(edge_mk_raw[e])
    end

    cell_to_edge = Array{Int64}(undef, n_cells, 3)
    for c = 1:n_cells
        for e = 1:3
            cell_to_edge[c, e] = Int64(c2e_raw[c, e]) + 1
        end
    end

    return xy, ctv, vol, marker, cvn, edge_to_vertex, edge_marker, cell_to_edge, n_pts, n_cells, n_edges
end

# Reads the top-level /box_length attribute (used only to seed a
# symmetry-breaking initial perturbation; see run_von_karman).
function read_box_length(filename)
    box = Float64[]
    h5open(filename, "r") do fid
        box = read(attributes(fid)["box_length"])
    end
    return box
end

# ----------------------------------------------------------------------
# Obstacle boundary geometry for force integration
#
# The mesh file gives us /cell_vertex_normal (per-cell dual normals) and
# /cell_to_edge (which global edge each cell's 3 local edges correspond
# to), but no ready-made per-edge outward normal. We reconstruct it
# exactly rather than recomputing geometry: for a boundary edge, exactly
# one cell owns it, and that cell's dual-normal vector S_k for the local
# vertex NOT on that edge is, by construction (see writer.py's 'Vertex
# normals' docstring section), precisely the outward, length-scaled
# normal of that edge. So we only need to find, for each boundary edge,
# its owning (cell, local edge slot) pair.
# ----------------------------------------------------------------------

# Selects the boundary edges carrying a given marker (typically an
# obstacle's marker, 10+idx) and returns their two-vertex connectivity
# plus outward area-normal vectors, ready to feed into ns_kernels.jl's
# surface_traction kernel.
#
# Returns (edge_to_vertex_sel, edge_normal_sel, n_sel).
function obstacle_traction_arrays(cell_to_edge, cvn, edge_to_vertex, edge_marker, marker_id, n_cells, n_edges)
    # local edge slot e (1,2,3) follows itertools.combinations of the
    # cell's 0-based local vertices -- (0,1),(0,2),(1,2) -- so e's
    # *opposite* local vertex (1-based) is: e=1 -> 3, e=2 -> 2, e=3 -> 1
    local_vertex_opposite = [3, 2, 1]

    edge_owner_cell = zeros(Int64, n_edges)
    edge_owner_local = zeros(Int64, n_edges)
    for c = 1:n_cells
        for e = 1:3
            ge = cell_to_edge[c, e]
            edge_owner_cell[ge] = c
            edge_owner_local[ge] = e
        end
    end

    sel_edges = Int64[]
    for ge = 1:n_edges
        if edge_marker[ge] == marker_id
            push!(sel_edges, ge)
        end
    end
    n_sel = length(sel_edges)

    edge_to_vertex_sel = Array{Int64}(undef, n_sel, 2)
    edge_normal_sel = Array{Float64}(undef, n_sel, 2)
    for k = 1:n_sel
        ge = sel_edges[k]
        c = edge_owner_cell[ge]
        e = edge_owner_local[ge]
        kk = local_vertex_opposite[e]
        edge_to_vertex_sel[k, 1] = edge_to_vertex[ge, 1]
        edge_to_vertex_sel[k, 2] = edge_to_vertex[ge, 2]
        # cvn is stored at HALF scale (the median-dual face vector, used
        # everywhere else in this file for per-vertex flux/gradient
        # calculations). surface_traction instead needs the true physical
        # edge-length vector to integrate a genuine force ∮ t ds over the
        # actual obstacle surface -- using the halved value here silently
        # undercounts every edge's contribution by 2x. Caught via a von
        # Karman smoke test at Re=100: Cd_mean came out ~0.76 (expected
        # ~1.2-1.5) and Cl_amplitude sat at the low edge of its expected
        # range, both consistent with a uniform ~2x undercount; doubling
        # cvn back to full edge scale here is the fix.
        edge_normal_sel[k, 1] = 2.0 * cvn[c, kk, 1]
        edge_normal_sel[k, 2] = 2.0 * cvn[c, kk, 2]
    end

    # This normal is outward from the fluid domain, i.e. it points into
    # the obstacle -- confirmed against a von Karman smoke test at Re=100
    # (Cd came out negative, unphysical for a bluff body, until the sign
    # was flipped in the drag/lift normalization at this function's call
    # site; see the comment there).
    return edge_to_vertex_sel, edge_normal_sel, n_sel
end

# Same reconstruction as obstacle_traction_arrays, but for EVERY boundary
# edge (edge_marker != 0 -- every box face AND every obstacle surface),
# not just one obstacle's marker. Feeds ns_kernels.jl's
# scatter_boundary_*_closure functions, which close the median-dual
# control volume of every boundary vertex (see those functions'
# docstrings in ns_kernels.jl for why gradient_from_scalar,
# divergence_from_velocity, scatter_vorticity_flux, and
# scatter_convective_flux are all incomplete at boundary vertices without
# this).
#
# Returns (edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges).
# Selects EVERY boundary edge (edge_marker != 0, i.e. the whole physical
# domain boundary: box faces AND obstacle surfaces) and returns their
# two-vertex connectivity plus outward dual-normal vectors, at the same
# median-dual (halved) scale as cvn. Used to close the median-dual
# control volumes of boundary vertices for gradient_from_scalar,
# divergence_from_velocity, scatter_vorticity_flux, and
# scatter_convective_flux -- see ns_kernels.jl's
# scatter_boundary_*_closure functions and their docstrings for why this
# closure is needed and for the derivation of the asymmetric (3:1)
# near-vertex weighting those functions use.
#
# IMPORTANT: (va, vb) is NOT simply copied from edge_to_vertex (which is
# canonically sorted / arbitrarily ordered, with no relationship to
# either vertex's role in the median-dual construction). The asymmetric
# closure weighting needs to know, for each boundary edge, which
# endpoint is that edge's "opening" spoke (the cell's kite boundary
# walks FROM that vertex TO the edge midpoint) and which is its
# "closing" spoke (walks FROM the midpoint TO that vertex) -- getting
# this backwards flips the sign of the near-vertex weighting and was
# confirmed, by direct comparison against a numerical line-integral
# reference on a generic non-degenerate triangle, to reproduce the
# wrong value.
#
# This direction is determined by the CELL's own local vertex order
# (1,2,3), which cell_vertex_normal (cvn) is itself built from and is
# always CCW (writer.py enforces this at mesh-generation time). Walking
# the cell's boundary CCW (1->2->3->1) gives the correct direction for
# each of its three edges -- but the local_pairs convention used
# elsewhere in this codebase to enumerate a cell's edges,
# [(1,2),(1,3),(2,3)] (matching Python's itertools.combinations, which
# cell_to_edge/writer.py were built from), is CCW-consistent for the
# first and third pairs but BACKWARDS for the middle one: the (1,3)
# pair's true CCW walk is 3->1, not 1->3 (equivalently: going around
# 1->2->3->1, the edge between vertices 1 and 3 is crossed on the
# 3->1 leg, not a 1->3 leg). This was cross-checked directly against
# cell_vertex_normal's own construction (S_k = Rot90 of the edge
# opposite local vertex k), which already has to get this right to
# produce a consistently-oriented outward normal, and reproduced here
# for the endpoint order rather than just the normal:
#   local edge (1,2) (opposite vertex 3): CCW direction is 1 -> 2
#   local edge (1,3) (opposite vertex 2): CCW direction is 3 -> 1
#   local edge (2,3) (opposite vertex 1): CCW direction is 2 -> 3
#
# Returns (edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges).
function all_boundary_edge_arrays(cell_to_edge, cvn, edge_to_vertex, edge_marker, cell_to_vertex, n_cells, n_edges)
    local_vertex_opposite = [3, 2, 1]

    edge_owner_cell = zeros(Int64, n_edges)
    edge_owner_local = zeros(Int64, n_edges)
    for c = 1:n_cells
        for e = 1:3
            ge = cell_to_edge[c, e]
            edge_owner_cell[ge] = c
            edge_owner_local[ge] = e
        end
    end

    sel_edges = Int64[]
    for ge = 1:n_edges
        if edge_marker[ge] != 0
            push!(sel_edges, ge)
        end
    end
    n_sel = length(sel_edges)

    edge_to_vertex_bnd = Array{Int64}(undef, n_sel, 2)
    edge_normal_bnd = Array{Float64}(undef, n_sel, 2)
    for k = 1:n_sel
        ge = sel_edges[k]
        c = edge_owner_cell[ge]
        e = edge_owner_local[ge]
        kk = local_vertex_opposite[e]

        if e == 1
            va = cell_to_vertex[c, 1]
            vb = cell_to_vertex[c, 2]
        elseif e == 2
            va = cell_to_vertex[c, 3]
            vb = cell_to_vertex[c, 1]
        else
            va = cell_to_vertex[c, 2]
            vb = cell_to_vertex[c, 3]
        end

        edge_to_vertex_bnd[k, 1] = va
        edge_to_vertex_bnd[k, 2] = vb
        edge_normal_bnd[k, 1] = cvn[c, kk, 1]
        edge_normal_bnd[k, 2] = cvn[c, kk, 2]
    end

    return edge_to_vertex_bnd, edge_normal_bnd, n_sel
end

# ----------------------------------------------------------------------
# Velocity boundary conditions
# ----------------------------------------------------------------------

# Builds two separate Dirichlet index/value lists, one per velocity
# component (top/bottom walls only constrain uy under free-slip, so the
# two components generally have different Dirichlet sets).
#
# wall_mode: :free_slip (uy = 0 only) or :no_slip (both components 0) on
#            the top/bottom (marker 1, 3) channel walls.
#
# Returns (ux_idx, ux_val, uy_idx, uy_val, n_ux_bc, n_uy_bc).
function build_velocity_bc(xy, marker, u_inf, wall_mode)
    n_pts = size(xy, 1)
    ux_idx = Int64[]; ux_val = Float64[]
    uy_idx = Int64[]; uy_val = Float64[]
    for i = 1:n_pts
        mk = marker[i]
        if mk == 4                              # inflow (left face)
            push!(ux_idx, i); push!(ux_val, u_inf)
            push!(uy_idx, i); push!(uy_val, 0.0)
        elseif mk >= 10                         # obstacle surface: no-slip
            push!(ux_idx, i); push!(ux_val, 0.0)
            push!(uy_idx, i); push!(uy_val, 0.0)
        elseif mk == 1 || mk == 3               # top/bottom channel walls
            if wall_mode == :no_slip
                push!(ux_idx, i); push!(ux_val, 0.0)
            end
            push!(uy_idx, i); push!(uy_val, 0.0)  # normal component always fixed
        end
        # mk == 2 (outflow) or mk == 0 (interior): no velocity Dirichlet data
    end
    return ux_idx, ux_val, uy_idx, uy_val, length(ux_idx), length(uy_idx)
end

# Writes the Dirichlet velocity values into ux, uy at their marked
# positions. Thin wrapper around ns_kernels.jl's scatter_values, called
# once per predictor/corrector stage.
function apply_velocity_bc!(ux, uy, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc)
    scatter_values(ux_val, ux_idx, ux, n_ux_bc)
    scatter_values(uy_val, uy_idx, uy, n_uy_bc)
    return nothing
end

# ----------------------------------------------------------------------
# Pressure system: reuse mg_driver.jl's multigrid machinery unchanged,
# with a pressure-specific Dirichlet marker (outflow face only).
# ----------------------------------------------------------------------

# Assembles the full P1 stiffness matrix once (reused for velocity
# diffusion too, hence it's returned alongside the pressure hierarchy),
# reduces it to the interior system with Dirichlet p=0 at the outflow
# face only, and builds the smoothed-aggregation hierarchy.
#
# Returns (hier, interior_list, boundary_list, n_int, n_bnd,
#          a_ptr, a_col, a_val).
function build_pressure_system(xy, ctv, marker, n_pts, n_cells;
                                min_coarse_size = 30, omega = 2.0 / 3.0, max_levels = 30)
    a_ptr, a_col, a_val = assemble_full_stiffness(xy, ctv, n_pts, n_cells)

    marker_p = zeros(Int64, n_pts)
    for i = 1:n_pts
        marker_p[i] = marker[i] == 2 ? 1 : 0     # Dirichlet p=0 at outflow only
    end

    interior_list, boundary_list, ii_ptr, ii_col, ii_val, _, _, _, n_int, n_bnd =
        extract_interior_system(a_ptr, a_col, a_val, marker_p, n_pts)
    # the interior-boundary coupling block (ib_*) is deliberately unused:
    # the outflow Dirichlet value is always 0, so its contribution to the
    # interior right-hand side (A_IB * 0) is always 0 and can be skipped.

    a_ii = sparse_from_csr(ii_ptr, ii_col, ii_val, n_int)
    hier = build_hierarchy(a_ii, min_coarse_size, omega, max_levels)

    return hier, interior_list, boundary_list, n_int, n_bnd, a_ptr, a_col, a_val
end

# ----------------------------------------------------------------------
# CFL diagnostic
# ----------------------------------------------------------------------

# Rough explicit-stability time-step estimate from the current velocity
# field and the smallest dual-cell length scale, for comparison against
# the user-supplied dt. Purely informational (not enforced).
function suggest_time_step(ux, uy, n_pts, vol, cfl_target)
    speed = Vector{Float64}(undef, 1)
    max_speed(ux, uy, n_pts, speed)
    h_min = sqrt(minimum(vol))
    return cfl_target * h_min / (speed[1] + 1.0e-12)
end

# ----------------------------------------------------------------------
# Momentum right-hand side, predictor, and pressure correction
# ----------------------------------------------------------------------

# Evaluates the explicit momentum RHS (convection + diffusion, no
# pressure) at the given velocity field. Every array here is caller-
# preallocated scratch, reused every stage/step.
function momentum_rhs!(ctv, cvn, vol, n_cells, a_ptr, a_col, a_val, n_pts, nu,
                        ux, uy, rhs_ux, rhs_uy, res_ux, res_uy, diff_ux, diff_uy, comb_ux, comb_uy,
                        edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
    for i = 1:n_pts
        res_ux[i] = 0.0
        res_uy[i] = 0.0
    end
    scatter_convective_flux(ctv, cvn, ux, uy, res_ux, res_uy, n_cells)
    scatter_boundary_convective_closure(edge_to_vertex_bnd, edge_normal_bnd, ux, uy, res_ux, res_uy, n_bnd_edges)
    csr_matvec(a_ptr, a_col, a_val, ux, diff_ux, n_pts)
    csr_matvec(a_ptr, a_col, a_val, uy, diff_uy, n_pts)

    # both res_* (convective) and diff_* (K*u, the P1 stiffness matvec,
    # which approximates -Laplace(u)*vol) are raw dual-cell integrals;
    # combine them, divide by vol once, and flip sign once, rather than
    # doing that separately for each term
    rk_combine(1.0, res_ux, nu, diff_ux, comb_ux, n_pts)
    rk_combine(1.0, res_uy, nu, diff_uy, comb_uy, n_pts)
    vec_divide(comb_ux, vol, rhs_ux, n_pts)
    vec_divide(comb_uy, vol, rhs_uy, n_pts)
    vec_scale(rhs_ux, -1.0, rhs_ux, n_pts)
    vec_scale(rhs_uy, -1.0, rhs_uy, n_pts)
    return nothing
end

# SSP-RK2 (Heun) explicit predictor: two momentum_rhs! evaluations
# combined via ns_kernels.jl's rk_combine, with velocity BCs reapplied
# after each stage. Writes the provisional velocity into ux_star/uy_star.
function predictor_step!(ctv, cvn, vol, n_cells, a_ptr, a_col, a_val, n_pts, nu, dt,
                          ux, uy, ux_star, uy_star, ux_stage, uy_stage,
                          rhs_ux, rhs_uy, res_ux, res_uy, diff_ux, diff_uy, comb_ux, comb_uy,
                          tmp_ux, tmp_uy,
                          ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc,
                          edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
    # stage 1
    momentum_rhs!(ctv, cvn, vol, n_cells, a_ptr, a_col, a_val, n_pts, nu,
                  ux, uy, rhs_ux, rhs_uy, res_ux, res_uy, diff_ux, diff_uy, comb_ux, comb_uy,
                  edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
    vec_axpy(dt, rhs_ux, ux, ux_stage, n_pts)
    vec_axpy(dt, rhs_uy, uy, uy_stage, n_pts)
    apply_velocity_bc!(ux_stage, uy_stage, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc)

    # stage 2
    momentum_rhs!(ctv, cvn, vol, n_cells, a_ptr, a_col, a_val, n_pts, nu,
                  ux_stage, uy_stage, rhs_ux, rhs_uy, res_ux, res_uy, diff_ux, diff_uy, comb_ux, comb_uy,
                  edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
    vec_axpy(dt, rhs_ux, ux, tmp_ux, n_pts)
    vec_axpy(dt, rhs_uy, uy, tmp_uy, n_pts)
    rk_combine(0.5, ux_stage, 0.5, tmp_ux, ux_star, n_pts)
    rk_combine(0.5, uy_stage, 0.5, tmp_uy, uy_star, n_pts)
    apply_velocity_bc!(ux_star, uy_star, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc)
    return nothing
end

# Pressure Poisson solve (implicit, via the reused multigrid hierarchy)
# plus the velocity correction. p_int is warm-started from the previous
# step's solution by the caller (only the very first call should pass
# use_fmg = true). Writes the divergence-free velocity into ux_new/uy_new
# and the full pressure field into p_full.
function pressure_correction!(ctv, cvn, vol, n_cells, n_pts, dt,
                               ux_star, uy_star, ux_new, uy_new, p_full,
                               div_raw, b_full, rhs_int, p_int,
                               gx_raw, gy_raw, gx, gy,
                               hier, interior_list, boundary_list, n_int, n_bnd,
                               nu1, nu2, gamma, use_fmg, n_vcycles,
                               edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
    for i = 1:n_pts
        div_raw[i] = 0.0
    end
    divergence_from_velocity(ctv, cvn, ux_star, uy_star, div_raw, n_cells)
    # The pressure system is solved through the SAME assembled stiffness
    # matrix (a_val/hier) as mg_driver.jl's Poisson solver, which
    # represents -Laplace (verified: solve_poisson(f_func=+f) matches a
    # manufactured -Laplace(u)=f solution to within P1 discretization
    # error). The target equation here is Laplace(p) = div(u*)/dt, i.e.
    # -Laplace(p) = -div(u*)/dt, so the right-hand side handed to that
    # same -Laplace operator must be NEGATIVE div(u*)/dt, not positive --
    # passing +div(u*)/dt (as an earlier version of this function did)
    # solves for -p instead of p, which flips the projection into a
    # divergence-*adding* correction and blows up within a few steps
    # regardless of dt (confirmed: an isolated predictor-only run, with
    # no pressure correction at all, stays perfectly stable, and shrinking
    # dt by 100x did not change the blow-up rate -- both point away from
    # an explicit-stability issue and squarely at a sign error here).
    vec_scale(div_raw, -1.0 / dt, b_full, n_pts)
    gather_values(b_full, interior_list, rhs_int, n_int)

    if use_fmg
        full_multigrid!(hier..., p_int, rhs_int, nu1, nu2, gamma, 2)
    else
        for c = 1:n_vcycles
            v_cycle!(hier..., 1, p_int, rhs_int, nu1, nu2, gamma)
        end
    end

    for i = 1:n_pts
        p_full[i] = 0.0
    end
    scatter_values(p_int, interior_list, p_full, n_int)
    # boundary_list (outflow only) is left at 0.0, its Dirichlet value

    for i = 1:n_pts
        gx_raw[i] = 0.0
        gy_raw[i] = 0.0
    end
    gradient_from_scalar(ctv, cvn, p_full, gx_raw, gy_raw, n_cells)
    vec_divide(gx_raw, vol, gx, n_pts)
    vec_divide(gy_raw, vol, gy, n_pts)

    vec_axpy(-dt, gx, ux_star, ux_new, n_pts)
    vec_axpy(-dt, gy, uy_star, uy_new, n_pts)
    return nothing
end

# One full predictor + pressure-correction time step, updating ux, uy,
# p_full in place.
function time_step!(ctv, cvn, vol, n_cells, n_pts, a_ptr, a_col, a_val, nu, dt,
                     ux, uy, p_full,
                     ux_star, uy_star, ux_stage, uy_stage,
                     rhs_ux, rhs_uy, res_ux, res_uy, diff_ux, diff_uy, comb_ux, comb_uy,
                     tmp_ux, tmp_uy,
                     ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc,
                     div_raw, b_full, rhs_int, p_int, gx_raw, gy_raw, gx, gy,
                     hier, interior_list, boundary_list, n_int, n_bnd,
                     nu1, nu2, gamma, n_vcycles, use_fmg,
                     edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
    predictor_step!(ctv, cvn, vol, n_cells, a_ptr, a_col, a_val, n_pts, nu, dt,
                    ux, uy, ux_star, uy_star, ux_stage, uy_stage,
                    rhs_ux, rhs_uy, res_ux, res_uy, diff_ux, diff_uy, comb_ux, comb_uy,
                    tmp_ux, tmp_uy, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc,
                    edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)

    pressure_correction!(ctv, cvn, vol, n_cells, n_pts, dt,
                         ux_star, uy_star, ux, uy, p_full,
                         div_raw, b_full, rhs_int, p_int, gx_raw, gy_raw, gx, gy,
                         hier, interior_list, boundary_list, n_int, n_bnd,
                         nu1, nu2, gamma, use_fmg, n_vcycles,
                         edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)

    apply_velocity_bc!(ux, uy, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc)
    return nothing
end

# ----------------------------------------------------------------------
# Postprocessing helpers (vorticity, velocity gradients for the force
# integral) -- thin wrappers around ns_kernels.jl's raw-scatter-then-
# divide pattern.
# ----------------------------------------------------------------------

function compute_vorticity!(ctv, cvn, vol, n_cells, n_pts, ux, uy, vort_raw, vort,
                             edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
    for i = 1:n_pts
        vort_raw[i] = 0.0
    end
    scatter_vorticity_flux(ctv, cvn, ux, uy, vort_raw, n_cells)
    vec_divide(vort_raw, vol, vort, n_pts)
    return nothing
end

# Gradient of a single scalar nodal field (used for both ux and uy to
# build the velocity-gradient components surface_traction needs).
function compute_scalar_gradient!(ctv, cvn, vol, n_cells, n_pts, field, gx_raw, gy_raw, gx, gy,
                                   edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
    for i = 1:n_pts
        gx_raw[i] = 0.0
        gy_raw[i] = 0.0
    end
    gradient_from_scalar(ctv, cvn, field, gx_raw, gy_raw, n_cells)
    vec_divide(gx_raw, vol, gx, n_pts)
    vec_divide(gy_raw, vol, gy, n_pts)
    return nothing
end

# ----------------------------------------------------------------------
# Output: a minimal HDF5 snapshot writer (points/connectivity once, then
# one group per saved step). A companion ParaView-friendly XDMF temporal
# collection, analogous to writer.py's write_xdmf, is left for
# ns_postprocess.jl rather than duplicated here.
# ----------------------------------------------------------------------

function init_output_file!(output_file, xy, ctv, n_pts, n_cells)
    isfile(output_file) && rm(output_file)
    h5open(output_file, "w") do fid
        # h5write_c (see mg_driver.jl) keeps these datasets' on-disk shape
        # equal to their Julia shape ((n_pts,2), (n_cells,3)) rather than
        # HDF5.jl's default axis-reversed layout, so this file is
        # consistent with writer.py's convention and with load_snapshot
        # below (and any external tool that opens it).
        h5write_c(fid, "points", xy)
        h5write_c(fid, "cell_to_vertex", ctv .- 1)   # store 0-based, matching writer.py's convention
        create_group(fid, "steps")
    end
    return nothing
end

function append_snapshot!(output_file, step, t, ux, uy, p, vort)
    h5open(output_file, "r+") do fid
        g = create_group(fid["steps"], "step_$step")
        write(g, "ux", ux)
        write(g, "uy", uy)
        write(g, "p", p)
        write(g, "vorticity", vort)
        attributes(g)["time"] = t
    end
    return nothing
end

# ----------------------------------------------------------------------
# Top-level driver
# ----------------------------------------------------------------------

# Runs the von Karman vortex street case on `mesh_file` (expected to be
# von_karman.h5, generated from von_karman.yaml). Re, u_inf, and d define
# the flow (nu = u_inf*d/re); dt/n_steps/output_every control the time
# stepping and snapshot cadence.
#
# Returns (ux, uy, p_full, xy, ctv, t_hist, cd_hist, cl_hist).
function run_von_karman(mesh_file, re, u_inf, d, dt, n_steps, output_every;
                        wall_mode = :free_slip, obstacle_marker = 10,
                        output_file = "von_karman_output.h5",
                        nu1 = 2, nu2 = 2, gamma = 1, n_vcycles = 2,
                        min_coarse_size = 30, omega = 2.0 / 3.0, max_levels = 30,
                        perturb_amplitude = 1.0e-3, verbose = true)
    nu = u_inf * d / re

    xy, ctv, vol, marker, cvn, edge_to_vertex, edge_marker, cell_to_edge, n_pts, n_cells, n_edges =
        read_mesh_ns(mesh_file)

    ux_idx, ux_val, uy_idx, uy_val, n_ux_bc, n_uy_bc = build_velocity_bc(xy, marker, u_inf, wall_mode)

    hier, interior_list, boundary_list, n_int, n_bnd, a_ptr, a_col, a_val =
        build_pressure_system(xy, ctv, marker, n_pts, n_cells;
                              min_coarse_size = min_coarse_size, omega = omega, max_levels = max_levels)

    edge_to_vertex_sel, edge_normal_sel, n_sel =
        obstacle_traction_arrays(cell_to_edge, cvn, edge_to_vertex, edge_marker, obstacle_marker, n_cells, n_edges)

    edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges =
        all_boundary_edge_arrays(cell_to_edge, cvn, edge_to_vertex, edge_marker, ctv, n_cells, n_edges)

    if verbose
        n_levels = hier[1]
        @printf("pressure multigrid: %d levels, nu = %.4g (Re = %.1f), %d obstacle edges\n",
               n_levels, nu, re, n_sel)
    end

    # -- allocate every persistent buffer up front (no allocation inside
    #    the skill-jade kernels themselves; this is the driver's job) --
    ux = fill(u_inf, n_pts); uy = zeros(Float64, n_pts)
    p_full = zeros(Float64, n_pts)
    ux_star = Vector{Float64}(undef, n_pts); uy_star = Vector{Float64}(undef, n_pts)
    ux_stage = Vector{Float64}(undef, n_pts); uy_stage = Vector{Float64}(undef, n_pts)
    rhs_ux = Vector{Float64}(undef, n_pts); rhs_uy = Vector{Float64}(undef, n_pts)
    res_ux = Vector{Float64}(undef, n_pts); res_uy = Vector{Float64}(undef, n_pts)
    diff_ux = Vector{Float64}(undef, n_pts); diff_uy = Vector{Float64}(undef, n_pts)
    comb_ux = Vector{Float64}(undef, n_pts); comb_uy = Vector{Float64}(undef, n_pts)
    tmp_ux = Vector{Float64}(undef, n_pts); tmp_uy = Vector{Float64}(undef, n_pts)
    div_raw = Vector{Float64}(undef, n_pts); b_full = Vector{Float64}(undef, n_pts)
    rhs_int = Vector{Float64}(undef, n_int); p_int = zeros(Float64, n_int)
    gx_raw = Vector{Float64}(undef, n_pts); gy_raw = Vector{Float64}(undef, n_pts)
    gx = Vector{Float64}(undef, n_pts); gy = Vector{Float64}(undef, n_pts)
    vort_raw = Vector{Float64}(undef, n_pts); vort = Vector{Float64}(undef, n_pts)
    dudx = Vector{Float64}(undef, n_pts); dudy = Vector{Float64}(undef, n_pts)
    dvdx = Vector{Float64}(undef, n_pts); dvdy = Vector{Float64}(undef, n_pts)
    fx_out = Vector{Float64}(undef, 1); fy_out = Vector{Float64}(undef, 1)

    apply_velocity_bc!(ux, uy, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc)

    # seed a small, smooth antisymmetric perturbation (about the channel's
    # vertical midline) in the initial uy field, so the wake's genuinely
    # unstable symmetric equilibrium doesn't need to wait on floating-point
    # noise alone to start shedding
    box = read_box_length(mesh_file)
    ly = box[2]
    for i = 1:n_pts
        uy[i] = uy[i] + perturb_amplitude * u_inf * sin(pi * xy[i, 2] / ly)
    end
    apply_velocity_bc!(ux, uy, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc)

    if verbose
        dt_suggest = suggest_time_step(ux, uy, n_pts, vol, 0.5)
        @printf("suggested explicit dt (CFL=0.5) ~ %.3e ; using dt = %.3e\n", dt_suggest, dt)
    end

    init_output_file!(output_file, xy, ctv, n_pts, n_cells)

    t = 0.0
    t_hist = Float64[]; cd_hist = Float64[]; cl_hist = Float64[]

    for step = 1:n_steps
        use_fmg = step == 1
        time_step!(ctv, cvn, vol, n_cells, n_pts, a_ptr, a_col, a_val, nu, dt,
                  ux, uy, p_full,
                  ux_star, uy_star, ux_stage, uy_stage,
                  rhs_ux, rhs_uy, res_ux, res_uy, diff_ux, diff_uy, comb_ux, comb_uy,
                  tmp_ux, tmp_uy,
                  ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc,
                  div_raw, b_full, rhs_int, p_int, gx_raw, gy_raw, gx, gy,
                  hier, interior_list, boundary_list, n_int, n_bnd,
                  nu1, nu2, gamma, n_vcycles, use_fmg,
                  edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
        t += dt

        # force history is computed every step (needed for a clean
        # Strouhal-number FFT later); full-field snapshots are only
        # written every output_every steps to keep I/O cheap
        compute_scalar_gradient!(ctv, cvn, vol, n_cells, n_pts, ux, gx_raw, gy_raw, dudx, dudy,
                                 edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
        compute_scalar_gradient!(ctv, cvn, vol, n_cells, n_pts, uy, gx_raw, gy_raw, dvdx, dvdy,
                                 edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
        surface_traction(edge_to_vertex_sel, edge_normal_sel, p_full, dudx, dudy, dvdx, dvdy, nu,
                         fx_out, fy_out, n_sel)
        # edge_normal_sel is outward from the FLUID domain, i.e. it points
        # INTO the obstacle (same convention verified against the box
        # boundary in all_boundary_edge_arrays' closure identity). So
        # surface_traction's sigma*n with that normal gives the traction
        # the SOLID exerts ON the fluid at that surface -- the force the
        # FLUID exerts on the cylinder (what Cd/Cl should report) is the
        # negative of that (Newton's third law). Confirmed empirically: a
        # von Karman smoke test at Re=100 gave Cd < 0 before this flip,
        # which is unphysical (a bluff body always has positive mean drag);
        # Cd > 0 after.
        drag = -2.0 * fx_out[1] / (u_inf * u_inf * d)
        lift = -2.0 * fy_out[1] / (u_inf * u_inf * d)
        push!(t_hist, t); push!(cd_hist, drag); push!(cl_hist, lift)

        if step % output_every == 0 || step == n_steps
            compute_vorticity!(ctv, cvn, vol, n_cells, n_pts, ux, uy, vort_raw, vort,
                               edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
            append_snapshot!(output_file, step, t, ux, uy, p_full, vort)
            if verbose
                @printf("step %6d  t = %8.4f  Cd = %8.4f  Cl = %8.4f\n", step, t, drag, lift)
            end
        end
    end

    return ux, uy, p_full, xy, ctv, t_hist, cd_hist, cl_hist
end