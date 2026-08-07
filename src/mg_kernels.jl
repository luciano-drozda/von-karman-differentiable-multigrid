
function tri_stiffness(x1, y1, x2, y2, x3, y3, ke)
    b1 = y2 - y3
    b2 = y3 - y1
    b3 = y1 - y2
    c1 = x3 - x2
    c2 = x1 - x3
    c3 = x2 - x1
    area2 = x1 * (y2 - y3) + x2 * (y3 - y1) + x3 * (y1 - y2)
    four_area = 2.0 * area2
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

function assemble_stiffness(cell_to_vertex, points, cell_dof_map, ke, a_val, n_cells)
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

function gather_values(src, idx_map, dst, n)
    for k = 1:n
        j = idx_map[k]
        dst[k] = src[j]
    end
    return nothing
end

function csr_matvec(a_ptr, a_col, a_val, x, y, n)
    for i = 1:n
        p_start = a_ptr[i]
        p_end = a_ptr[i + 1] - 1
        s = 0.0
        for i_seq_k = p_start:p_end
            j = a_col[i_seq_k]
            s = s + a_val[i_seq_k] * x[j]
        end
        y[i] = s
    end
    return nothing
end

function vec_add(x, y, z, n)
    for i = 1:n
        z[i] = x[i] + y[i]
    end
    return nothing
end

function vec_sub(x, y, z, n)
    for i = 1:n
        z[i] = x[i] - y[i]
    end
    return nothing
end

function vec_scale(x, alpha, y, n)
    for i = 1:n
        y[i] = alpha * x[i]
    end
    return nothing
end

function vec_axpy(alpha, x, y, z, n)
    for i = 1:n
        z[i] = alpha * x[i] + y[i]
    end
    return nothing
end

function vec_copy(x, y, n)
    for i = 1:n
        y[i] = x[i]
    end
    return nothing
end

function vec_norm2(x, n, out)
    s = 0.0
    for i_seq_k = 1:n
        s = s + x[i_seq_k] * x[i_seq_k]
    end
    out[1] = sqrt(s)
    return nothing
end

function rhs_from_source(f_vals, vol, b, n)
    for i = 1:n
        b[i] = f_vals[i] * vol[i]
    end
    return nothing
end

function sym_gauss_seidel_sweep(a_ptr, a_col, a_val, diag_val, b, x, n)
    for i_seq_i = 1:n
        p_start = a_ptr[i_seq_i]
        p_end = a_ptr[i_seq_i + 1] - 1
        s = b[i_seq_i]
        for i_seq_k = p_start:p_end
            j = a_col[i_seq_k]
            s = s - a_val[i_seq_k] * x[j]
        end
        s = s + diag_val[i_seq_i] * x[i_seq_i]
        x[i_seq_i] = s / diag_val[i_seq_i]
    end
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

function weighted_jacobi_sweep(a_ptr, a_col, a_val, diag_val, b, x_old, x_new, omega, n)
    for i = 1:n
        p_start = a_ptr[i]
        p_end = a_ptr[i + 1] - 1
        s = 0.0
        for i_seq_k = p_start:p_end
            j = a_col[i_seq_k]
            s = s + a_val[i_seq_k] * x_old[j]
        end
        r = b[i] - s
        x_new[i] = x_old[i] + omega * r / diag_val[i]
    end
    return nothing
end

function dense_from_csr(a_ptr, a_col, a_val, a_dense, n)
    for i = 1:n
        for j = 1:n
            a_dense[i, j] = 0.0
        end
    end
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

function cholesky_factor(a, n)
    for i_seq_i = 1:n
        for i_seq_j = 1:i_seq_i - 1
            s = 0.0
            for i_seq_k = 1:i_seq_j - 1
                s = s + a[i_seq_i, i_seq_k] * a[i_seq_j, i_seq_k]
            end
            a[i_seq_i, i_seq_j] = (a[i_seq_i, i_seq_j] - s) / a[i_seq_j, i_seq_j]
        end
        s = 0.0
        for i_seq_k = 1:i_seq_i - 1
            s = s + a[i_seq_i, i_seq_k] * a[i_seq_i, i_seq_k]
        end
        a[i_seq_i, i_seq_i] = sqrt(a[i_seq_i, i_seq_i] - s)
    end
    return nothing
end

function cholesky_solve(a, b, x, n)
    for i_seq_i = 1:n
        s = 0.0
        for i_seq_k = 1:i_seq_i - 1
            s = s + a[i_seq_i, i_seq_k] * x[i_seq_k]
        end
        x[i_seq_i] = (b[i_seq_i] - s) / a[i_seq_i, i_seq_i]
    end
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
