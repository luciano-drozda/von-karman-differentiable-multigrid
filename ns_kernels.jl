# ns_kernels.jl
#
# Skill-jade-compliant numerical kernels for a vertex-centered
# (median-dual finite-volume) incompressible Navier-Stokes solver on the
# same P1 triangular meshes mg_kernels.jl's Poisson kernels operate on.
#
# Every function in this file follows the same house style as
# mg_kernels.jl: snake_case names, untyped positional arguments, no
# in-function array allocation, no broadcasting, no indirect indexing, no
# compound assignment, `=`-style loop headers with named iteration
# variables (sequential ones prefixed `i_seq_`), only
# Fortran-intrinsic-equivalent calls, and an explicit `return nothing` as
# the last line of every function.
#
# These kernels are deliberately "dumb": they only read and write into
# arrays the caller already allocated. All of the bookkeeping that needs
# dynamic/irregular data structures (reading the mesh's /cell_vertex_normal
# and /boundary/edge_markers fields, building the velocity/pressure
# Dirichlet index maps, driving the time loop and calling mg_driver.jl's
# existing multigrid solve for the pressure correction) lives in
# ns_driver.jl instead, per the project's pre/post-processing exemption
# from skill-jade's rules.
#
# Geometric convention shared by every scatter-style kernel below:
# cell_vertex_normal is an n_cells x 3 x 2 array where
# cell_vertex_normal[c, k, 1:2] is cell c's dual-normal vector (already
# scaled by the corresponding dual-face length) associated with the
# cell's local vertex k. These three vectors sum to zero within a cell,
# so contracting a per-cell constant state against them and scatter-
# adding into the three global vertices reproduces, cell by cell, the
# flux integral around each vertex's dual control volume.

# scatter_convective_flux(cell_to_vertex, cell_vertex_normal, ux, uy, res_ux, res_uy, n_cells)
#
# Vertex-centered convective flux operator: for each cell, forms the
# cell-average velocity, builds the constant flux tensor u_avg (x) u_avg
# over that cell, and contracts it against each of the cell's three
# dual-normal vectors, scatter-adding the result into the two per-vertex
# residual arrays. Summed over every cell touching a vertex, this is the
# discrete outward convective flux integral around that vertex's dual
# cell (a central scheme: the flux state is the plain cell average, with
# no upwind blending). res_ux and res_uy are assumed zero-initialized by
# the caller on entry and are only ever added into here.
#
# cell_to_vertex: n_cells x 3 array, global vertex index of each cell's
#                 three local vertices (1-based)
# cell_vertex_normal: n_cells x 3 x 2 array of per-vertex dual-normal
#                      vectors, as described above
# ux: x-velocity at every vertex, length n_pts
# uy: y-velocity at every vertex, length n_pts
# res_ux: output array, length n_pts, accumulated in place
# res_uy: output array, length n_pts, accumulated in place
# n_cells: number of cells
function scatter_convective_flux(cell_to_vertex, cell_vertex_normal, ux, uy, res_ux, res_uy, n_cells)
    # every cell's contribution is computed independently of every other
    # cell; two cells sharing a vertex both add into the same
    # res_ux/res_uy slot, but addition is commutative, so this is a
    # scatter-add (like mg_kernels.jl's assemble_stiffness), not a
    # running accumulator -- a plain loop variable is used
    for c = 1:n_cells
        v1 = cell_to_vertex[c, 1]
        v2 = cell_to_vertex[c, 2]
        v3 = cell_to_vertex[c, 3]
        # cell-average velocity: the single flux state used for the
        # whole cell
        ux_avg = (ux[v1] + ux[v2] + ux[v3]) / 3.0
        uy_avg = (uy[v1] + uy[v2] + uy[v3]) / 3.0
        # constant flux tensor u_avg (x) u_avg over this cell
        fxx = ux_avg * ux_avg
        fxy = ux_avg * uy_avg
        fyy = uy_avg * uy_avg
        # local vertex 1's dual-normal contribution
        nx1 = cell_vertex_normal[c, 1, 1]
        ny1 = cell_vertex_normal[c, 1, 2]
        res_ux[v1] = res_ux[v1] + fxx * nx1 + fxy * ny1
        res_uy[v1] = res_uy[v1] + fxy * nx1 + fyy * ny1
        # local vertex 2's dual-normal contribution
        nx2 = cell_vertex_normal[c, 2, 1]
        ny2 = cell_vertex_normal[c, 2, 2]
        res_ux[v2] = res_ux[v2] + fxx * nx2 + fxy * ny2
        res_uy[v2] = res_uy[v2] + fxy * nx2 + fyy * ny2
        # local vertex 3's dual-normal contribution
        nx3 = cell_vertex_normal[c, 3, 1]
        ny3 = cell_vertex_normal[c, 3, 2]
        res_ux[v3] = res_ux[v3] + fxx * nx3 + fxy * ny3
        res_uy[v3] = res_uy[v3] + fxy * nx3 + fyy * ny3
    end
    return nothing
