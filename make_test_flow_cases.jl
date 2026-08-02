# make_test_flow_cases.jl
#
# Two analytically-checkable validation cases for the incompressible flow
# solver, built before trusting the von Karman run: steady Poiseuille
# channel flow (checks diffusion + pressure-gradient balance -- the
# convective term is exactly zero for this profile, so it isolates the
# other two terms) and a decaying Taylor-Green vortex (checks convection
# too, against a clean unsteady analytic solution). Ordinary Julia,
# exempt from skill-jade like ns_driver.jl/ns_postprocess.jl: this is
# test-support/pre-processing code, no custom struct types, plain
# arrays/tuples throughout.
#
# Mesh generation reuses make_test_mesh.jl's standalone gridsplit
# generator (make_grid_mesh) for /points, /cell_to_vertex, /vertex_vol,
# /boundary/point_markers, then extends it with the extra fields
# ns_driver.jl's read_mesh_ns needs that make_test_mesh.jl deliberately
# didn't produce (it targeted only what mg_driver.jl's read_mesh
# consumes): /cell_to_edge, /cell_vertex_normal, /vertex_to_vertex,
# /boundary/edge_markers.
#
# We now have writer.py's actual source (not just its documented
# schema), so the formulas below -- the Rot90(x,y) = (y,-x) dual-normal
# convention, itertools.combinations(range(3),2) = (0,1),(0,2),(1,2) for
# cell_to_edge's local edge order, and the "both endpoints on the same
# face" rule for edge markers -- are copied from _cell_vertex_normals,
# _cell_to_edge, and _edge_markers_2d directly, rather than re-derived.
# This also confirms ns_driver.jl's obstacle_traction_arrays sign
# convention was right: a boundary edge's owning cell's S_k for the local
# vertex NOT on that edge is exactly that edge's outward normal.
#
# KNOWN GAP: writer.py computes /periodicity (x_pairs/y_pairs/all_pairs),
# but nothing in mg_kernels.jl, mg_driver.jl, or ns_driver.jl folds that
# information into the stiffness matrix or the pressure/velocity DOF
# reduction -- there is no periodic-DOF-identification machinery in this
# codebase yet. So rather than a genuinely periodic Taylor-Green case
# (the textbook setup), the case below uses a square box with the exact
# solution imposed as a (time-dependent) Dirichlet condition on all four
# faces instead. That's a legitimate, standard alternative -- it still
# exercises convection + diffusion + pressure coupling against a known
# unsteady solution -- but it is not the same test as a periodic one, and
# if periodic domains matter later, extract_interior_system and
# assemble_full_stiffness would both need a periodic-pair-aware DOF-
# merging pass first.

using HDF5
using Printf

# make_test_mesh.jl (make_grid_mesh) was referenced by this file but not
# provided in this environment -- see the CLI section at the bottom for
# what that means in practice. Loaded conditionally so the rest of this
# file (in particular run_poiseuille_test/run_taylor_green_test, which
# never call make_grid_mesh directly) still works without it; only
# write_ns_test_mesh needs it, and only if you actually call that
# function.
isfile("make_test_mesh.jl") && include("make_test_mesh.jl")   # for make_grid_mesh
include("ns_driver.jl")        # also pulls in mg_driver.jl, mg_kernels.jl, ns_kernels.jl

# ----------------------------------------------------------------------
# Mesh extension: add the NS-specific fields to a plain make_grid_mesh
# output, matching writer.py's formulas exactly.
# ----------------------------------------------------------------------

# Unique sorted edge list from 0-based cell_to_vertex connectivity,
# mirroring writer.py's _edges_from_cells (sort each cell-local pair,
# then take the unique rows).
#
# Returns (edges, n_edges), edges 0-based (n_edges x 2).
function build_edges(ctv, n_cells)
    local_pairs = [(1, 2), (1, 3), (2, 3)]   # cell-local vertex slots (1-based
                                              # Julia columns of ctv), matching
                                              # itertools.combinations(range(3),2)
                                              # = (0,1),(0,2),(1,2) over 0-based
                                              # local vertices
    pair_set = Dict{Tuple{Int64, Int64}, Bool}()
    for c = 1:n_cells
        for (a, b) in local_pairs
            va = ctv[c, a]
            vb = ctv[c, b]
            key = va < vb ? (va, vb) : (vb, va)
            pair_set[key] = true
        end
    end
    keys_sorted = sort(collect(keys(pair_set)))
    n_edges = length(keys_sorted)
    edges = Array{Int64}(undef, n_edges, 2)
    for e = 1:n_edges
        edges[e, 1] = keys_sorted[e][1]
        edges[e, 2] = keys_sorted[e][2]
    end
    return edges, n_edges
