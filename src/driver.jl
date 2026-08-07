using HDF5
using SparseArrays
using LinearAlgebra
using Printf

include("kernels.jl")


# From mg_driver.jl

function csr_from_sparse(S)
    st = sparse(S')
    return st.colptr, st.rowval, st.nzval
end

function sparse_from_csr(row_ptr, col_ind, val, n)
    mt = SparseMatrixCSC(n, n, row_ptr, col_ind, val)
    return sparse(mt')
end


function h5read_c(fid, name)
    raw = read(fid, name)
    if ndims(raw) <= 1
        return raw
    end
    return permutedims(raw, collect(ndims(raw):-1:1))
end

function h5write_c(fid, name, arr)
    if ndims(arr) <= 1
        write(fid, name, arr)
    else
        write(fid, name, permutedims(arr, collect(ndims(arr):-1:1)))
    end
    return nothing
end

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


function assemble_full_stiffness(xy, ctv, n_pts, n_cells)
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
    assemble_stiffness(ctv, xy, cell_dof_map, ke, a_val, n_cells)

    return a_ptr, a_col, a_val
end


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
    ii_ptr = ii_ptr .+ 1
    ib_ptr = ib_ptr .+ 1

    ii_val = Vector{Float64}(undef, nnz_ii)
    gather_values(a_val, ii_map, ii_val, nnz_ii)
    ib_val = Vector{Float64}(undef, nnz_ib)
    gather_values(a_val, ib_map, ib_val, nnz_ib)

    return interior_list, boundary_list, ii_ptr, ii_col, ii_val, ib_ptr, ib_col, ib_val, n_int, n_bnd
end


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

function smoothed_prolongation(a::SparseMatrixCSC, p0::SparseMatrixCSC, omega)
    d = diag(a)
    dinv = spdiagm(0 => 1.0 ./ d)
    return p0 - omega * (dinv * (a * p0))
end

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
            stop_here = n_agg >= n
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


function v_cycle(n_levels, n_arr,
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
        v_cycle(n_levels, n_arr,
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

function full_multigrid(n_levels, n_arr,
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
            v_cycle(n_levels, n_arr,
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
        full_multigrid(hier..., x_int, rhs_int, nu1, nu2, gamma, 2)
    end

    ax = Vector{Float64}(undef, n_int)
    r = Vector{Float64}(undef, n_int)
    rn = Vector{Float64}(undef, 1)
    res_hist = Float64[]
    for it = 1:maxit
        v_cycle(hier..., 1, x_int, rhs_int, nu1, nu2, gamma)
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


# From ns_driver.jl

function read_mesh_ns(filename)
    xy, ctv, vol, marker, n_pts, n_cells = read_mesh(filename)

    cvn_raw = Array{Float64}(undef, 0, 0, 0)
    edges_raw = Array{Int64}(undef, 0, 0)
    edge_mk_raw = Int32[]
    c2e_raw = Array{Int64}(undef, 0, 0)
    h5open(filename, "r") do fid
        cvn_raw = h5read_c(fid, "cell_vertex_normal")
        edges_raw = h5read_c(fid, "vertex_to_vertex")
        edge_mk_raw = h5read_c(fid, "boundary/edge_markers")
        c2e_raw = h5read_c(fid, "cell_to_edge")
    end

    n_edges = size(edges_raw, 1)

    cvn = Array{Float64}(undef, n_cells, 3, 2)
    for c = 1:n_cells
        for k = 1:3
            cvn[c, k, 1] = 0.5 * cvn_raw[c, k, 1]
            cvn[c, k, 2] = 0.5 * cvn_raw[c, k, 2]
        end
    end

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

function read_box_length(filename)
    box = Float64[]
    h5open(filename, "r") do fid
        box = read(attributes(fid)["box_length"])
    end
    return box
end


function obstacle_traction_arrays(cell_to_edge, cvn, edge_to_vertex, edge_marker, marker_id, n_cells, n_edges)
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
        edge_normal_sel[k, 1] = 2.0 * cvn[c, kk, 1]
        edge_normal_sel[k, 2] = 2.0 * cvn[c, kk, 2]
    end

    return edge_to_vertex_sel, edge_normal_sel, n_sel
end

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


function build_velocity_bc(xy, marker, u_inf, wall_mode)
    n_pts = size(xy, 1)
    ux_idx = Int64[]; ux_val = Float64[]
    uy_idx = Int64[]; uy_val = Float64[]
    for i = 1:n_pts
        mk = marker[i]
        if mk == 4
            push!(ux_idx, i); push!(ux_val, u_inf)
            push!(uy_idx, i); push!(uy_val, 0.0)
        elseif mk >= 10
            push!(ux_idx, i); push!(ux_val, 0.0)
            push!(uy_idx, i); push!(uy_val, 0.0)
        elseif mk == 1 || mk == 3
            if wall_mode == :no_slip
                push!(ux_idx, i); push!(ux_val, 0.0)
            end
            push!(uy_idx, i); push!(uy_val, 0.0)
        end
    end
    return ux_idx, ux_val, uy_idx, uy_val, length(ux_idx), length(uy_idx)
end

function apply_velocity_bc(ux, uy, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc)
    scatter_values(ux_val, ux_idx, ux, n_ux_bc)
    scatter_values(uy_val, uy_idx, uy, n_uy_bc)
    return nothing
end


function build_pressure_system(xy, ctv, marker, n_pts, n_cells;
                                min_coarse_size = 30, omega = 2.0 / 3.0, max_levels = 30)
    a_ptr, a_col, a_val = assemble_full_stiffness(xy, ctv, n_pts, n_cells)

    marker_p = zeros(Int64, n_pts)
    for i = 1:n_pts
        marker_p[i] = marker[i] == 2 ? 1 : 0
    end

    interior_list, boundary_list, ii_ptr, ii_col, ii_val, _, _, _, n_int, n_bnd =
        extract_interior_system(a_ptr, a_col, a_val, marker_p, n_pts)

    a_ii = sparse_from_csr(ii_ptr, ii_col, ii_val, n_int)
    hier = build_hierarchy(a_ii, min_coarse_size, omega, max_levels)

    return hier, interior_list, boundary_list, n_int, n_bnd, a_ptr, a_col, a_val
end


function suggest_time_step(ux, uy, n_pts, vol, cfl_target)
    speed = Vector{Float64}(undef, 1)
    max_speed(ux, uy, n_pts, speed)
    h_min = sqrt(minimum(vol))
    return cfl_target * h_min / (speed[1] + 1.0e-12)
end


function momentum_rhs(ctv, cvn, vol, n_cells, a_ptr, a_col, a_val, n_pts, nu,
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

    rk_combine(1.0, res_ux, nu, diff_ux, comb_ux, n_pts)
    rk_combine(1.0, res_uy, nu, diff_uy, comb_uy, n_pts)
    vec_divide(comb_ux, vol, rhs_ux, n_pts)
    vec_divide(comb_uy, vol, rhs_uy, n_pts)
    vec_scale(rhs_ux, -1.0, rhs_ux, n_pts)
    vec_scale(rhs_uy, -1.0, rhs_uy, n_pts)
    return nothing
end

function predictor_step(ctv, cvn, vol, n_cells, a_ptr, a_col, a_val, n_pts, nu, dt,
                          ux, uy, ux_star, uy_star, ux_stage, uy_stage,
                          rhs_ux, rhs_uy, res_ux, res_uy, diff_ux, diff_uy, comb_ux, comb_uy,
                          tmp_ux, tmp_uy,
                          ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc,
                          edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
    momentum_rhs(ctv, cvn, vol, n_cells, a_ptr, a_col, a_val, n_pts, nu,
                  ux, uy, rhs_ux, rhs_uy, res_ux, res_uy, diff_ux, diff_uy, comb_ux, comb_uy,
                  edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
    vec_axpy(dt, rhs_ux, ux, ux_stage, n_pts)
    vec_axpy(dt, rhs_uy, uy, uy_stage, n_pts)
    apply_velocity_bc(ux_stage, uy_stage, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc)

    momentum_rhs(ctv, cvn, vol, n_cells, a_ptr, a_col, a_val, n_pts, nu,
                  ux_stage, uy_stage, rhs_ux, rhs_uy, res_ux, res_uy, diff_ux, diff_uy, comb_ux, comb_uy,
                  edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
    vec_axpy(dt, rhs_ux, ux, tmp_ux, n_pts)
    vec_axpy(dt, rhs_uy, uy, tmp_uy, n_pts)
    rk_combine(0.5, ux_stage, 0.5, tmp_ux, ux_star, n_pts)
    rk_combine(0.5, uy_stage, 0.5, tmp_uy, uy_star, n_pts)
    apply_velocity_bc(ux_star, uy_star, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc)
    return nothing
end

function pressure_correction(ctv, cvn, vol, n_cells, n_pts, dt,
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
    vec_scale(div_raw, -1.0 / dt, b_full, n_pts)
    gather_values(b_full, interior_list, rhs_int, n_int)

    if use_fmg
        full_multigrid(hier..., p_int, rhs_int, nu1, nu2, gamma, 2)
    else
        for c = 1:n_vcycles
            v_cycle(hier..., 1, p_int, rhs_int, nu1, nu2, gamma)
        end
    end

    for i = 1:n_pts
        p_full[i] = 0.0
    end
    scatter_values(p_int, interior_list, p_full, n_int)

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

function time_step(ctv, cvn, vol, n_cells, n_pts, a_ptr, a_col, a_val, nu, dt,
                     ux, uy, p_full,
                     ux_star, uy_star, ux_stage, uy_stage,
                     rhs_ux, rhs_uy, res_ux, res_uy, diff_ux, diff_uy, comb_ux, comb_uy,
                     tmp_ux, tmp_uy,
                     ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc,
                     div_raw, b_full, rhs_int, p_int, gx_raw, gy_raw, gx, gy,
                     hier, interior_list, boundary_list, n_int, n_bnd,
                     nu1, nu2, gamma, n_vcycles, use_fmg,
                     edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
    predictor_step(ctv, cvn, vol, n_cells, a_ptr, a_col, a_val, n_pts, nu, dt,
                    ux, uy, ux_star, uy_star, ux_stage, uy_stage,
                    rhs_ux, rhs_uy, res_ux, res_uy, diff_ux, diff_uy, comb_ux, comb_uy,
                    tmp_ux, tmp_uy, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc,
                    edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)

    pressure_correction(ctv, cvn, vol, n_cells, n_pts, dt,
                         ux_star, uy_star, ux, uy, p_full,
                         div_raw, b_full, rhs_int, p_int, gx_raw, gy_raw, gx, gy,
                         hier, interior_list, boundary_list, n_int, n_bnd,
                         nu1, nu2, gamma, use_fmg, n_vcycles,
                         edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)

    apply_velocity_bc(ux, uy, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc)
    return nothing
end


function compute_vorticity(ctv, cvn, vol, n_cells, n_pts, ux, uy, vort_raw, vort,
                             edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
    for i = 1:n_pts
        vort_raw[i] = 0.0
    end
    scatter_vorticity_flux(ctv, cvn, ux, uy, vort_raw, n_cells)
    vec_divide(vort_raw, vol, vort, n_pts)
    return nothing
end

function compute_scalar_gradient(ctv, cvn, vol, n_cells, n_pts, field, gx_raw, gy_raw, gx, gy,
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


function init_output_file(output_file, xy, ctv, n_pts, n_cells)
    isfile(output_file) && rm(output_file)
    h5open(output_file, "w") do fid
        h5write_c(fid, "points", xy)
        h5write_c(fid, "cell_to_vertex", ctv .- 1)
        create_group(fid, "steps")
    end
    return nothing
end

function append_snapshot(output_file, step, t, ux, uy, p, vort)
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

    apply_velocity_bc(ux, uy, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc)

    box = read_box_length(mesh_file)
    ly = box[2]
    for i = 1:n_pts
        uy[i] = uy[i] + perturb_amplitude * u_inf * sin(pi * xy[i, 2] / ly)
    end
    apply_velocity_bc(ux, uy, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc)

    if verbose
        dt_suggest = suggest_time_step(ux, uy, n_pts, vol, 0.5)
        @printf("suggested explicit dt (CFL=0.5) ~ %.3e ; using dt = %.3e\n", dt_suggest, dt)
    end

    init_output_file(output_file, xy, ctv, n_pts, n_cells)

    t = 0.0
    t_hist = Vector{Float64}(undef, n_steps); cd_hist = Vector{Float64}(undef, n_steps); cl_hist = Vector{Float64}(undef, n_steps)

    for step = 1:n_steps
        use_fmg = step == 1
        time_step(ctv, cvn, vol, n_cells, n_pts, a_ptr, a_col, a_val, nu, dt,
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

        compute_scalar_gradient(ctv, cvn, vol, n_cells, n_pts, ux, gx_raw, gy_raw, dudx, dudy,
                                 edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
        compute_scalar_gradient(ctv, cvn, vol, n_cells, n_pts, uy, gx_raw, gy_raw, dvdx, dvdy,
                                 edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
        surface_traction(edge_to_vertex_sel, edge_normal_sel, p_full, dudx, dudy, dvdx, dvdy, nu,
                         fx_out, fy_out, n_sel)
        drag = -2.0 * fx_out[1] / (u_inf * u_inf * d)
        lift = -2.0 * fy_out[1] / (u_inf * u_inf * d)
        t_hist[step] = t; cd_hist[step] = drag; cl_hist[step] = lift

        if step % output_every == 0 || step == n_steps
            compute_vorticity(ctv, cvn, vol, n_cells, n_pts, ux, uy, vort_raw, vort,
                               edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
            append_snapshot(output_file, step, t, ux, uy, p_full, vort)
            if verbose
                @printf("step %6d  t = %8.4f  Cd = %8.4f  Cl = %8.4f\n", step, t, drag, lift)
            end
        end
    end

    return ux, uy, p_full, xy, ctv, t_hist, cd_hist, cl_hist
end