end

# divergence_from_velocity(cell_to_vertex, cell_vertex_normal, ux, uy, div_u, n_cells)
#
# Vertex-centered discrete divergence. For each cell, this contracts the
# cell's ACTUAL per-vertex nodal velocities (not a cell average) against
# cell_vertex_normal, using the standard P1 finite-element divergence
# formula, and scatter-adds the SAME resulting value into all three of
# the cell's vertices (not weighted differently per vertex). Used to
# build the pressure-Poisson right-hand side div(u*) from the
# provisional (pre-projection) velocity. div_u is assumed
# zero-initialized by the caller on entry.
#
# This is an exact reformulation, not an approximation: for a cell with
# CCW-ordered vertices v0,v1,v2, connecting the centroid to the three
# edge midpoints splits the cell into three EQUAL-area (1/3 each)
# "kite" quadrilaterals, one enclosing each vertex (each kite's
# boundary is that vertex's own two half-edges to its neighboring edge
# midpoints, plus the two fan segments through the centroid). Since
# div(u) is constant over a cell for any field affine in x,y, the
# closed-boundary flux integral of u over ANY one of those three
# equal-area kites is identically div(u)_cell * (Area_cell/3) --
# the SAME value for all three kites, regardless of which vertex they
# surround. div(u)_cell itself is the standard P1 formula div(u)_cell =
# (1/(2*Area)) * Sum_k (u_k . S_k), where S_k is the FULL (un-halved)
# rotated edge opposite vertex k -- and cell_vertex_normal already
# stores each S_k at half scale, so Area cancels analytically, leaving
# div(u)_cell * (Area/3) = -(1/3) * Sum_k (u_k . cell_vertex_normal_k).
# (The leading minus sign comes from the sign convention
# cell_vertex_normal/writer.py's S_k use, cross-checked directly against
# the known-correct P1 gradient-of-hat-function formula.)
#
# Because this per-cell contribution is the TRUE closed boundary
# integral of every one of the cell's three kites (not an open,
# partial one), no separate boundary treatment is needed: an internal
# mesh edge is shared by exactly two cells, and the two cells' kite
# boundaries along that shared edge are the same physical segment
# walked in opposite directions (guaranteed by consistent CCW cell
# orientation), so they cancel exactly when scatter-added into the
# shared vertex -- leaving only the boundary-facing edges' own kite
# segments, which are already fully included in their single owning
# cell's contribution. This was confirmed directly: earlier versions of
# this file computed a cell-AVERAGE state (not per-vertex nodal values)
# scattered via S_k weighted differently per vertex, plus a supplementary
# boundary-only closure term; that combination was measurably exact at
# every INTERIOR vertex (many incident cells' errors cancel in
# aggregate) and at boundary vertices with enough incident cells for the
# same cancellation to kick in, but left an O(1), NON-mesh-convergent
# residual at the 4 mesh corners (1 incident cell, no cancellation
# partner) -- confirmed via a numerical line-integral reference on a
# generic non-degenerate triangle that the cell-average-based per-cell
# contribution was simply not the exact closed-kite value, unlike this
# per-vertex-nodal-value formula, which is.
#
# cell_to_vertex: n_cells x 3 array, global vertex index of each cell's
#                 three local vertices (1-based)
# cell_vertex_normal: n_cells x 3 x 2 array of per-vertex dual-normal
#                      vectors, as described above
# ux: x-velocity at every vertex, length n_pts
# uy: y-velocity at every vertex, length n_pts
# div_u: output array, length n_pts, accumulated in place
# n_cells: number of cells
function divergence_from_velocity(cell_to_vertex, cell_vertex_normal, ux, uy, div_u, n_cells)
    for c = 1:n_cells
        v1 = cell_to_vertex[c, 1]
        v2 = cell_to_vertex[c, 2]
        v3 = cell_to_vertex[c, 3]
        nx1 = cell_vertex_normal[c, 1, 1]
        ny1 = cell_vertex_normal[c, 1, 2]
        nx2 = cell_vertex_normal[c, 2, 1]
        ny2 = cell_vertex_normal[c, 2, 2]
        nx3 = cell_vertex_normal[c, 3, 1]
        ny3 = cell_vertex_normal[c, 3, 2]
        cell_div = -(ux[v1] * nx1 + uy[v1] * ny1 +
                     ux[v2] * nx2 + uy[v2] * ny2 +
                     ux[v3] * nx3 + uy[v3] * ny3) / 3.0
        div_u[v1] = div_u[v1] + cell_div
        div_u[v2] = div_u[v2] + cell_div
        div_u[v3] = div_u[v3] + cell_div
    end
    return nothing
