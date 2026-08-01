# mg_kernels.jl
#
# Skill-jade-compliant numerical kernels for a geometric/algebraic multigrid
# solver for -Laplace(u) = f on 2-D triangular (P1 finite element) meshes.
#
# Every function in this file follows the skill-jade house style: snake_case
# names, untyped positional arguments, no in-function array allocation, no
# broadcasting, no indirect indexing, no compound assignment, `=`-style loop
# headers with named iteration variables (sequential ones prefixed
# `i_seq_`), only Fortran-intrinsic-equivalent calls, and an explicit
# `return nothing` as the last line of every function.
#
# These kernels are deliberately "dumb": they only read and write into
# arrays the caller already allocated. All of the bookkeeping that needs
# dynamic/irregular data structures (building sparsity patterns, building
# the multigrid hierarchy, reading mesh files) lives in mg_driver.jl instead,
# per the project's pre/post-processing exemption from skill-jade's rules.

# tri_stiffness(x1, y1, x2, y2, x3, y3, ke)
#
# Local 3x3 P1 (linear) finite-element stiffness matrix for one triangle:
# ke[i,j] = integral over the triangle of grad(phi_i) . grad(phi_j), using
# the standard closed-form formula for a straight-sided triangle. The 3x3
# matrix is written out entry-by-entry (rather than looped) because looping
# would require a small local array of edge coefficients, which rule 8
# (no in-function allocation) forbids; three named scalars per coefficient
# are used instead.
#
# x1, y1: coordinates of local vertex 1
# x2, y2: coordinates of local vertex 2
# x3, y3: coordinates of local vertex 3
# ke: 3x3 output array, filled in place with the local stiffness matrix
function tri_stiffness(x1, y1, x2, y2, x3, y3, ke)
    # edge-opposite coefficients from the standard P1 gradient formula:
    # grad(phi_i) = (b_i, c_i) / (2*area)
    b1 = y2 - y3
    b2 = y3 - y1
    b3 = y1 - y2
    c1 = x3 - x2
    c2 = x1 - x3
    c3 = x2 - x1
    # twice the signed triangle area (positive for a CCW-ordered triangle)
    area2 = x1 * (y2 - y3) + x2 * (y3 - y1) + x3 * (y1 - y2)
    four_area = 2.0 * area2
    # ke[i,j] = (b_i*b_j + c_i*c_j) / (4*area); symmetric, so off-diagonal
    # entries are computed once and copied
    ke[1, 1] = (b1 * b1 + c1 * c1) / four_area
    ke[1, 2] = (b1 * b2 + c1 * c2) / four_area
    ke[1, 3] = (b1 * b3 + c1 * c3) / four_area
    ke[2, 1] = ke[1, 2]
    ke[2, 2] = (b2 * b2 + c2 * c2) / four_area
    ke[2, 3] = (b2 * b3 + c2 * c3) / four_area
    ke[3, 1] = ke[1, 3]
    ke[3, 2] = ke[2, 3]
    ke[3, 3] = (b3 * b3 + c3 * c3) / four_area
    return nothing
end

# assemble_stiffness(cell_to_vertex, points, cell_dof_map, ke, a_val, n_cells)
#
# Assembles the global P1 stiffness matrix by looping over cells, computing
# each cell's local 3x3 stiffness matrix, and scatter-adding its nine
# entries into the (already-allocated, zero-initialized) global CSR value
# array. A precomputed map from (cell, local row, local col) to CSR slot
# index tells each local entry exactly which a_val slot to accumulate into,
# so no indirect/searching indexing happens inside this kernel.
#
# cell_to_vertex: n_cells x 3 array, global vertex index of each cell's
#                 three local vertices (1-based)
# points: n_pts x 2 array, (x,y) coordinates of every vertex
# cell_dof_map: n_cells x 3 x 3 array; cell_dof_map[c,i,j] is the CSR slot
#               in a_val that local entry (i,j) of cell c contributes to
# ke: 3x3 scratch array, reused every cell to hold the local stiffness matrix
# a_val: global CSR value array, assumed zero-initialized on entry; entries
#        are accumulated (added) into in place
# n_cells: number of cells
function assemble_stiffness(cell_to_vertex, points, cell_dof_map, ke, a_val, n_cells)
    # every cell's contribution is computed independently of every other
    # cell; two cells sharing a vertex both add into the same a_val slot,
    # but addition is commutative, so processing order never changes the
    # final assembled value -- this is a scatter-add, not a running
    # accumulator, so a plain loop variable is used (not i_seq_)
    for c = 1:n_cells
        v1 = cell_to_vertex[c, 1]
        v2 = cell_to_vertex[c, 2]
        v3 = cell_to_vertex[c, 3]
        x1 = points[v1, 1]
        y1 = points[v1, 2]
        x2 = points[v2, 1]
        y2 = points[v2, 2]
        x3 = points[v3, 1]
        y3 = points[v3, 2]
        tri_stiffness(x1, y1, x2, y2, x3, y3, ke)
        for i = 1:3
            for j = 1:3
                slot = cell_dof_map[c, i, j]
                a_val[slot] = a_val[slot] + ke[i, j]
            end
        end
    end
    return nothing
