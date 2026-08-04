
using HDF5
using Printf

isfile("make_test_mesh.jl") && include("make_test_mesh.jl")
include("ns_driver.jl")


function build_edges(ctv, n_cells)
    local_pairs = [(1, 2), (1, 3), (2, 3)]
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

function build_cell_to_edge(ctv, edges, n_cells, n_edges, n_pts)
    lookup = Dict{Int64, Int64}()
    for e = 1:n_edges
        key = edges[e, 1] * n_pts + edges[e, 2]
        lookup[key] = e - 1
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

function build_cell_vertex_normal(points, ctv, n_cells)
    cvn = zeros(Float64, n_cells, 3, 3)
    for c = 1:n_cells
        v0 = ctv[c, 1] + 1; v1 = ctv[c, 2] + 1; v2 = ctv[c, 3] + 1
        x0 = points[v0, 1]; y0 = points[v0, 2]
        x1 = points[v1, 1]; y1 = points[v1, 2]
        x2 = points[v2, 1]; y2 = points[v2, 2]

        dx = x2 - x1; dy = y2 - y1
        cvn[c, 1, 1] = dy; cvn[c, 1, 2] = -dx

        dx = x0 - x2; dy = y0 - y2
        cvn[c, 2, 1] = dy; cvn[c, 2, 2] = -dx

        dx = x1 - x0; dy = y1 - y0
        cvn[c, 3, 1] = dy; cvn[c, 3, 2] = -dx
    end
    return cvn
end

function build_edge_markers(points, edges, n_edges, lx, ly)
    tol = 1.0e-9
    marker = zeros(Int32, n_edges)
    for e = 1:n_edges
        va = edges[e, 1] + 1; vb = edges[e, 2] + 1
        xa = points[va, 1]; ya = points[va, 2]
        xb = points[vb, 1]; yb = points[vb, 2]
        if abs(xa) < tol && abs(xb) < tol
            marker[e] = 4
        elseif abs(ya - ly) < tol && abs(yb - ly) < tol
            marker[e] = 3
        elseif abs(xa - lx) < tol && abs(xb - lx) < tol
            marker[e] = 2
        elseif abs(ya) < tol && abs(yb) < tol
            marker[e] = 1
        end
    end
    return marker
end

function write_ns_test_mesh(filename, nx, ny, lx, ly)
    points, ctv, vol, marker, n_pts, n_cells = make_grid_mesh(nx, ny, lx, ly)
    edges, n_edges = build_edges(ctv, n_cells)
    cell_to_edge = build_cell_to_edge(ctv, edges, n_cells, n_edges, n_pts)
    cvn = build_cell_vertex_normal(points, ctv, n_cells)
    edge_marker = build_edge_markers(points, edges, n_edges, lx, ly)

    isfile(filename) && rm(filename)
    h5open(filename, "w") do fid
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


poiseuille_profile(y, ly, u_max) = 4.0 * u_max * y * (ly - y) / (ly * ly)

function build_poiseuille_bc(xy, marker, u_max, ly)
    n_pts = size(xy, 1)
    ux_idx = Int64[]; ux_val = Float64[]
    uy_idx = Int64[]; uy_val = Float64[]
    for i = 1:n_pts
        mk = marker[i]
        y = xy[i, 2]
        if mk == 4
            push!(ux_idx, i); push!(ux_val, poiseuille_profile(y, ly, u_max))
            push!(uy_idx, i); push!(uy_val, 0.0)
        elseif mk == 1 || mk == 3
            push!(ux_idx, i); push!(ux_val, 0.0)
            push!(uy_idx, i); push!(uy_val, 0.0)
        end
    end
    return ux_idx, ux_val, uy_idx, uy_val, length(ux_idx), length(uy_idx)
end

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

function build_tg_bc_indices(marker, n_pts)
    idx = Int64[]
    for i = 1:n_pts
        if marker[i] >= 1 && marker[i] <= 4
            push!(idx, i)
        end
    end
    return idx, length(idx)
end

function update_tg_bc_values!(xy, idx, n_bc, t, u0, k, nu, ux_val, uy_val)
    for local_k = 1:n_bc
        i = idx[local_k]
        uxe, uye = tg_exact_velocity(xy[i, 1], xy[i, 2], t, u0, k, nu)
        ux_val[local_k] = uxe
        uy_val[local_k] = uye
    end
    return nothing
end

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


if abspath(PROGRAM_FILE) == @__FILE__
    println("Poiseuille case:")
    run_poiseuille_test("poiseuille_test.h5", 1.0, 0.05, 2.0e-3, 4000)

    println()
    println("Taylor-Green case:")
    run_taylor_green_test("taylor_green_test.h5", 1.0, 0.05, 1.0e-3, 500)
end