end

# gradient_from_scalar(cell_to_vertex, cell_vertex_normal, p, grad_x, grad_y, n_cells)
#
# Vertex-centered discrete gradient. Same exact reformulation as
# divergence_from_velocity above (see that function's docstring for the
# full derivation): each cell contracts its three ACTUAL per-vertex
# nodal values of p (not a cell average) against cell_vertex_normal via
# the standard P1 gradient formula, and scatter-adds the SAME resulting
# vector into all three of the cell's vertices. This is the true closed
# boundary-flux integral of each of the cell's three equal-area (1/3)
# vertex "kites", so it needs no separate boundary closure -- internal
# mesh edges' kite segments cancel automatically between the two cells
# sharing them, and boundary edges' segments are already fully included
# in their one owning cell's contribution. grad_x and grad_y are
# assumed zero-initialized by the caller on entry.
#
# cell_to_vertex: n_cells x 3 array, global vertex index of each cell's
#                 three local vertices (1-based)
# cell_vertex_normal: n_cells x 3 x 2 array of per-vertex dual-normal
#                      vectors, as in scatter_convective_flux
# p: scalar field at every vertex, length n_pts
# grad_x: output array, length n_pts, accumulated in place
# grad_y: output array, length n_pts, accumulated in place
# n_cells: number of cells
function gradient_from_scalar(cell_to_vertex, cell_vertex_normal, p, grad_x, grad_y, n_cells)
    for c = 1:n_cells
        v1 = cell_to_vertex[c, 1]
        v2 = cell_to_vertex[c, 2]
        v3 = cell_to_vertex[c, 3]
        nx1 = cell_vertex_normal[c, 1, 1]
        ny1 = cell_vertex_normal[c, 1, 2]
        nx2 = cell_vertex_normal[c, 2, 1]
        ny2 = cell_vertex_normal[c, 2, 2]
        nx3 = cell_vertex_normal[c, 3, 1]
        ny3 = cell_vertex_normal[c, 3, 2]
        cell_grad_x = -(p[v1] * nx1 + p[v2] * nx2 + p[v3] * nx3) / 3.0
        cell_grad_y = -(p[v1] * ny1 + p[v2] * ny2 + p[v3] * ny3) / 3.0
        grad_x[v1] = grad_x[v1] + cell_grad_x
        grad_x[v2] = grad_x[v2] + cell_grad_x
        grad_x[v3] = grad_x[v3] + cell_grad_x
        grad_y[v1] = grad_y[v1] + cell_grad_y
        grad_y[v2] = grad_y[v2] + cell_grad_y
        grad_y[v3] = grad_y[v3] + cell_grad_y
    end
    return nothing
end


