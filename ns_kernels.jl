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
# Vertex-centered discrete divergence: for each cell, forms the
# cell-average velocity and contracts it against each of the cell's
# three dual-normal vectors, scatter-adding the result into div_u. Used
# to build the pressure-Poisson right-hand side div(u*) from the
# provisional (pre-projection) velocity. div_u is assumed
# zero-initialized by the caller on entry.
#
# cell_to_vertex: n_cells x 3 array, global vertex index of each cell's
#                 three local vertices (1-based)
# cell_vertex_normal: n_cells x 3 x 2 array of per-vertex dual-normal
#                      vectors, as in scatter_convective_flux
# ux: x-velocity at every vertex, length n_pts
# uy: y-velocity at every vertex, length n_pts
# div_u: output array, length n_pts, accumulated in place
# n_cells: number of cells
function divergence_from_velocity(cell_to_vertex, cell_vertex_normal, ux, uy, div_u, n_cells)
    for c = 1:n_cells
        v1 = cell_to_vertex[c, 1]
        v2 = cell_to_vertex[c, 2]
        v3 = cell_to_vertex[c, 3]
        ux_avg = (ux[v1] + ux[v2] + ux[v3]) / 3.0
        uy_avg = (uy[v1] + uy[v2] + uy[v3]) / 3.0
        nx1 = cell_vertex_normal[c, 1, 1]
        ny1 = cell_vertex_normal[c, 1, 2]
        div_u[v1] = div_u[v1] + ux_avg * nx1 + uy_avg * ny1
        nx2 = cell_vertex_normal[c, 2, 1]
        ny2 = cell_vertex_normal[c, 2, 2]
        div_u[v2] = div_u[v2] + ux_avg * nx2 + uy_avg * ny2
        nx3 = cell_vertex_normal[c, 3, 1]
        ny3 = cell_vertex_normal[c, 3, 2]
        div_u[v3] = div_u[v3] + ux_avg * nx3 + uy_avg * ny3
    end
    return nothing
end

# gradient_from_scalar(cell_to_vertex, cell_vertex_normal, p, grad_x, grad_y, n_cells)
#
# Vertex-centered discrete gradient: for each cell, forms the
# cell-average of a scalar field and scatters it, weighted by each of
# the cell's three dual-normal vectors, into grad_x/grad_y. Built from
# the same per-cell-average-and-dual-normal-contraction pattern as
# divergence_from_velocity, so the two operators are assembled from
# consistent geometric data. Both this kernel and
# divergence_from_velocity produce raw scatter sums (an integral over
# each vertex's dual cell); the caller divides by lumped vertex volume
# afterward to turn them into pointwise rates. grad_x and grad_y are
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
        p_avg = (p[v1] + p[v2] + p[v3]) / 3.0
        nx1 = cell_vertex_normal[c, 1, 1]
        ny1 = cell_vertex_normal[c, 1, 2]
        grad_x[v1] = grad_x[v1] + p_avg * nx1
        grad_y[v1] = grad_y[v1] + p_avg * ny1
        nx2 = cell_vertex_normal[c, 2, 1]
        ny2 = cell_vertex_normal[c, 2, 2]
        grad_x[v2] = grad_x[v2] + p_avg * nx2
        grad_y[v2] = grad_y[v2] + p_avg * ny2
        nx3 = cell_vertex_normal[c, 3, 1]
        ny3 = cell_vertex_normal[c, 3, 2]
        grad_x[v3] = grad_x[v3] + p_avg * nx3
        grad_y[v3] = grad_y[v3] + p_avg * ny3
    end
    return nothing
end

# scatter_vorticity_flux(cell_to_vertex, cell_vertex_normal, ux, uy, vort_raw, n_cells)
#
# Raw (undivided) scatter sum for the vorticity omega = d(uy)/dx -
# d(ux)/dy, built with the same per-cell-average-and-dual-normal
# pattern as gradient_from_scalar applied separately to ux and uy and
# then combined, but accumulated directly into one output array. The
# caller divides vort_raw by lumped vertex volume to obtain the
# pointwise vorticity field. vort_raw is assumed zero-initialized by the
# caller on entry.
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
        ux_avg = (ux[v1] + ux[v2] + ux[v3]) / 3.0
        uy_avg = (uy[v1] + uy[v2] + uy[v3]) / 3.0
        nx1 = cell_vertex_normal[c, 1, 1]
        ny1 = cell_vertex_normal[c, 1, 2]
        vort_raw[v1] = vort_raw[v1] + uy_avg * nx1 - ux_avg * ny1
        nx2 = cell_vertex_normal[c, 2, 1]
        ny2 = cell_vertex_normal[c, 2, 2]
        vort_raw[v2] = vort_raw[v2] + uy_avg * nx2 - ux_avg * ny2
        nx3 = cell_vertex_normal[c, 3, 1]
        ny3 = cell_vertex_normal[c, 3, 2]
        vort_raw[v3] = vort_raw[v3] + uy_avg * nx3 - ux_avg * ny3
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