end

# cell_to_edge[c,e] = 0-based row index into `edges` of cell c's e-th
# local edge (local edge order (0,1),(0,2),(1,2), matching build_edges
# and writer.py's _cell_to_edge). Uses the same encode-as-integer-key +
# lookup approach as writer.py, just via a Dict instead of a sorted
# search.
function build_cell_to_edge(ctv, edges, n_cells, n_edges, n_pts)
    lookup = Dict{Int64, Int64}()
    for e = 1:n_edges
        key = edges[e, 1] * n_pts + edges[e, 2]
        lookup[key] = e - 1   # 0-based edge index, matching writer.py
    end

    local_pairs = [(1, 2), (1, 3), (2, 3)]
    cell_to_edge = Array{Int64}(undef, n_cells, 3)
    for c = 1:n_cells
        for slot = 1:3
            a, b = local_pairs[slot]
            va = ctv[c, a]
            vb = ctv[c, b]
            key = va < vb ? va * n_pts + vb : vb * n_pts + va
            cell_to_edge[c, slot] = lookup[key]
        end
    end
    return cell_to_edge
end

# Per-cell, per-local-vertex dual-normal vectors S_k = Rot90(v_(k+2) -
# v_(k+1)), Rot90(x,y) = (y,-x), matching writer.py's
# _cell_vertex_normals exactly (including the z=0 third component, kept
# here only because writer.py's real output has that shape -- ns_kernels
# and ns_driver.jl both only ever read the first two components).
function build_cell_vertex_normal(points, ctv, n_cells)
    cvn = zeros(Float64, n_cells, 3, 3)
    for c = 1:n_cells
        v0 = ctv[c, 1] + 1; v1 = ctv[c, 2] + 1; v2 = ctv[c, 3] + 1   # 1-based for indexing points
        x0 = points[v0, 1]; y0 = points[v0, 2]
        x1 = points[v1, 1]; y1 = points[v1, 2]
        x2 = points[v2, 1]; y2 = points[v2, 2]

        dx = x2 - x1; dy = y2 - y1              # S_0 = Rot90(v2 - v1)
        cvn[c, 1, 1] = dy; cvn[c, 1, 2] = -dx

        dx = x0 - x2; dy = y0 - y2              # S_1 = Rot90(v0 - v2)
        cvn[c, 2, 1] = dy; cvn[c, 2, 2] = -dx

        dx = x1 - x0; dy = y1 - y0              # S_2 = Rot90(v1 - v0)
        cvn[c, 3, 1] = dy; cvn[c, 3, 2] = -dx
    end
    return cvn
end

# Edge boundary markers: an edge is a boundary edge (and gets the box
# face's marker) iff BOTH endpoints lie on that same face, matching
# writer.py's _edge_markers_2d exactly (interior edges, and edges with
# endpoints on two different faces near a corner, stay 0).
function build_edge_markers(points, edges, n_edges, lx, ly)
    tol = 1.0e-9
    marker = zeros(Int32, n_edges)
    for e = 1:n_edges
        va = edges[e, 1] + 1; vb = edges[e, 2] + 1
        xa = points[va, 1]; ya = points[va, 2]
        xb = points[vb, 1]; yb = points[vb, 2]
        if abs(xa) < tol && abs(xb) < tol
            marker[e] = 4                        # left
        elseif abs(ya - ly) < tol && abs(yb - ly) < tol
            marker[e] = 3                        # top
        elseif abs(xa - lx) < tol && abs(xb - lx) < tol
            marker[e] = 2                        # right
        elseif abs(ya) < tol && abs(yb) < tol
            marker[e] = 1                        # bottom
        end
    end
    return marker
end

