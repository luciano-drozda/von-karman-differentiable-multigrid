# From mg_kernels.jl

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


# From ns_kernels.jl

function scatter_convective_flux(cell_to_vertex, cell_vertex_normal, ux, uy, res_ux, res_uy, n_cells)
    for c = 1:n_cells
        v1 = cell_to_vertex[c, 1]
        v2 = cell_to_vertex[c, 2]
        v3 = cell_to_vertex[c, 3]
        ux_avg = (ux[v1] + ux[v2] + ux[v3]) / 3.0
        uy_avg = (uy[v1] + uy[v2] + uy[v3]) / 3.0
        fxx = ux_avg * ux_avg
        fxy = ux_avg * uy_avg
        fyy = uy_avg * uy_avg
        nx1 = cell_vertex_normal[c, 1, 1]
        ny1 = cell_vertex_normal[c, 1, 2]
        res_ux[v1] = res_ux[v1] + fxx * nx1 + fxy * ny1
        res_uy[v1] = res_uy[v1] + fxy * nx1 + fyy * ny1
        nx2 = cell_vertex_normal[c, 2, 1]
        ny2 = cell_vertex_normal[c, 2, 2]
        res_ux[v2] = res_ux[v2] + fxx * nx2 + fxy * ny2
        res_uy[v2] = res_uy[v2] + fxy * nx2 + fyy * ny2
        nx3 = cell_vertex_normal[c, 3, 1]
        ny3 = cell_vertex_normal[c, 3, 2]
        res_ux[v3] = res_ux[v3] + fxx * nx3 + fxy * ny3
        res_uy[v3] = res_uy[v3] + fxy * nx3 + fyy * ny3
    end
    return nothing
end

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

function vec_divide(x, y, z, n)
    for i = 1:n
        z[i] = x[i] / y[i]
    end
    return nothing
end

function rk_combine(alpha, x, beta, y, z, n)
    for i = 1:n
        z[i] = alpha * x[i] + beta * y[i]
    end
    return nothing
end

function scatter_values(src, idx_map, dst, n)
    for k = 1:n
        j = idx_map[k]
        dst[j] = src[k]
    end
    return nothing
end

function max_speed(ux, uy, n, out)
    s = 0.0
    for i_seq_k = 1:n
        speed = sqrt(ux[i_seq_k] * ux[i_seq_k] + uy[i_seq_k] * uy[i_seq_k])
        s = max(s, speed)
    end
    out[1] = s
    return nothing
end

function surface_traction(edge_to_vertex, edge_normal, p, dudx, dudy, dvdx, dvdy, nu, fx_out, fy_out, n_edges)
    sx = 0.0
    sy = 0.0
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
        tx = -p_avg * nx + nu * (2.0 * gxx_avg * nx + (gxy_avg + gyx_avg) * ny)
        ty = -p_avg * ny + nu * ((gxy_avg + gyx_avg) * nx + 2.0 * gyy_avg * ny)
        sx = sx + tx
        sy = sy + ty
    end
    fx_out[1] = sx
    fy_out[1] = sy
    return nothing
end