end

# gather_values(src, idx_map, dst, n)
#
# Copies dst[k] = src[idx_map[k]] for k = 1..n. Used throughout the driver
# code to extract a sub-matrix's CSR values from a larger CSR value array,
# to pull a matrix's diagonal entries into their own array, or to gather a
# right-hand-side vector down onto an interior-only index set, given a
# precomputed index map built during preprocessing.
#
# src: source array to gather from
# idx_map: array of length n; idx_map[k] is the index into src to read for
#          output position k
# dst: output array of length n, filled with the gathered values
# n: number of entries to gather
function gather_values(src, idx_map, dst, n)
    # each output entry depends only on its own map lookup, independent of
    # every other k
    for k = 1:n
        j = idx_map[k]
        dst[k] = src[j]
    end
    return nothing
end

# csr_matvec(a_ptr, a_col, a_val, x, y, n)
#
# Sparse matrix-vector product y = A*x for A stored in compressed sparse
# row (CSR) format. Reused throughout the multigrid driver for residual
# computation, restriction (with A = R), and prolongation (with A = P).
#
# a_ptr: CSR row pointers, length n+1 (1-based: row i's entries live at
#        a_val[a_ptr[i] : a_ptr[i+1]-1])
# a_col: CSR column indices, length nnz
# a_val: CSR values, length nnz
# x: input vector, length equal to A's number of columns
# y: output vector, length n, filled in place with A*x
# n: number of rows of A
function csr_matvec(a_ptr, a_col, a_val, x, y, n)
    # each row's dot product is independent of every other row
    for i = 1:n
        p_start = a_ptr[i]
        p_end = a_ptr[i + 1] - 1
        s = 0.0
        # this row's dot product accumulates sequentially
        for i_seq_k = p_start:p_end
            j = a_col[i_seq_k]
            s = s + a_val[i_seq_k] * x[j]
        end
        y[i] = s
    end
    return nothing
end

# vec_add(x, y, z, n)
#
# Elementwise vector sum z = x + y.
#
# x: first input array, length n
# y: second input array, length n
# z: output array, length n, filled in place (may alias x or y)
# n: number of elements
function vec_add(x, y, z, n)
    for i = 1:n
        z[i] = x[i] + y[i]
    end
    return nothing
end

# vec_sub(x, y, z, n)
#
# Elementwise vector difference z = x - y.
#
# x: first input array, length n
# y: second input array, length n
# z: output array, length n, filled in place (may alias x or y)
# n: number of elements
function vec_sub(x, y, z, n)
    for i = 1:n
        z[i] = x[i] - y[i]
    end
    return nothing
end

# vec_scale(x, alpha, y, n)
#
# Elementwise scaling y = alpha * x.
#
# x: input array, length n
# alpha: scalar multiplier
# y: output array, length n, filled in place (may alias x)
# n: number of elements
function vec_scale(x, alpha, y, n)
    for i = 1:n
        y[i] = alpha * x[i]
    end
    return nothing
end

# vec_axpy(alpha, x, y, z, n)
#
# Elementwise combination z = alpha*x + y (a classic "axpy" update).
# Passing the same array for y and z performs the update in place.
#
# alpha: scalar multiplier
# x: input array, length n
# y: input array, length n
# z: output array, length n, filled in place (may alias y)
# n: number of elements
function vec_axpy(alpha, x, y, z, n)
    for i = 1:n
        z[i] = alpha * x[i] + y[i]
    end
    return nothing
end