# Builds a gridsplit mesh (via make_test_mesh.jl's make_grid_mesh) and
# writes it with the full field set ns_driver.jl's read_mesh_ns needs.
function write_ns_test_mesh(filename, nx, ny, lx, ly)
    points, ctv, vol, marker, n_pts, n_cells = make_grid_mesh(nx, ny, lx, ly)
    edges, n_edges = build_edges(ctv, n_cells)
    cell_to_edge = build_cell_to_edge(ctv, edges, n_cells, n_edges, n_pts)
    cvn = build_cell_vertex_normal(points, ctv, n_cells)
    edge_marker = build_edge_markers(points, edges, n_edges, lx, ly)

    isfile(filename) && rm(filename)
    h5open(filename, "w") do fid
        # h5write_c (defined in mg_driver.jl, pulled in via
        # include("ns_driver.jl") above) stores these multi-dimensional
        # datasets with the same (n, ...) shape a real writer.py/h5py file
        # would have, rather than HDF5.jl's default axis-reversed layout
        # -- see its comment in mg_driver.jl. This matters here because
        # this file's whole point is to stand in for a real writer.py
        # mesh; without it, read_mesh_ns (now fixed to expect
        # writer.py's real on-disk convention) would misread it.
        h5write_c(fid, "points", points)
        h5write_c(fid, "cell_to_vertex", ctv)
        h5write_c(fid, "cell_to_edge", cell_to_edge)
        h5write_c(fid, "cell_vertex_normal", cvn)
        h5write_c(fid, "vertex_to_vertex", edges)
        write(fid, "vertex_vol", vol)
        g = create_group(fid, "boundary")
        write(g, "point_markers", Int32.(marker))
        write(g, "edge_markers", edge_marker)
        attributes(fid)["mesh_type"] = "gridsplit"
        attributes(fid)["dimension"] = 2
        attributes(fid)["box_length"] = [lx, ly]
        attributes(fid)["n_vertices"] = n_pts
        attributes(fid)["n_cells"] = n_cells
        attributes(fid)["n_edges"] = n_edges
    end
    println("wrote $filename : $(n_pts) vertices, $(n_cells) cells, $(n_edges) edges")
    return nothing
end

# ----------------------------------------------------------------------
# Shared error metric
# ----------------------------------------------------------------------

# Dual-cell-volume-weighted L2 error between a numerical and an exact
# nodal field.
function l2_error(numerical, exact, vol, n)
    num = 0.0
    den = 0.0
    for i = 1:n
        diff = numerical[i] - exact[i]
        num += vol[i] * diff * diff
        den += vol[i]
    end
    return sqrt(num / den)
end

# ----------------------------------------------------------------------
# Case 1: Poiseuille channel flow
#
# ux(y) = 4*u_max*y*(Ly-y)/Ly^2, uy = 0 is an EXACT steady solution: it
# doesn't depend on x, so the convective term u.grad(u) vanishes
# identically, leaving a pure balance between viscous diffusion and the
# streamwise pressure gradient. Good first check that isolates diffusion
# + pressure-gradient handling from convection.
# ----------------------------------------------------------------------

poiseuille_profile(y, ly, u_max) = 4.0 * u_max * y * (ly - y) / (ly * ly)

# Parabolic-inflow, no-slip-wall boundary conditions (a variant of
# ns_driver.jl's build_velocity_bc specialized to this case's exact
# inflow profile instead of a uniform u_inf).
function build_poiseuille_bc(xy, marker, u_max, ly)
    n_pts = size(xy, 1)
    ux_idx = Int64[]; ux_val = Float64[]
    uy_idx = Int64[]; uy_val = Float64[]
    for i = 1:n_pts
        mk = marker[i]
        y = xy[i, 2]
        if mk == 4                          # inflow: exact parabolic profile
            push!(ux_idx, i); push!(ux_val, poiseuille_profile(y, ly, u_max))
            push!(uy_idx, i); push!(uy_val, 0.0)
        elseif mk == 1 || mk == 3           # no-slip channel walls
            push!(ux_idx, i); push!(ux_val, 0.0)
            push!(uy_idx, i); push!(uy_val, 0.0)
        end
        # mk == 2 (outflow) or mk == 0 (interior): natural
    end
    return ux_idx, ux_val, uy_idx, uy_val, length(ux_idx), length(uy_idx)
end

