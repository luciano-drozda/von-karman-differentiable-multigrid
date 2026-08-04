
using HDF5
using SparseArrays
using LinearAlgebra
using Printf

include("mg_driver.jl")
include("ns_kernels.jl")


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

function apply_velocity_bc!(ux, uy, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc)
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

    rk_combine(1.0, res_ux, nu, diff_ux, comb_ux, n_pts)
    rk_combine(1.0, res_uy, nu, diff_uy, comb_uy, n_pts)
    vec_divide(comb_ux, vol, rhs_ux, n_pts)
    vec_divide(comb_uy, vol, rhs_uy, n_pts)
    vec_scale(rhs_ux, -1.0, rhs_ux, n_pts)
    vec_scale(rhs_uy, -1.0, rhs_uy, n_pts)
    return nothing
end

function predictor_step!(ctv, cvn, vol, n_cells, a_ptr, a_col, a_val, n_pts, nu, dt,
                          ux, uy, ux_star, uy_star, ux_stage, uy_stage,
                          rhs_ux, rhs_uy, res_ux, res_uy, diff_ux, diff_uy, comb_ux, comb_uy,
                          tmp_ux, tmp_uy,
                          ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc,
                          edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
    momentum_rhs!(ctv, cvn, vol, n_cells, a_ptr, a_col, a_val, n_pts, nu,
                  ux, uy, rhs_ux, rhs_uy, res_ux, res_uy, diff_ux, diff_uy, comb_ux, comb_uy,
                  edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
    vec_axpy(dt, rhs_ux, ux, ux_stage, n_pts)
    vec_axpy(dt, rhs_uy, uy, uy_stage, n_pts)
    apply_velocity_bc!(ux_stage, uy_stage, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc)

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


function compute_vorticity!(ctv, cvn, vol, n_cells, n_pts, ux, uy, vort_raw, vort,
                             edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
    for i = 1:n_pts
        vort_raw[i] = 0.0
    end
    scatter_vorticity_flux(ctv, cvn, ux, uy, vort_raw, n_cells)
    vec_divide(vort_raw, vol, vort, n_pts)
    return nothing
end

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


function init_output_file!(output_file, xy, ctv, n_pts, n_cells)
    isfile(output_file) && rm(output_file)
    h5open(output_file, "w") do fid
        h5write_c(fid, "points", xy)
        h5write_c(fid, "cell_to_vertex", ctv .- 1)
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

    apply_velocity_bc!(ux, uy, ux_idx, ux_val, n_ux_bc, uy_idx, uy_val, n_uy_bc)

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

        compute_scalar_gradient!(ctv, cvn, vol, n_cells, n_pts, ux, gx_raw, gy_raw, dudx, dudy,
                                 edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
        compute_scalar_gradient!(ctv, cvn, vol, n_cells, n_pts, uy, gx_raw, gy_raw, dvdx, dvdy,
                                 edge_to_vertex_bnd, edge_normal_bnd, n_bnd_edges)
        surface_traction(edge_to_vertex_sel, edge_normal_sel, p_full, dudx, dudy, dvdx, dvdy, nu,
                         fx_out, fy_out, n_sel)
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