# scatter_vorticity_flux(cell_to_vertex, cell_vertex_normal, ux, uy, vort_raw, n_cells)
#
# Raw (undivided) scatter sum for the vorticity omega = d(uy)/dx -
# d(ux)/dy. Same exact reformulation as divergence_from_velocity and
# gradient_from_scalar above (see divergence_from_velocity's docstring
# for the full derivation): each cell contracts its three actual
# per-vertex nodal (ux, uy) values against cell_vertex_normal via the
# standard P1 formula for d(uy)/dx and d(ux)/dy separately, combines
# them into the cell's constant vorticity, and scatter-adds the SAME
# value into all three of the cell's vertices. No separate boundary
# closure is needed, for the same reason as the other two operators.
# vort_raw is assumed zero-initialized by the caller on entry.
#
# cell_to_vertex: n_cells x 3 array, global vertex index of each cell's
#                 three local vertices (1-based)
# cell_vertex_normal: n_cells x 3 x 2 array of per-vertex dual-normal
#                      vectors, as in scatter_convective_flux
# ux: x-velocity at every vertex, length n_pts
# uy: y-velocity at every vertex, length n_pts
# vort_raw: output array, length n_pts, accumulated in place
# n_cells: number of cells
function scatter_vorticity_flux(cell_to_vertex, cell_vertex_normal, ux, uy, vort_raw, n_cells)
    for c = 1:n_cells
        v1 = cell_to_vertex[c, 1]
        v2 = cell_to_vertex[c, 2]
        v3 = cell_to_vertex[c, 3]
        nx1 = cell_vertex_normal[c, 1, 1]
        ny1 = cell_vertex_normal[c, 1, 2]
        nx2 = cell_vertex_normal[c, 2, 1]
        ny2 = cell_vertex_normal[c, 2, 2]
        nx3 = cell_vertex_normal[c, 3, 1]
        ny3 = cell_vertex_normal[c, 3, 2]
        duy_dx = -(uy[v1] * nx1 + uy[v2] * nx2 + uy[v3] * nx3) / 3.0
        dux_dy = -(ux[v1] * ny1 + ux[v2] * ny2 + ux[v3] * ny3) / 3.0
        cell_vort = duy_dx - dux_dy
        vort_raw[v1] = vort_raw[v1] + cell_vort
        vort_raw[v2] = vort_raw[v2] + cell_vort
        vort_raw[v3] = vort_raw[v3] + cell_vort
    end
    return nothing
end

# ----------------------------------------------------------------------
# Boundary closure for scatter_convective_flux.
#
# divergence_from_velocity, gradient_from_scalar, and
# scatter_vorticity_flux (above) are all built from the cell's ACTUAL
# per-vertex nodal values via the exact P1 formula, scatter-adding the
# SAME cell-constant result to all three of a cell's vertices -- this is
# the true closed boundary-flux integral of every vertex's 1/3-area
# "kite" within that cell (see divergence_from_velocity's docstring for
# the full derivation), so none of them need any separate boundary
# treatment; internal-edge kite segments cancel automatically between
# the two cells sharing them, and boundary-edge segments are already
# fully included in their one owning cell's contribution.
#
# scatter_convective_flux does NOT use that same construction: by
# design (a central, upwind-free scheme for the nonlinear convective
# term) it computes one CELL-AVERAGE flux state per cell and contracts
# it against each vertex's OWN dual-normal vector (different per
# vertex, not scattered uniformly) -- this is intentionally a
# face-flux-difference scheme, not a closed-region reconstruction, and
# changing it would change the numerical method, not just fix a
# consistency bug. Because it keeps the older per-vertex-varying
# construction, it still has the same missing-piece-at-boundary-
# vertices issue the other three operators used to have (see the
# now-removed scatter_boundary_gradient/divergence/vorticity_closure
# functions' history for the mechanism): a boundary vertex's dual cell
# is closed by cell_vertex_normal's "interior-fan" segments PLUS two
# more that run along the physical domain boundary itself, from the
# vertex to the midpoint of each of its two incident boundary edges,
# and cell_vertex_normal has no data for those.
#
# The function below adds exactly that missing piece, for every
# boundary edge (box faces AND obstacle surfaces -- any edge_marker !=
# 0; see ns_driver.jl's all_boundary_edge_arrays). For boundary edge
# (va, vb) -- with (va, vb) given in the CCW-consistent direction
# all_boundary_edge_arrays constructs, NOT an arbitrary/sorted order;
# see that function's docstring for why the direction matters here --
# va's own half-segment (va to the edge midpoint) integrates a LINEAR
# state f(t) = f(va) + t*(f(vb)-f(va)) over t in [0, 0.5], giving
# (3*f(va)+f(vb))/4 when combined with the FULL edge vector 2*edge_normal
# (edge_normal is stored at cell_vertex_normal's half scale); vb's own
# half-segment (midpoint to vb) integrates t in [0.5, 1], giving
# (f(va)+3*f(vb))/4. This weighting is exact for any FIELD that is
# affine along the edge (confirmed both analytically and against
# numerical line-integral quadrature on a generic non-axis-aligned test
# segment) -- but scatter_convective_flux's flux state (ux*ux, ux*uy,
# uy*uy) is quadratic in the fields, so no single closed-form weighting
# is exact for it in general (the same limitation the interior
# cell-average scheme already has, by design). The closure below still
# uses this same near-vertex-weighted (3:1) state, rather than a flat
# average, for consistency with the interior scheme's spirit and to
# avoid a spurious, non-mesh-convergent artifact at low-connectivity
# boundary vertices (particularly the 4 mesh corners, where only a
# single cell is incident and there is no neighboring cell for a flat
# average's error to cancel against); it is not claimed to be exact.
# ----------------------------------------------------------------------