# Runs the Poiseuille case to (approximate) steady state and scores the
# result against the exact profile.
#
# Returns (ux, uy, p_full, xy, ux_exact, err).
function run_poiseuille_test(mesh_file, u_max, nu, dt, n_steps; n_vcycles = 2, verbose = true)
    xy, ctv, vol, marker, cvn, edge_to_vertex, edge_marker, cell_to_edge, n_pts, n_cells, n_edges =
        read_mesh_ns(mesh_file)
    ly = maximum(xy[:, 2])

    ux_idx, ux_val, uy_idx, uy_val, n_ux_bc, n_uy_bc = build_poiseuille_bc(xy, marker, u_max, ly)

    hier, interior_list, boundary_list, n_int, n_bnd, a_ptr, a_col, a_val =
        build_pressure_system(xy, ctv, marker, n_pts, n_cells)

    edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges =
        all_boundary_edge_arrays(cell_to_edge, cvn, edge_to_vertex, edge_marker, ctv, n_cells, n_edges)

    ux = zeros(Float64, n_pts); uy = zeros(Float64, n_pts)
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

    apply_velocity_bc!(ux, uy, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc)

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
                  2, 2, 1, n_vcycles, use_fmg,
                  edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
    end

    ux_exact = Vector{Float64}(undef, n_pts)
    for i = 1:n_pts
        ux_exact[i] = poiseuille_profile(xy[i, 2], ly, u_max)
    end
    err = l2_error(ux, ux_exact, vol, n_pts)

    if verbose
        @printf("Poiseuille test: ||ux - ux_exact||_L2 = %.4e  (u_max = %.3f, nu = %.3g)\n", err, u_max, nu)
    end

    return ux, uy, p_full, xy, ux_exact, err
end

# ----------------------------------------------------------------------
# Case 2: Taylor-Green vortex decay
#
# Exact unsteady solution on a square box, wavenumber k = 2*pi/Lx (one
# wavelength per side, so the mesh must have Lx == Ly):
#   ux(x,y,t) =  u0*cos(k*x)*sin(k*y)*exp(-2*nu*k^2*t)
#   uy(x,y,t) = -u0*sin(k*x)*cos(k*y)*exp(-2*nu*k^2*t)
#   p(x,y,t)  = -(u0^2/4)*(cos(2*k*x)+cos(2*k*y))*exp(-4*nu*k^2*t)
#
# As noted at the top of this file, genuine periodic BCs aren't
# available in this codebase yet, so the exact solution is imposed as a
# Dirichlet condition on all four box faces instead of via periodicity.
# ----------------------------------------------------------------------

function tg_exact_velocity(x, y, t, u0, k, nu)
    decay = exp(-2.0 * nu * k * k * t)
    ux = u0 * cos(k * x) * sin(k * y) * decay
    uy = -u0 * sin(k * x) * cos(k * y) * decay
    return ux, uy
end

function tg_exact_pressure(x, y, t, u0, k, nu)
    decay = exp(-4.0 * nu * k * k * t)
    return -(u0 * u0 / 4.0) * (cos(2.0 * k * x) + cos(2.0 * k * y)) * decay
end

# Every box-boundary vertex (markers 1-4) gets a Dirichlet condition on
# both components; indices are fixed for the whole run, only the values
# change with t.
function build_tg_bc_indices(marker, n_pts)
    idx = Int64[]
    for i = 1:n_pts
        if marker[i] >= 1 && marker[i] <= 4
            push!(idx, i)
        end
    end
    return idx, length(idx)
end

# Re-evaluates the exact solution at time t on the boundary index list,
# overwriting ux_val/uy_val in place.
function update_tg_bc_values!(xy, idx, n_bc, t, u0, k, nu, ux_val, uy_val)
    for local_k = 1:n_bc
        i = idx[local_k]
        uxe, uye = tg_exact_velocity(xy[i, 1], xy[i, 2], t, u0, k, nu)
        ux_val[local_k] = uxe
        uy_val[local_k] = uye
    end
    return nothing
end