# vec_copy(x, y, n)
#
# Elementwise copy y = x.
#
# x: input array, length n
# y: output array, length n, filled in place
# n: number of elements
function vec_copy(x, y, n)
    for i = 1:n
        y[i] = x[i]
    end
    return nothing
end

# vec_norm2(x, n, out)
#
# Euclidean (L2) norm of a vector, written into a length-1 output array.
#
# x: input array, length n
# n: number of elements
# out: length-1 output array; out[1] receives the norm
function vec_norm2(x, n, out)
    s = 0.0
    # sum of squares accumulates sequentially
    for i_seq_k = 1:n
        s = s + x[i_seq_k] * x[i_seq_k]
    end
    out[1] = sqrt(s)
    return nothing
end

# rhs_from_source(f_vals, vol, b, n)
#
# Builds a lumped-mass (nodal-quadrature) load vector b[i] = f_vals[i] *
# vol[i], where vol[i] is vertex i's barycentric dual area (the mesh
# file's /vertex_vol dataset already supplies this).
#
# f_vals: source term f evaluated at every vertex, length n
# vol: per-vertex dual volume (area), length n
# b: output array, length n, filled in place
# n: number of vertices
function rhs_from_source(f_vals, vol, b, n)
    for i = 1:n
        b[i] = f_vals[i] * vol[i]
    end
    return nothing
end

# sym_gauss_seidel_sweep(a_ptr, a_col, a_val, diag_val, b, x, n)
#
# One symmetric Gauss-Seidel smoothing sweep for A x = b (A in CSR
# format): a forward sweep i=1..n followed by a backward sweep i=n..1,
# each unknown updated in place using the most recently updated values of
# its neighbors. This is a genuinely sequential kernel -- row i's update
# depends on rows already updated earlier in the same sweep -- so both
# sweeps use i_seq_-prefixed loop variables. x is updated in place.
#
# a_ptr: CSR row pointers, length n+1
# a_col: CSR column indices, length nnz
# a_val: CSR values, length nnz
# diag_val: precomputed diagonal entries A[i,i], length n
# b: right-hand side, length n
# x: current iterate, length n; updated in place
# n: number of unknowns
function sym_gauss_seidel_sweep(a_ptr, a_col, a_val, diag_val, b, x, n)
    # forward sweep: row i's update sees every earlier row's new value
    for i_seq_i = 1:n
        p_start = a_ptr[i_seq_i]
        p_end = a_ptr[i_seq_i + 1] - 1
        s = b[i_seq_i]
        # subtract the full row's contribution using the latest x values
        for i_seq_k = p_start:p_end
            j = a_col[i_seq_k]
            s = s - a_val[i_seq_k] * x[j]
        end
        # the loop above also subtracted the diagonal term diag*x[i];
        # add it back so only the off-diagonal part has been removed
        s = s + diag_val[i_seq_i] * x[i_seq_i]
        x[i_seq_i] = s / diag_val[i_seq_i]
    end
    # backward sweep: same update, visiting rows in reverse order
    for i_seq_i = 1:n
        i_row = n + 1 - i_seq_i
        p_start = a_ptr[i_row]
        p_end = a_ptr[i_row + 1] - 1
        s = b[i_row]
        for i_seq_k = p_start:p_end
            j = a_col[i_seq_k]
            s = s - a_val[i_seq_k] * x[j]
        end
        s = s + diag_val[i_row] * x[i_row]
        x[i_row] = s / diag_val[i_row]
    end
    return nothing
end

# weighted_jacobi_sweep(a_ptr, a_col, a_val, diag_val, b, x_old, x_new, omega, n)
#
# One weighted Jacobi smoothing sweep for A x = b (A in CSR format).
# Every row's new value is computed purely from x_old, so rows are
# independent of one another -- this is the iteration-independent
# counterpart to sym_gauss_seidel_sweep. x_old and x_new must be distinct
# arrays (x_old is read only, x_new is the freshly computed iterate).
#
# a_ptr: CSR row pointers, length n+1
# a_col: CSR column indices, length nnz
# a_val: CSR values, length nnz
# diag_val: precomputed diagonal entries A[i,i], length n
# b: right-hand side, length n
# x_old: current iterate, length n (read only)
# x_new: output array, length n; receives the updated iterate
# omega: Jacobi relaxation weight
# n: number of unknowns
function weighted_jacobi_sweep(a_ptr, a_col, a_val, diag_val, b, x_old, x_new, omega, n)
    # every row's update reads only x_old, so rows do not depend on each other
    for i = 1:n
        p_start = a_ptr[i]
        p_end = a_ptr[i + 1] - 1
        s = 0.0
        # this row's dot product with x_old accumulates sequentially
        for i_seq_k = p_start:p_end
            j = a_col[i_seq_k]
            s = s + a_val[i_seq_k] * x_old[j]
        end
        r = b[i] - s
        x_new[i] = x_old[i] + omega * r / diag_val[i]
    end
    return nothing