# scatter_boundary_convective_closure(edge_to_vertex, edge_normal, ux, uy, res_ux, res_uy, n_edges)
#
# Boundary closure for scatter_convective_flux. See the block comment
# above.
#
# edge_to_vertex: n_edges x 2 array, global vertex indices of each
#                 boundary edge's two endpoints (1-based), in the
#                 CCW-consistent direction all_boundary_edge_arrays
#                 constructs
# edge_normal: n_edges x 2 array, this edge's owning cell's dual-normal
#              vector at the local vertex opposite the edge, outward
#              from the domain, at median-dual (halved) scale
# ux: x-velocity at every vertex, length n_pts
# uy: y-velocity at every vertex, length n_pts
# res_ux: output array, length n_pts, accumulated in place
# res_uy: output array, length n_pts, accumulated in place
# n_edges: number of boundary edges
function scatter_boundary_convective_closure(edge_to_vertex, edge_normal, ux, uy, res_ux, res_uy, n_edges)
    for e = 1:n_edges
        va = edge_to_vertex[e, 1]
        vb = edge_to_vertex[e, 2]
        nx = edge_normal[e, 1]
        ny = edge_normal[e, 2]

        ux_near_va = (3.0 * ux[va] + ux[vb]) / 4.0
        uy_near_va = (3.0 * uy[va] + uy[vb]) / 4.0
        fxx_a = ux_near_va * ux_near_va
        fxy_a = ux_near_va * uy_near_va
        fyy_a = uy_near_va * uy_near_va
        res_ux[va] = res_ux[va] + fxx_a * nx + fxy_a * ny
        res_uy[va] = res_uy[va] + fxy_a * nx + fyy_a * ny

        ux_near_vb = (ux[va] + 3.0 * ux[vb]) / 4.0
        uy_near_vb = (uy[va] + 3.0 * uy[vb]) / 4.0
        fxx_b = ux_near_vb * ux_near_vb
        fxy_b = ux_near_vb * uy_near_vb
        fyy_b = uy_near_vb * uy_near_vb
        res_ux[vb] = res_ux[vb] + fxx_b * nx + fxy_b * ny
        res_uy[vb] = res_uy[vb] + fxy_b * nx + fyy_b * ny
    end
    return nothing
end

# vec_divide(x, y, z, n)
#
# Elementwise division z = x / y. Used to turn a raw scatter sum (an
# integral over a vertex's dual cell, as produced by
# divergence_from_velocity, gradient_from_scalar, or
# scatter_vorticity_flux) into a pointwise rate by dividing through by
# the lumped dual-cell volume.
#
# x: numerator array, length n
# y: denominator array, length n
# z: output array, length n, filled in place (may alias x)
# n: number of elements
function vec_divide(x, y, z, n)
    for i = 1:n
        z[i] = x[i] / y[i]
    end
    return nothing
end

# rk_combine(alpha, x, beta, y, z, n)
#
# General two-array linear combination z = alpha*x + beta*y. Generalizes
# mg_kernels.jl's vec_axpy (whose second coefficient is fixed at 1) to
# the arbitrary pair of coefficients needed by Shu-Osher-style
# Runge-Kutta stage combinations, e.g. SSP-RK2's final combination
# z = 0.5*x + 0.5*y.
#
# alpha: scalar multiplier for x
# x: first input array, length n
# beta: scalar multiplier for y
# y: second input array, length n
# z: output array, length n, filled in place (may alias x or y)
# n: number of elements
function rk_combine(alpha, x, beta, y, z, n)
    for i = 1:n
        z[i] = alpha * x[i] + beta * y[i]
    end
    return nothing
end