# Runs the Taylor-Green case for n_steps and scores the final velocity
# field against the exact decayed solution. The boundary Dirichlet
# values are updated once per step to their value at the END of that
# step (t+dt) and held fixed across both of the SSP-RK2 predictor's
# internal stages -- both stages already approximate the state at t+dt
# (see predictor_step! in ns_driver.jl), so this is a reasonable
# simplification rather than plumbing a time-dependent-BC callback
# through predictor_step!'s signature.
#
# Returns (ux, uy, p_full, xy, ux_exact, uy_exact, err_ux, err_uy).
function run_taylor_green_test(mesh_file, u0, nu, dt, n_steps; n_vcycles = 2, verbose = true)
    xy, ctv, vol, marker, cvn, edge_to_vertex, edge_marker, cell_to_edge, n_pts, n_cells, n_edges =
        read_mesh_ns(mesh_file)

    box = read_box_length(mesh_file)
    lx = box[1]
    if abs(box[1] - box[2]) > 1.0e-9
        error("run_taylor_green_test requires a square mesh (Lx == Ly); got $(box)")
    end
    wavenumber = 2.0 * pi / lx

    idx, n_bc = build_tg_bc_indices(marker, n_pts)
    ux_val = Vector{Float64}(undef, n_bc); uy_val = Vector{Float64}(undef, n_bc)

    hier, interior_list, boundary_list, n_int, n_bnd, a_ptr, a_col, a_val =
        build_pressure_system(xy, ctv, marker, n_pts, n_cells)

    edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges =
        all_boundary_edge_arrays(cell_to_edge, cvn, edge_to_vertex, edge_marker, ctv, n_cells, n_edges)

    ux = Vector{Float64}(undef, n_pts); uy = Vector{Float64}(undef, n_pts)
    for i = 1:n_pts
        uxe, uye = tg_exact_velocity(xy[i, 1], xy[i, 2], 0.0, u0, wavenumber, nu)
        ux[i] = uxe
        uy[i] = uye
    end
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

    t = 0.0
    for step = 1:n_steps
        update_tg_bc_values!(xy, idx, n_bc, t + dt, u0, wavenumber, nu, ux_val, uy_val)
        use_fmg = step == 1
        time_step!(ctv, cvn, vol, n_cells, n_pts, a_ptr, a_col, a_val, nu, dt,
                  ux, uy, p_full,
                  ux_star, uy_star, ux_stage, uy_stage,
                  rhs_ux, rhs_uy, res_ux, res_uy, diff_ux, diff_uy, comb_ux, comb_uy,
                  tmp_ux, tmp_uy,
                  idx, ux_val, n_bc, idx, uy_val, n_bc,
                  div_raw, b_full, rhs_int, p_int, gx_raw, gy_raw, gx, gy,
                  hier, interior_list, boundary_list, n_int, n_bnd,
                  2, 2, 1, n_vcycles, use_fmg,
                  edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
        t += dt
    end

    ux_exact = Vector{Float64}(undef, n_pts); uy_exact = Vector{Float64}(undef, n_pts)
    for i = 1:n_pts
        uxe, uye = tg_exact_velocity(xy[i, 1], xy[i, 2], t, u0, wavenumber, nu)
        ux_exact[i] = uxe
        uy_exact[i] = uye
    end
    err_ux = l2_error(ux, ux_exact, vol, n_pts)
    err_uy = l2_error(uy, uy_exact, vol, n_pts)

    if verbose
        @printf("Taylor-Green test: t = %.4f  ||ux-ux_exact||_L2 = %.4e  ||uy-uy_exact||_L2 = %.4e\n",
               t, err_ux, err_uy)
    end

    return ux, uy, p_full, xy, ux_exact, uy_exact, err_ux, err_uy
end

# ----------------------------------------------------------------------
# CLI: build both meshes and run both cases with reasonable smoke-test
# defaults (not tuned for a rigorous convergence-order study -- vary
# nx/ny and dt yourself for that).
# ----------------------------------------------------------------------

if abspath(PROGRAM_FILE) == @__FILE__
    # make_test_mesh.jl (the hand-rolled gridsplit stand-in this file's
    # header describes) was not available in this environment, and
    # writer.py's real meshpy/Triangle dependency turned out to be
    # installable after all -- so, per the task's own suggestion, this
    # CLI now runs the validation cases against REAL writer.py-generated
    # gridsplit meshes (see poiseuille_test.yaml / taylor_green_test.yaml
    # and `python3 writer.py <that>.yaml`) instead of write_ns_test_mesh's
    # in-memory stand-in. run_poiseuille_test/run_taylor_green_test only
    # ever take a mesh_file path and call read_mesh_ns on it, so this is a
    # drop-in swap; write_ns_test_mesh/build_edges/build_cell_to_edge/
    # build_cell_vertex_normal/build_edge_markers above are left in place
    # (and still correct, now with h5write_c) for anyone who does get
    # make_test_mesh.jl and wants the original standalone path.
    println("Poiseuille case:")
    run_poiseuille_test("poiseuille_test.h5", 1.0, 0.05, 2.0e-3, 4000)

    println()
    println("Taylor-Green case:")
    run_taylor_green_test("taylor_green_test.h5", 1.0, 0.05, 1.0e-3, 500)
end
