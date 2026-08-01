# mg_driver.jl
#
# Orchestration / preprocessing code for the triangular-mesh Poisson
# multigrid solver. Per the project brief, this file is NOT held to the
# skill-jade kernel style -- it does the bookkeeping that genuinely needs
# ordinary Julia data structures (Dict, SparseArrays, growable Vectors,
# recursion over a level hierarchy), and delegates every actual flop-heavy
# numerical operation to the flat-array kernels in mg_kernels.jl.
#
# No custom `struct` types are defined anywhere in this file. Both
# composite pieces of data this solver needs to carry around --
# the Dirichlet interior/boundary split, and the multigrid level
# hierarchy -- are represented purely as plain Arrays (Vector{Int64},
# Vector{Float64}, and, for the hierarchy, Vector{Vector{Int64}} /
# Vector{Vector{Float64}} / Vector{Matrix{Float64}} indexed by level) and
# scalars (Int64/Float64), exactly the same "shapes" mg_kernels.jl's
# kernels themselves use. Functions return these as plain Tuples (a
# built-in, un-named grouping, not a declared type) purely so a single
# call can hand back everything at once; every function that consumes
# them destructures the tuple into individually-named local Vectors
# immediately and then indexes into those Vectors directly (`a_ptr_arr[l]`
# etc.) rather than ever using dot/field access.
#
# Design summary
# --------------
# 1. Mesh reading (read_mesh): loads the subset of writer.py's documented
#    HDF5 schema this solver actually needs (/points, /cell_to_vertex,
#    /vertex_vol, /boundary/point_markers), converting from the file's
#    0-based indices to Julia's 1-based indices.
# 2. Assembly (assemble_full_stiffness): a symbolic pass (SparseArrays +
#    Dict) determines the global stiffness matrix's sparsity pattern and a
#    cell -> CSR-slot map; the actual numeric values are then computed by
#    the assemble_stiffness KERNEL.
# 3. Dirichlet reduction (extract_interior_system): rather than keeping
#    boundary DOFs in the linear system as frozen identity rows (which
#    would need to be carried, unaggregated, through every multigrid
#    level), the boundary values are eliminated up front: the system is
#    reduced to the interior-interior block A_II, with the known boundary
#    contribution folded into the right-hand side via the interior-boundary
#    block A_IB. This keeps every multigrid level a "clean" SPD system with
#    no special-cased rows, and lets aggregation coarsen freely everywhere.
# 4. Hierarchy construction (build_hierarchy): smoothed-aggregation AMG
#    (Vanek-Mandel-Brezina style) built directly from A_II's graph, since
#    writer.py produces one independent mesh per config file rather than a
#    nested geometric refinement sequence (see the derivation's discussion
#    of route (a) vs (b) -- this is route (b), used because only a single
#    fine mesh is available).
# 5. Solve (v_cycle!, full_multigrid!, solve_poisson): recursive V-cycle
#    and nested-iteration (FMG) orchestration, calling the skill-jade
#    kernels in sequence with pre-allocated per-level scratch buffers.

using HDF5
using SparseArrays
using LinearAlgebra
using Printf

include("mg_kernels.jl")

# ----------------------------------------------------------------------
# Small CSC <-> CSR conversion helpers.
#
# Julia's SparseArrays stores matrices in CSC (compressed sparse COLUMN)
# format, but the kernels in mg_kernels.jl expect CSR (compressed sparse
# ROW). Rather than writing a separate CSR type, we exploit the standard
# identity: the CSC representation of M^T has exactly the same
# (colptr, rowval, nzval) layout as the CSR representation of M. So
# converting either direction is just "transpose, then look at the CSC
# fields" (or vice versa).
# ----------------------------------------------------------------------