# scatter_values(src, idx_map, dst, n)
#
# Inverse of mg_kernels.jl's gather_values: copies dst[idx_map[k]] =
# src[k] for k = 1..n. Used every time step to write Dirichlet boundary
# values (for a velocity component or for pressure) into their
# positions in a full-length field array, given a precomputed index map
# built during preprocessing. Assumes idx_map has no repeated entries,
# so every write lands at a distinct position and the loop is iteration
# independent.
#
# src: source array of values to scatter, length n
# idx_map: array of length n; idx_map[k] is the index into dst that
#          src[k] should be written to
# dst: output array, written in place at the mapped positions
# n: number of entries to scatter
function scatter_values(src, idx_map, dst, n)
    # each write lands at its own mapped position, independent of every
    # other k
    for k = 1:n
        j = idx_map[k]
        dst[j] = src[k]
    end
    return nothing
end

# max_speed(ux, uy, n, out)
#
# Maximum velocity magnitude max(sqrt(ux^2 + uy^2)) over all n points,
# written into a length-1 output array. Used to pick a stable explicit
# time step from a CFL condition. This is a genuine running-maximum
# reduction, so the loop variable is prefixed i_seq_.
#
# ux: x-velocity at every point, length n
# uy: y-velocity at every point, length n
# n: number of points
# out: length-1 output array; out[1] receives the maximum speed
function max_speed(ux, uy, n, out)
    s = 0.0
    # running maximum accumulates sequentially
    for i_seq_k = 1:n
        speed = sqrt(ux[i_seq_k] * ux[i_seq_k] + uy[i_seq_k] * uy[i_seq_k])
        s = max(s, speed)
    end
    out[1] = s
    return nothing
end

# surface_traction(edge_to_vertex, edge_normal, p, dudx, dudy, dvdx, dvdy, nu, fx_out, fy_out, n_edges)
#
# Integrated pressure + viscous surface traction (drag/lift force) over
# a set of boundary edges -- typically the obstacle's boundary, selected
# by the caller from /boundary/edge_markers -- written into length-1
# output arrays fx_out, fy_out. Each edge's traction is evaluated from
# the average of pressure and velocity-gradient components at its two
# endpoint vertices, contracted against the edge's outward area-normal
# vector (already scaled by edge length): t = -p*n + nu*(grad(u) +
# grad(u)^T)*n. This is a genuine running sum over edges, so the loop
# variable is prefixed i_seq_.
#
# edge_to_vertex: n_edges x 2 array, global vertex indices of each
#                 boundary edge's two endpoints (1-based)
# edge_normal: n_edges x 2 array, outward area-normal vector (unit
#              normal times edge length) of each boundary edge
# p: pressure at every vertex, length n_pts
# dudx: d(ux)/dx at every vertex, length n_pts
# dudy: d(ux)/dy at every vertex, length n_pts
# dvdx: d(uy)/dx at every vertex, length n_pts
# dvdy: d(uy)/dy at every vertex, length n_pts
# nu: kinematic viscosity
# fx_out: length-1 output array; fx_out[1] receives the total x-force
# fy_out: length-1 output array; fy_out[1] receives the total y-force
# n_edges: number of boundary edges to integrate over
function surface_traction(edge_to_vertex, edge_normal, p, dudx, dudy, dvdx, dvdy, nu, fx_out, fy_out, n_edges)
    sx = 0.0
    sy = 0.0
    # each edge's traction adds onto the running total force
    for i_seq_e = 1:n_edges
        va = edge_to_vertex[i_seq_e, 1]
        vb = edge_to_vertex[i_seq_e, 2]
        p_avg = (p[va] + p[vb]) / 2.0
        gxx_avg = (dudx[va] + dudx[vb]) / 2.0
        gxy_avg = (dudy[va] + dudy[vb]) / 2.0
        gyx_avg = (dvdx[va] + dvdx[vb]) / 2.0
        gyy_avg = (dvdy[va] + dvdy[vb]) / 2.0
        nx = edge_normal[i_seq_e, 1]
        ny = edge_normal[i_seq_e, 2]
        # traction t = -p*n + nu*(grad(u) + grad(u)^T)*n
        tx = -p_avg * nx + nu * (2.0 * gxx_avg * nx + (gxy_avg + gyx_avg) * ny)
        ty = -p_avg * ny + nu * ((gxy_avg + gyx_avg) * nx + 2.0 * gyy_avg * ny)
        sx = sx + tx
        sy = sy + ty
    end
    fx_out[1] = sx
    fy_out[1] = sy
    return nothing
end