end

# dense_from_csr(a_ptr, a_col, a_val, a_dense, n)
#
# Converts a small CSR matrix into dense storage. Used once, during
# multigrid setup, to prepare the coarsest level for a dense Cholesky
# direct solve.
#
# a_ptr: CSR row pointers, length n+1
# a_col: CSR column indices, length nnz
# a_val: CSR values, length nnz
# a_dense: n x n output array, filled in place (structural zeros included)
# n: matrix dimension
function dense_from_csr(a_ptr, a_col, a_val, a_dense, n)
    # clear every entry first, since CSR only lists the nonzero structure
    for i = 1:n
        for j = 1:n
            a_dense[i, j] = 0.0
        end
    end
    # scatter each row's nonzeros into the dense layout; independent writes
    for i = 1:n
        p_start = a_ptr[i]
        p_end = a_ptr[i + 1] - 1
        for k = p_start:p_end
            j = a_col[k]
            a_dense[i, j] = a_val[k]
        end
    end
    return nothing
end

# cholesky_factor(a, n)
#
# In-place lower-triangular Cholesky factorization of a symmetric positive
# definite matrix stored densely: on entry a holds A (only the lower
# triangle, including the diagonal, is read); on exit the lower triangle
# of a holds L such that A = L*L^T. Rows must be processed in increasing
# order (row i needs every row j < i already finished), and within a row
# the entries must be processed in increasing column order (entry (i,j)
# needs entries (i,1..j-1) of the same row, computed earlier in the same
# pass) -- both loops are therefore genuinely sequential.
#
# a: n x n dense array, factorized in place (lower triangle overwritten)
# n: matrix dimension
function cholesky_factor(a, n)
    for i_seq_i = 1:n
        # off-diagonal entries of this row, in increasing column order
        for i_seq_j = 1:i_seq_i - 1
            s = 0.0
            # inner dot product accumulates sequentially
            for i_seq_k = 1:i_seq_j - 1
                s = s + a[i_seq_i, i_seq_k] * a[i_seq_j, i_seq_k]
            end
            a[i_seq_i, i_seq_j] = (a[i_seq_i, i_seq_j] - s) / a[i_seq_j, i_seq_j]
        end
        # diagonal entry of this row
        s = 0.0
        for i_seq_k = 1:i_seq_i - 1
            s = s + a[i_seq_i, i_seq_k] * a[i_seq_i, i_seq_k]
        end
        a[i_seq_i, i_seq_i] = sqrt(a[i_seq_i, i_seq_i] - s)
    end
    return nothing
end

# cholesky_solve(a, b, x, n)
#
# Solves A x = b given the Cholesky factor L stored in the lower triangle
# of a (as produced by cholesky_factor), via forward substitution (L y = b)
# followed by back substitution (L^T x = y). Both substitutions are
# genuinely sequential recurrences.
#
# a: n x n array holding L (lower-triangular Cholesky factor)
# b: right-hand side array, length n
# x: output array, length n; receives the solution (also used as scratch
#    for the intermediate forward-substitution result)
# n: matrix dimension
function cholesky_solve(a, b, x, n)
    # forward solve L y = b; y overwrites x
    for i_seq_i = 1:n
        s = 0.0
        for i_seq_k = 1:i_seq_i - 1
            s = s + a[i_seq_i, i_seq_k] * x[i_seq_k]
        end
        x[i_seq_i] = (b[i_seq_i] - s) / a[i_seq_i, i_seq_i]
    end
    # backward solve L^T z = y; z overwrites x, visited in reverse order
    for i_seq_i = 1:n
        i_row = n + 1 - i_seq_i
        s = 0.0
        for i_seq_k = i_row + 1:n
            s = s + a[i_seq_k, i_row] * x[i_seq_k]
        end
        x[i_row] = (x[i_row] - s) / a[i_row, i_row]
    end
    return nothing
end