# Returns (row_ptr, col_ind, val) -- the CSR representation of sparse
# matrix S -- by materializing S' (whose CSC fields ARE that CSR data).
function csr_from_sparse(S)
    st = sparse(S')
    return st.colptr, st.rowval, st.nzval
end

# Inverse of csr_from_sparse: builds a proper SparseMatrixCSC from a CSR
# triple (row_ptr, col_ind, val) of an n x n matrix.
function sparse_from_csr(row_ptr, col_ind, val, n)
    # Interpreting CSR fields directly as CSC fields gives the transpose;
    # transposing back gives the matrix itself.
    mt = SparseMatrixCSC(n, n, row_ptr, col_ind, val)
    return sparse(mt')
end

# ----------------------------------------------------------------------
# Mesh reading
# ----------------------------------------------------------------------

# HDF5.jl reads (and writes) a multi-dimensional dataset with its axis
# ORDER reversed relative to how h5py/numpy declared it: a dataset that
# is (n, m) in the file (row-major, as every writer.py/h5py dataset is)
# comes back from `read` as a Julia array of size (m, n), with indices
# reversed too -- raw[j, i] (Julia, 1-based) == file_array[i-1, j-1]
# (numpy, 0-based) -- NOT raw[i,j] as a naive port of Python indexing
# code would assume. This was checked directly against a real writer.py
# .h5 file: reading /cell_to_vertex (numpy shape (n_cells,3)) back with
# HDF5.jl gives size (3, n_cells), and only a full permutedims(raw,
# reverse(1:ndims(raw))) recovers element-for-element agreement with
# h5py's array. 1-D datasets are unaffected (reversing one axis is a
# no-op). This helper applies that correction once, right after every
# multi-dimensional `read`, so every function below this point can index
# results the same way the file's own (n, m, ...) documented shape
# suggests.
function h5read_c(fid, name)
    raw = read(fid, name)
    if ndims(raw) <= 1
        return raw
    end
    return permutedims(raw, collect(ndims(raw):-1:1))
end

# Write-side counterpart of h5read_c: writes `arr` (with Julia's usual
# (n, m, ...) shape/indexing) so the resulting HDF5 dataset has that SAME
# (n, m, ...) shape when read back by h5py/numpy or any other row-major
# tool -- i.e. so files this codebase writes stay compatible with
# writer.py's documented schema instead of silently storing everything
# axis-reversed. Without this, e.g. `write(fid, "points", xy)` for a
# Julia `xy` of size (n_pts, 2) produces a file dataset of shape
# (2, n_pts), not (n_pts, 2) (verified directly: see h5read_c's comment).
function h5write_c(fid, name, arr)
    if ndims(arr) <= 1
        write(fid, name, arr)
    else
        write(fid, name, permutedims(arr, collect(ndims(arr):-1:1)))
    end
    return nothing
end

# Reads the fields this solver needs from a writer.py-schema HDF5 mesh
# file: /points (n_pts x 3, z discarded), /cell_to_vertex (n_cells x 3,
# 0-based in the file), /vertex_vol (n_pts,), /boundary/point_markers
# (n_pts,, 0 = interior). writer.py's actual implementation wasn't
# available to us -- only its documented schema -- so this reader targets
# exactly that documented schema; see make_test_mesh.jl for a minimal
# stand-in mesh writer used for validation.
#
# Returns (xy, ctv, vol, marker, n_pts, n_cells) -- plain arrays and
# scalars, no struct.
function read_mesh(filename)
    points_raw = Float64[]
    ctv_raw = Int64[]
    vol_raw = Float64[]
    marker_raw = Int64[]
    h5open(filename, "r") do fid
        points_raw = h5read_c(fid, "points")
        ctv_raw = h5read_c(fid, "cell_to_vertex")
        vol_raw = h5read_c(fid, "vertex_vol")
        marker_raw = h5read_c(fid, "boundary/point_markers")
    end
    n_pts = size(points_raw, 1)
    n_cells = size(ctv_raw, 1)

    xy = Array{Float64}(undef, n_pts, 2)
    for i = 1:n_pts
        xy[i, 1] = points_raw[i, 1]
        xy[i, 2] = points_raw[i, 2]
    end

    # writer.py's indices are 0-based (numpy/h5py); Julia is 1-based
    ctv = Array{Int64}(undef, n_cells, 3)
    for c = 1:n_cells
        for k = 1:3
            ctv[c, k] = Int64(ctv_raw[c, k]) + 1
        end
    end

    vol = Array{Float64}(undef, n_pts)
    for i = 1:n_pts
        vol[i] = vol_raw[i]
    end

    marker = Array{Int64}(undef, n_pts)
    for i = 1:n_pts
        marker[i] = Int64(marker_raw[i])
    end

    return xy, ctv, vol, marker, n_pts, n_cells
end

# ----------------------------------------------------------------------
# Global stiffness assembly (symbolic pattern in ordinary Julia, numeric
# values via the assemble_stiffness kernel)
# ----------------------------------------------------------------------

# Returns (a_ptr, a_col, a_val), the CSR triple of the full n_pts x n_pts
# stiffness matrix.
function assemble_full_stiffness(xy, ctv, n_pts, n_cells)
    # symbolic pass: every cell contributes a 3x3 block of (row,col) pairs;
    # sparse(I,J,V) automatically merges duplicates from shared vertices,
    # giving us the matrix's nonzero pattern (the values used here are
    # placeholders -- only the pattern matters at this stage)
    ii = Vector{Int64}(undef, 9 * n_cells)
    jj = Vector{Int64}(undef, 9 * n_cells)
    idx = 0
    for c = 1:n_cells
        for a = 1:3
            for b = 1:3
                idx += 1
                ii[idx] = ctv[c, a]
                jj[idx] = ctv[c, b]
            end
        end
    end
    pattern = sparse(ii, jj, ones(Float64, length(ii)), n_pts, n_pts)
    a_ptr, a_col, _ = csr_from_sparse(pattern)
    nnz_a = length(a_col)

    # (row, col) -> CSR slot lookup, used to build the cell -> slot map
    slot_of = Dict{Tuple{Int64,Int64},Int64}()
    sizehint!(slot_of, nnz_a)
    for i = 1:n_pts
        for k = a_ptr[i]:a_ptr[i + 1] - 1
            slot_of[(i, a_col[k])] = k
        end
    end

    cell_dof_map = Array{Int64}(undef, n_cells, 3, 3)
    for c = 1:n_cells
        for a = 1:3
            for b = 1:3
                cell_dof_map[c, a, b] = slot_of[(ctv[c, a], ctv[c, b])]
            end
        end
    end

    a_val = zeros(Float64, nnz_a)
    ke = Array{Float64}(undef, 3, 3)
    # numeric assembly happens entirely inside the skill-jade kernel
    assemble_stiffness(ctv, xy, cell_dof_map, ke, a_val, n_cells)

    return a_ptr, a_col, a_val
end

# ----------------------------------------------------------------------
# Dirichlet boundary reduction: split the full system into an
# interior-interior block (A_II, what the multigrid hierarchy is built
# from) and an interior-boundary coupling block (A_IB, used once to fold
# known boundary values into the interior right-hand side).
#
# Returns a plain tuple of arrays and scalars (no struct):
#   (interior_list, boundary_list,
#    ii_ptr, ii_col, ii_val,
#    ib_ptr, ib_col, ib_val,
#    n_int, n_bnd)
# where interior_list/boundary_list map a local (interior- or
# boundary-only) 1-based index to the corresponding global vertex index.
# ----------------------------------------------------------------------

function extract_interior_system(a_ptr, a_col, a_val, marker, n)
    is_bnd = falses(n)
    for i = 1:n
        is_bnd[i] = marker[i] != 0
    end

    interior_of = zeros(Int64, n)
    boundary_of = zeros(Int64, n)
    interior_list = Int64[]
    boundary_list = Int64[]
    for i = 1:n
        if is_bnd[i]
            push!(boundary_list, i)
            boundary_of[i] = length(boundary_list)
        else
            push!(interior_list, i)
            interior_of[i] = length(interior_list)
        end
    end
    n_int = length(interior_list)
    n_bnd = length(boundary_list)

    # counting-sort style CSR construction: first count each interior
    # row's split between interior and boundary neighbors
    ii_ptr = zeros(Int64, n_int + 1)
    ib_ptr = zeros(Int64, n_int + 1)
    for loc = 1:n_int
        gi = interior_list[loc]
        cnt_ii = 0
        cnt_ib = 0
        for k = a_ptr[gi]:a_ptr[gi + 1] - 1
            gj = a_col[k]
            if is_bnd[gj]
                cnt_ib += 1
            else
                cnt_ii += 1
            end
        end
        ii_ptr[loc + 1] = cnt_ii
        ib_ptr[loc + 1] = cnt_ib
    end
    for loc = 1:n_int
        ii_ptr[loc + 1] += ii_ptr[loc]
        ib_ptr[loc + 1] += ib_ptr[loc]
    end
    nnz_ii = ii_ptr[n_int + 1]
    nnz_ib = ib_ptr[n_int + 1]

    ii_col = zeros(Int64, nnz_ii)
    ii_map = zeros(Int64, nnz_ii)
    ib_col = zeros(Int64, nnz_ib)
    ib_map = zeros(Int64, nnz_ib)
    cursor_ii = copy(ii_ptr)
    cursor_ib = copy(ib_ptr)
    for loc = 1:n_int
        gi = interior_list[loc]
        for k = a_ptr[gi]:a_ptr[gi + 1] - 1
            gj = a_col[k]
            if is_bnd[gj]
                slot = cursor_ib[loc] + 1
                ib_col[slot] = boundary_of[gj]
                ib_map[slot] = k
                cursor_ib[loc] = slot
            else
                slot = cursor_ii[loc] + 1
                ii_col[slot] = interior_of[gj]
                ii_map[slot] = k
                cursor_ii[loc] = slot
            end
        end
    end
    # shift counting-sort offsets into proper 1-based CSR row pointers
    ii_ptr = ii_ptr .+ 1
    ib_ptr = ib_ptr .+ 1

    ii_val = Vector{Float64}(undef, nnz_ii)
    gather_values(a_val, ii_map, ii_val, nnz_ii)
    ib_val = Vector{Float64}(undef, nnz_ib)
    gather_values(a_val, ib_map, ib_val, nnz_ib)

    return interior_list, boundary_list, ii_ptr, ii_col, ii_val, ib_ptr, ib_col, ib_val, n_int, n_bnd
end

# ----------------------------------------------------------------------
# Smoothed-aggregation multigrid hierarchy
#
# Represented purely as parallel Arrays indexed by level (finest = 1,
# coarsest = n_levels) -- no struct, no array-of-struct. build_hierarchy
# returns one big plain Tuple bundling the scalar level count and every
# per-level Array, in this fixed order (every other function in this file
# that consumes the hierarchy uses exactly this order):
#
#   (n_levels, n_arr,
#    a_ptr_arr, a_col_arr, a_val_arr, diag_val_arr,
#    p_ptr_arr, p_col_arr, p_val_arr,
#    r_ptr_arr, r_col_arr, r_val_arr,
#    ax_arr, res_arr, ec_arr, bc_arr,
#    chol_arr, is_coarsest_arr)
#
# n_arr[l]                                   :: Int64            level l's unknown count
# a_ptr_arr[l], a_col_arr[l], a_val_arr[l]   :: Vector{Int64/Float64}   level l's CSR stiffness matrix
# diag_val_arr[l]                            :: Vector{Float64}  level l's diagonal entries
# p_ptr_arr[l], p_col_arr[l], p_val_arr[l]   :: CSR prolongation FROM level l+1 TO level l (empty at the coarsest level)
# r_ptr_arr[l], r_col_arr[l], r_val_arr[l]   :: CSR restriction FROM level l TO level l+1 (= P^T; empty at the coarsest level)
# ax_arr[l], res_arr[l]                      :: Vector{Float64}  scratch buffers (matvec / residual), length n_arr[l]
# ec_arr[l], bc_arr[l]                       :: Vector{Float64}  level l's own correction/right-hand-side buffers
# chol_arr[l]                                :: Matrix{Float64}  dense Cholesky factor (only non-empty at the coarsest level)
# is_coarsest_arr[l]                         :: Int64            1 if level l is the coarsest level, 0 otherwise
# ----------------------------------------------------------------------

function find_diag_idx(a_ptr, a_col, n)
    diag_idx = Vector{Int64}(undef, n)
    for i = 1:n
        for k = a_ptr[i]:a_ptr[i + 1] - 1
            if a_col[k] == i
                diag_idx[i] = k
            end
        end
    end
    return diag_idx
end

# Greedy (Vanek-style) pairwise/cluster aggregation on the graph of A: scan
# vertices in order, and each not-yet-aggregated vertex seeds a new
# aggregate that absorbs its not-yet-aggregated graph neighbors.
function greedy_aggregate(a::SparseMatrixCSC)
    n = size(a, 1)
    agg_id = fill(0, n)
    n_agg = 0
    for i = 1:n
        if agg_id[i] != 0
            continue
        end
        n_agg += 1
        agg_id[i] = n_agg
        for k = a.colptr[i]:a.colptr[i + 1] - 1
            j = a.rowval[k]
            if j != i && agg_id[j] == 0
                agg_id[j] = n_agg
            end
        end
    end
    return agg_id, n_agg
end

function tentative_prolongation(agg_id, n_agg)
    n = length(agg_id)
    return sparse(collect(1:n), agg_id, ones(Float64, n), n, n_agg)
end

# One weighted-Jacobi smoothing step applied to the tentative prolongation,
# turning "aggregation AMG" into "smoothed aggregation AMG" -- this is what
# gives the method its practically useful convergence rate.
function smoothed_prolongation(a::SparseMatrixCSC, p0::SparseMatrixCSC, omega)
    d = diag(a)
    dinv = spdiagm(0 => 1.0 ./ d)
    return p0 - omega * (dinv * (a * p0))
end

# Builds the full multigrid hierarchy from the (already Dirichlet-reduced)
# interior stiffness matrix. Levels are ordered finest (1) to coarsest
# (n_levels); the coarsest level gets a dense Cholesky factorization for an
# exact direct solve. Returns the big Tuple described above.
function build_hierarchy(a_ii::SparseMatrixCSC, min_coarse_size::Int64,
                          omega::Float64, max_levels::Int64)
    n_arr = Int64[]
    a_ptr_arr = Vector{Int64}[]
    a_col_arr = Vector{Int64}[]
    a_val_arr = Vector{Float64}[]
    diag_val_arr = Vector{Float64}[]
    p_ptr_arr = Vector{Int64}[]
    p_col_arr = Vector{Int64}[]
    p_val_arr = Vector{Float64}[]
    r_ptr_arr = Vector{Int64}[]
    r_col_arr = Vector{Int64}[]
    r_val_arr = Vector{Float64}[]
    ax_arr = Vector{Float64}[]
    res_arr = Vector{Float64}[]
    ec_arr = Vector{Float64}[]
    bc_arr = Vector{Float64}[]
    chol_arr = Matrix{Float64}[]
    is_coarsest_arr = Int64[]

    a_l = a_ii
    for lev = 1:max_levels
        n = size(a_l, 1)
        a_ptr, a_col, a_val = csr_from_sparse(a_l)
        diag_idx = find_diag_idx(a_ptr, a_col, n)
        diag_val = Vector{Float64}(undef, n)
        gather_values(a_val, diag_idx, diag_val, n)

        push!(n_arr, n)
        push!(a_ptr_arr, a_ptr)
        push!(a_col_arr, a_col)
        push!(a_val_arr, a_val)
        push!(diag_val_arr, diag_val)
        push!(ax_arr, Vector{Float64}(undef, n))
        push!(res_arr, Vector{Float64}(undef, n))
        push!(ec_arr, Vector{Float64}(undef, n))
        push!(bc_arr, Vector{Float64}(undef, n))

        stop_here = n <= min_coarse_size
        agg_id = Int64[]
        n_agg = 0
        if !stop_here
            agg_id, n_agg = greedy_aggregate(a_l)
            stop_here = n_agg >= n   # aggregation made no progress
        end

        if stop_here
            dense = Array{Float64}(undef, n, n)
            dense_from_csr(a_ptr, a_col, a_val, dense, n)
            cholesky_factor(dense, n)
            push!(chol_arr, dense)
            push!(is_coarsest_arr, 1)
            push!(p_ptr_arr, Int64[]); push!(p_col_arr, Int64[]); push!(p_val_arr, Float64[])
            push!(r_ptr_arr, Int64[]); push!(r_col_arr, Int64[]); push!(r_val_arr, Float64[])
            break
        end

        push!(chol_arr, zeros(Float64, 0, 0))
        push!(is_coarsest_arr, 0)

        p0 = tentative_prolongation(agg_id, n_agg)
        p = smoothed_prolongation(a_l, p0, omega)
        pt = sparse(p')
        a_c = pt * a_l * p

        p_ptr, p_col, p_val = csr_from_sparse(p)
        r_ptr, r_col, r_val = csr_from_sparse(pt)
        push!(p_ptr_arr, p_ptr); push!(p_col_arr, p_col); push!(p_val_arr, p_val)
        push!(r_ptr_arr, r_ptr); push!(r_col_arr, r_col); push!(r_val_arr, r_val)

        a_l = a_c
    end

    n_levels = length(n_arr)
    return (n_levels, n_arr,
            a_ptr_arr, a_col_arr, a_val_arr, diag_val_arr,
            p_ptr_arr, p_col_arr, p_val_arr,
            r_ptr_arr, r_col_arr, r_val_arr,
            ax_arr, res_arr, ec_arr, bc_arr,
            chol_arr, is_coarsest_arr)
end

# ----------------------------------------------------------------------
# V-cycle and full multigrid (FMG) orchestration
#
# Both functions take the hierarchy as 18 explicit array/scalar
# parameters (exactly the order build_hierarchy returns them in), so a
# caller holding `hier = build_hierarchy(...)` can call either one as
# `v_cycle!(hier..., l, x, b, nu1, nu2, gamma)`, splatting the tuple
# without ever bundling it into a named type.
# ----------------------------------------------------------------------

# Recursive V-cycle (or W-cycle, for gamma=2), following the recursion in
# the accompanying derivation exactly:
#   pre-smooth -> residual -> restrict -> recurse (gamma times) -> prolong
#   & correct -> post-smooth
# x and b are the caller-supplied solution/right-hand-side arrays for
# level l; for recursive calls, the next-coarser level's own persistent
# ec_arr/bc_arr buffers play that role.
function v_cycle!(n_levels, n_arr,
                   a_ptr_arr, a_col_arr, a_val_arr, diag_val_arr,
                   p_ptr_arr, p_col_arr, p_val_arr,
                   r_ptr_arr, r_col_arr, r_val_arr,
                   ax_arr, res_arr, ec_arr, bc_arr,
                   chol_arr, is_coarsest_arr,
                   l, x, b, nu1, nu2, gamma)
    n = n_arr[l]

    if is_coarsest_arr[l] == 1
        cholesky_solve(chol_arr[l], b, x, n)
        return nothing
    end

    a_ptr = a_ptr_arr[l]
    a_col = a_col_arr[l]
    a_val = a_val_arr[l]
    diag_val = diag_val_arr[l]

    for sweep = 1:nu1
        sym_gauss_seidel_sweep(a_ptr, a_col, a_val, diag_val, b, x, n)
    end

    ax = ax_arr[l]
    res = res_arr[l]
    csr_matvec(a_ptr, a_col, a_val, x, ax, n)
    vec_sub(b, ax, res, n)

    n_c = n_arr[l + 1]
    ec_c = ec_arr[l + 1]
    bc_c = bc_arr[l + 1]
    csr_matvec(r_ptr_arr[l], r_col_arr[l], r_val_arr[l], res, bc_c, n_c)
    for k = 1:n_c
        ec_c[k] = 0.0
    end

    for g = 1:gamma
        v_cycle!(n_levels, n_arr,
                 a_ptr_arr, a_col_arr, a_val_arr, diag_val_arr,
                 p_ptr_arr, p_col_arr, p_val_arr,
                 r_ptr_arr, r_col_arr, r_val_arr,
                 ax_arr, res_arr, ec_arr, bc_arr,
                 chol_arr, is_coarsest_arr,
                 l + 1, ec_c, bc_c, nu1, nu2, gamma)
    end

    csr_matvec(p_ptr_arr[l], p_col_arr[l], p_val_arr[l], ec_c, ax, n)
    vec_add(x, ax, x, n)

    for sweep = 1:nu2
        sym_gauss_seidel_sweep(a_ptr, a_col, a_val, diag_val, b, x, n)
    end
    return nothing
end

# Full multigrid / nested iteration (section 9 of the derivation): restrict
# the right-hand side all the way down, solve exactly on the coarsest
# level, then move up one level at a time, prolonging the previous level's
# result as the initial guess and applying a few V-cycles at each level.
function full_multigrid!(n_levels, n_arr,
                          a_ptr_arr, a_col_arr, a_val_arr, diag_val_arr,
                          p_ptr_arr, p_col_arr, p_val_arr,
                          r_ptr_arr, r_col_arr, r_val_arr,
                          ax_arr, res_arr, ec_arr, bc_arr,
                          chol_arr, is_coarsest_arr,
                          x, b, nu1, nu2, gamma, n_vcycles_per_level)
    vec_copy(b, bc_arr[1], n_arr[1])
    for l = 1:n_levels - 1
        csr_matvec(r_ptr_arr[l], r_col_arr[l], r_val_arr[l], bc_arr[l], bc_arr[l + 1], n_arr[l + 1])
    end

    cholesky_solve(chol_arr[n_levels], bc_arr[n_levels], ec_arr[n_levels], n_arr[n_levels])

    for l = n_levels - 1:-1:1
        csr_matvec(p_ptr_arr[l], p_col_arr[l], p_val_arr[l], ec_arr[l + 1], ec_arr[l], n_arr[l])
        for c = 1:n_vcycles_per_level
            v_cycle!(n_levels, n_arr,
                     a_ptr_arr, a_col_arr, a_val_arr, diag_val_arr,
                     p_ptr_arr, p_col_arr, p_val_arr,
                     r_ptr_arr, r_col_arr, r_val_arr,
                     ax_arr, res_arr, ec_arr, bc_arr,
                     chol_arr, is_coarsest_arr,
                     l, ec_arr[l], bc_arr[l], nu1, nu2, gamma)
        end
    end

    vec_copy(ec_arr[1], x, n_arr[1])
    return nothing
end

# ----------------------------------------------------------------------
# Top-level convenience driver
# ----------------------------------------------------------------------

# Solves -Laplace(u) = f on the mesh in `mesh_file`, with Dirichlet data
# u = g on the boundary, via smoothed-aggregation multigrid.
#
# Returns (u_full, xy, ctv, res_hist):
#   u_full   -- solution at every mesh vertex
#   xy       -- vertex coordinates (n_pts x 2), for convenience
#   ctv      -- cell-to-vertex connectivity (n_cells x 3), for convenience
#   res_hist -- relative residual norm after each V-cycle
function solve_poisson(mesh_file;
                       f_func = (x, y) -> 0.0,
                       g_func = (x, y) -> 0.0,
                       nu1 = 2, nu2 = 2, gamma = 1,
                       min_coarse_size = 30, omega = 2.0 / 3.0, max_levels = 30,
                       tol = 1e-10, maxit = 50, use_fmg = true, verbose = true)
    xy, ctv, vol, marker, n_pts, n_cells = read_mesh(mesh_file)
    a_ptr, a_col, a_val = assemble_full_stiffness(xy, ctv, n_pts, n_cells)
    interior_list, boundary_list, ii_ptr, ii_col, ii_val, ib_ptr, ib_col, ib_val, n_int, n_bnd =
        extract_interior_system(a_ptr, a_col, a_val, marker, n_pts)

    f_vals = Vector{Float64}(undef, n_pts)
    for i = 1:n_pts
        f_vals[i] = f_func(xy[i, 1], xy[i, 2])
    end
    b_full = Vector{Float64}(undef, n_pts)
    rhs_from_source(f_vals, vol, b_full, n_pts)
    b_int = Vector{Float64}(undef, n_int)
    gather_values(b_full, interior_list, b_int, n_int)

    u_bnd = Vector{Float64}(undef, n_bnd)
    for k = 1:n_bnd
        gi = boundary_list[k]
        u_bnd[k] = g_func(xy[gi, 1], xy[gi, 2])
    end
    ib_contrib = Vector{Float64}(undef, n_int)
    csr_matvec(ib_ptr, ib_col, ib_val, u_bnd, ib_contrib, n_int)
    rhs_int = Vector{Float64}(undef, n_int)
    vec_sub(b_int, ib_contrib, rhs_int, n_int)

    a_ii = sparse_from_csr(ii_ptr, ii_col, ii_val, n_int)

    hier = build_hierarchy(a_ii, min_coarse_size, omega, max_levels)
    n_levels, n_arr, a_ptr_arr, a_col_arr, a_val_arr, diag_val_arr,
        p_ptr_arr, p_col_arr, p_val_arr, r_ptr_arr, r_col_arr, r_val_arr,
        ax_arr, res_arr, ec_arr, bc_arr, chol_arr, is_coarsest_arr = hier

    if verbose
        @printf("multigrid hierarchy: %d levels, sizes = %s\n", n_levels, string(n_arr))
    end

    x_int = zeros(Float64, n_int)
    b0 = Vector{Float64}(undef, 1)
    vec_norm2(rhs_int, n_int, b0)

    if use_fmg
        full_multigrid!(hier..., x_int, rhs_int, nu1, nu2, gamma, 2)
    end

    ax = Vector{Float64}(undef, n_int)
    r = Vector{Float64}(undef, n_int)
    rn = Vector{Float64}(undef, 1)
    res_hist = Float64[]
    for it = 1:maxit
        v_cycle!(hier..., 1, x_int, rhs_int, nu1, nu2, gamma)
        csr_matvec(a_ptr_arr[1], a_col_arr[1], a_val_arr[1], x_int, ax, n_int)
        vec_sub(rhs_int, ax, r, n_int)
        vec_norm2(r, n_int, rn)
        relres = rn[1] / (b0[1] + 1e-300)
        push!(res_hist, relres)
        if verbose
            @printf("  v-cycle %2d: relative residual = %.3e\n", it, relres)
        end
        if relres < tol
            break
        end
    end

    u_full = Vector{Float64}(undef, n_pts)
    for k = 1:n_int
        u_full[interior_list[k]] = x_int[k]
    end
    for k = 1:n_bnd
        u_full[boundary_list[k]] = u_bnd[k]
    end

    return u_full, xy, ctv, res_hist
end
