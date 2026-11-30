function initstacks_root_geometry_b()
    x1_geom_cells_c1_stack = Vector{Float64}()
    x2_geom_cells_c1_stack = Vector{Float64}()
    x3_geom_cells_c1_stack = Vector{Float64}()
    y1_geom_cells_c1_stack = Vector{Float64}()
    y2_geom_cells_c1_stack = Vector{Float64}()
    y3_geom_cells_c1_stack = Vector{Float64}()
    det_geom_cells_c1_stack = Vector{Float64}()
    w_stiff_diag_c3_stack = Vector{Float64}()
    x1_geom_cells_c5_stack = Vector{Float64}()
    x2_geom_cells_c5_stack = Vector{Float64}()
    x3_geom_cells_c5_stack = Vector{Float64}()
    y1_geom_cells_c5_stack = Vector{Float64}()
    y2_geom_cells_c5_stack = Vector{Float64}()
    y3_geom_cells_c5_stack = Vector{Float64}()
    det_geom_cells_c5_stack = Vector{Float64}()
    w_stiff_diag_c7_stack = Vector{Float64}()
    x1_geom_cells_c9_stack = Vector{Float64}()
    x2_geom_cells_c9_stack = Vector{Float64}()
    x3_geom_cells_c9_stack = Vector{Float64}()
    y1_geom_cells_c9_stack = Vector{Float64}()
    y2_geom_cells_c9_stack = Vector{Float64}()
    y3_geom_cells_c9_stack = Vector{Float64}()
    det_geom_cells_c9_stack = Vector{Float64}()
    w_stiff_diag_c11_stack = Vector{Float64}()
    x1_geom_cells_c13_stack = Vector{Float64}()
    x2_geom_cells_c13_stack = Vector{Float64}()
    x3_geom_cells_c13_stack = Vector{Float64}()
    y1_geom_cells_c13_stack = Vector{Float64}()
    y2_geom_cells_c13_stack = Vector{Float64}()
    y3_geom_cells_c13_stack = Vector{Float64}()
    det_geom_cells_c13_stack = Vector{Float64}()
    w_stiff_diag_c15_stack = Vector{Float64}()
    return (x1_geom_cells_c1_stack, x2_geom_cells_c1_stack, x3_geom_cells_c1_stack, y1_geom_cells_c1_stack, y2_geom_cells_c1_stack, y3_geom_cells_c1_stack, det_geom_cells_c1_stack, w_stiff_diag_c3_stack, x1_geom_cells_c5_stack, x2_geom_cells_c5_stack, x3_geom_cells_c5_stack, y1_geom_cells_c5_stack, y2_geom_cells_c5_stack, y3_geom_cells_c5_stack, det_geom_cells_c5_stack, w_stiff_diag_c7_stack, x1_geom_cells_c9_stack, x2_geom_cells_c9_stack, x3_geom_cells_c9_stack, y1_geom_cells_c9_stack, y2_geom_cells_c9_stack, y3_geom_cells_c9_stack, det_geom_cells_c9_stack, w_stiff_diag_c11_stack, x1_geom_cells_c13_stack, x2_geom_cells_c13_stack, x3_geom_cells_c13_stack, y1_geom_cells_c13_stack, y2_geom_cells_c13_stack, y3_geom_cells_c13_stack, det_geom_cells_c13_stack, w_stiff_diag_c15_stack)
end

function root_geometry_b(x0, x0b, y0, y0b, c2v0, area0, area0b, gx0, gx0b, gy0, gy0b, m0, m0b, kd0, kd0b, x1, x1b, y1, y1b, c2v1, area1, area1b, gx1, gx1b, gy1, gy1b, m1, m1b, kd1, kd1b, par1, x2, x2b, y2, y2b, c2v2, area2, area2b, gx2, gx2b, gy2, gy2b, m2, m2b, kd2, kd2b, par2, x3, x3b, y3, y3b, c2v3, area3, area3b, gx3, gx3b, gy3, gy3b, m3, m3b, kd3, kd3b, par3, x1_geom_cells_c1_stack, x2_geom_cells_c1_stack, x3_geom_cells_c1_stack, y1_geom_cells_c1_stack, y2_geom_cells_c1_stack, y3_geom_cells_c1_stack, det_geom_cells_c1_stack, w_stiff_diag_c3_stack, x1_geom_cells_c5_stack, x2_geom_cells_c5_stack, x3_geom_cells_c5_stack, y1_geom_cells_c5_stack, y2_geom_cells_c5_stack, y3_geom_cells_c5_stack, det_geom_cells_c5_stack, w_stiff_diag_c7_stack, x1_geom_cells_c9_stack, x2_geom_cells_c9_stack, x3_geom_cells_c9_stack, y1_geom_cells_c9_stack, y2_geom_cells_c9_stack, y3_geom_cells_c9_stack, det_geom_cells_c9_stack, w_stiff_diag_c11_stack, x1_geom_cells_c13_stack, x2_geom_cells_c13_stack, x3_geom_cells_c13_stack, y1_geom_cells_c13_stack, y2_geom_cells_c13_stack, y3_geom_cells_c13_stack, det_geom_cells_c13_stack, w_stiff_diag_c15_stack)
    det_geom_cells_c1 = 0.0
    det_geom_cells_c13 = 0.0
    det_geom_cells_c5 = 0.0
    det_geom_cells_c9 = 0.0
    w_lumped_mass_c10 = 0.0
    w_lumped_mass_c14 = 0.0
    w_lumped_mass_c2 = 0.0
    w_lumped_mass_c6 = 0.0
    w_stiff_diag_c11 = 0.0
    w_stiff_diag_c15 = 0.0
    w_stiff_diag_c3 = 0.0
    w_stiff_diag_c7 = 0.0
    x1_geom_cells_c1 = 0.0
    x1_geom_cells_c13 = 0.0
    x1_geom_cells_c5 = 0.0
    x1_geom_cells_c9 = 0.0
    x2_geom_cells_c1 = 0.0
    x2_geom_cells_c13 = 0.0
    x2_geom_cells_c5 = 0.0
    x2_geom_cells_c9 = 0.0
    x3_geom_cells_c1 = 0.0
    x3_geom_cells_c13 = 0.0
    x3_geom_cells_c5 = 0.0
    x3_geom_cells_c9 = 0.0
    y1_geom_cells_c1 = 0.0
    y1_geom_cells_c13 = 0.0
    y1_geom_cells_c5 = 0.0
    y1_geom_cells_c9 = 0.0
    y2_geom_cells_c1 = 0.0
    y2_geom_cells_c13 = 0.0
    y2_geom_cells_c5 = 0.0
    y2_geom_cells_c9 = 0.0
    y3_geom_cells_c1 = 0.0
    y3_geom_cells_c13 = 0.0
    y3_geom_cells_c5 = 0.0
    y3_geom_cells_c9 = 0.0
    det_geom_cells_c1b = 0.0
    det_geom_cells_c13b = 0.0
    det_geom_cells_c5b = 0.0
    det_geom_cells_c9b = 0.0
    w_lumped_mass_c10b = 0.0
    w_lumped_mass_c14b = 0.0
    w_lumped_mass_c2b = 0.0
    w_lumped_mass_c6b = 0.0
    w_stiff_diag_c11b = 0.0
    w_stiff_diag_c15b = 0.0
    w_stiff_diag_c3b = 0.0
    w_stiff_diag_c7b = 0.0
    x1_geom_cells_c1b = 0.0
    x1_geom_cells_c13b = 0.0
    x1_geom_cells_c5b = 0.0
    x1_geom_cells_c9b = 0.0
    x2_geom_cells_c1b = 0.0
    x2_geom_cells_c13b = 0.0
    x2_geom_cells_c5b = 0.0
    x2_geom_cells_c9b = 0.0
    x3_geom_cells_c1b = 0.0
    x3_geom_cells_c13b = 0.0
    x3_geom_cells_c5b = 0.0
    x3_geom_cells_c9b = 0.0
    y1_geom_cells_c1b = 0.0
    y1_geom_cells_c13b = 0.0
    y1_geom_cells_c5b = 0.0
    y1_geom_cells_c9b = 0.0
    y2_geom_cells_c1b = 0.0
    y2_geom_cells_c13b = 0.0
    y2_geom_cells_c5b = 0.0
    y2_geom_cells_c9b = 0.0
    y3_geom_cells_c1b = 0.0
    y3_geom_cells_c13b = 0.0
    y3_geom_cells_c5b = 0.0
    y3_geom_cells_c9b = 0.0
    __inl_geom_cells_1_4 = 454
    for c_geom_cells_c1 = 1:__inl_geom_cells_1_4
        n1_geom_cells_c1 = c2v0[c_geom_cells_c1, 1]
        n2_geom_cells_c1 = c2v0[c_geom_cells_c1, 2]
        n3_geom_cells_c1 = c2v0[c_geom_cells_c1, 3]
        push!(x1_geom_cells_c1_stack, x1_geom_cells_c1)
        x1_geom_cells_c1 = x0[n1_geom_cells_c1]
        push!(x2_geom_cells_c1_stack, x2_geom_cells_c1)
        x2_geom_cells_c1 = x0[n2_geom_cells_c1]
        push!(x3_geom_cells_c1_stack, x3_geom_cells_c1)
        x3_geom_cells_c1 = x0[n3_geom_cells_c1]
        push!(y1_geom_cells_c1_stack, y1_geom_cells_c1)
        y1_geom_cells_c1 = y0[n1_geom_cells_c1]
        push!(y2_geom_cells_c1_stack, y2_geom_cells_c1)
        y2_geom_cells_c1 = y0[n2_geom_cells_c1]
        push!(y3_geom_cells_c1_stack, y3_geom_cells_c1)
        y3_geom_cells_c1 = y0[n3_geom_cells_c1]
        push!(det_geom_cells_c1_stack, det_geom_cells_c1)
        __cse_0 = x2_geom_cells_c1 - x1_geom_cells_c1
        __cse_1 = y3_geom_cells_c1 - y1_geom_cells_c1
        det_geom_cells_c1 = __cse_0 * __cse_1 - (x3_geom_cells_c1 - x1_geom_cells_c1) * (y2_geom_cells_c1 - y1_geom_cells_c1)
        area0[c_geom_cells_c1] = 0.5det_geom_cells_c1
        gx0[c_geom_cells_c1, 1] = (y2_geom_cells_c1 - y3_geom_cells_c1) / det_geom_cells_c1
        gx0[c_geom_cells_c1, 2] = __cse_1 / det_geom_cells_c1
        gx0[c_geom_cells_c1, 3] = (y1_geom_cells_c1 - y2_geom_cells_c1) / det_geom_cells_c1
        gy0[c_geom_cells_c1, 1] = (x3_geom_cells_c1 - x2_geom_cells_c1) / det_geom_cells_c1
        gy0[c_geom_cells_c1, 2] = (x1_geom_cells_c1 - x3_geom_cells_c1) / det_geom_cells_c1
        gy0[c_geom_cells_c1, 3] = __cse_0 / det_geom_cells_c1
    end
    __inl_lumped_mass_2_3 = 454
    __inl_lumped_mass_2_4 = 274
    for i_lumped_mass_c2 = 1:__inl_lumped_mass_2_4
        m0[i_lumped_mass_c2] = 0.0
    end
    for c_lumped_mass_c2 = 1:__inl_lumped_mass_2_3
        n1_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 1]
        n2_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 2]
        n3_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 3]
        w_lumped_mass_c2 = area0[c_lumped_mass_c2] / 3.0
        m0[n1_lumped_mass_c2] = m0[n1_lumped_mass_c2] + w_lumped_mass_c2
        m0[n2_lumped_mass_c2] = m0[n2_lumped_mass_c2] + w_lumped_mass_c2
        m0[n3_lumped_mass_c2] = m0[n3_lumped_mass_c2] + w_lumped_mass_c2
    end
    __inl_stiff_diag_3_5 = 454
    __inl_stiff_diag_3_6 = 274
    for i_stiff_diag_c3 = 1:__inl_stiff_diag_3_6
        kd0[i_stiff_diag_c3] = 0.0
    end
    for c_stiff_diag_c3 = 1:__inl_stiff_diag_3_5
        n1_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 1]
        n2_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 2]
        n3_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 3]
        push!(w_stiff_diag_c3_stack, w_stiff_diag_c3)
        w_stiff_diag_c3 = area0[c_stiff_diag_c3]
        __cse_2 = gx0[c_stiff_diag_c3, 1]
        __cse_3 = gy0[c_stiff_diag_c3, 1]
        kd0[n1_stiff_diag_c3] = kd0[n1_stiff_diag_c3] + w_stiff_diag_c3 * (__cse_2 * __cse_2 + __cse_3 * __cse_3)
        __cse_4 = gx0[c_stiff_diag_c3, 2]
        __cse_5 = gy0[c_stiff_diag_c3, 2]
        kd0[n2_stiff_diag_c3] = kd0[n2_stiff_diag_c3] + w_stiff_diag_c3 * (__cse_4 * __cse_4 + __cse_5 * __cse_5)
        __cse_6 = gx0[c_stiff_diag_c3, 3]
        __cse_7 = gy0[c_stiff_diag_c3, 3]
        kd0[n3_stiff_diag_c3] = kd0[n3_stiff_diag_c3] + w_stiff_diag_c3 * (__cse_6 * __cse_6 + __cse_7 * __cse_7)
    end
    __inl_midpoints_4_4 = 1002
    for i_midpoints_c4 = 1:__inl_midpoints_4_4
        p1_midpoints_c4 = par1[i_midpoints_c4, 1]
        p2_midpoints_c4 = par1[i_midpoints_c4, 2]
        x1[i_midpoints_c4] = 0.5 * (x0[p1_midpoints_c4] + x0[p2_midpoints_c4])
        y1[i_midpoints_c4] = 0.5 * (y0[p1_midpoints_c4] + y0[p2_midpoints_c4])
    end
    __inl_geom_cells_5_4 = 1816
    for c_geom_cells_c5 = 1:__inl_geom_cells_5_4
        n1_geom_cells_c5 = c2v1[c_geom_cells_c5, 1]
        n2_geom_cells_c5 = c2v1[c_geom_cells_c5, 2]
        n3_geom_cells_c5 = c2v1[c_geom_cells_c5, 3]
        push!(x1_geom_cells_c5_stack, x1_geom_cells_c5)
        x1_geom_cells_c5 = x1[n1_geom_cells_c5]
        push!(x2_geom_cells_c5_stack, x2_geom_cells_c5)
        x2_geom_cells_c5 = x1[n2_geom_cells_c5]
        push!(x3_geom_cells_c5_stack, x3_geom_cells_c5)
        x3_geom_cells_c5 = x1[n3_geom_cells_c5]
        push!(y1_geom_cells_c5_stack, y1_geom_cells_c5)
        y1_geom_cells_c5 = y1[n1_geom_cells_c5]
        push!(y2_geom_cells_c5_stack, y2_geom_cells_c5)
        y2_geom_cells_c5 = y1[n2_geom_cells_c5]
        push!(y3_geom_cells_c5_stack, y3_geom_cells_c5)
        y3_geom_cells_c5 = y1[n3_geom_cells_c5]
        push!(det_geom_cells_c5_stack, det_geom_cells_c5)
        __cse_8 = x2_geom_cells_c5 - x1_geom_cells_c5
        __cse_9 = y3_geom_cells_c5 - y1_geom_cells_c5
        det_geom_cells_c5 = __cse_8 * __cse_9 - (x3_geom_cells_c5 - x1_geom_cells_c5) * (y2_geom_cells_c5 - y1_geom_cells_c5)
        area1[c_geom_cells_c5] = 0.5det_geom_cells_c5
        gx1[c_geom_cells_c5, 1] = (y2_geom_cells_c5 - y3_geom_cells_c5) / det_geom_cells_c5
        gx1[c_geom_cells_c5, 2] = __cse_9 / det_geom_cells_c5
        gx1[c_geom_cells_c5, 3] = (y1_geom_cells_c5 - y2_geom_cells_c5) / det_geom_cells_c5
        gy1[c_geom_cells_c5, 1] = (x3_geom_cells_c5 - x2_geom_cells_c5) / det_geom_cells_c5
        gy1[c_geom_cells_c5, 2] = (x1_geom_cells_c5 - x3_geom_cells_c5) / det_geom_cells_c5
        gy1[c_geom_cells_c5, 3] = __cse_8 / det_geom_cells_c5
    end
    __inl_lumped_mass_6_3 = 1816
    __inl_lumped_mass_6_4 = 1002
    for i_lumped_mass_c6 = 1:__inl_lumped_mass_6_4
        m1[i_lumped_mass_c6] = 0.0
    end
    for c_lumped_mass_c6 = 1:__inl_lumped_mass_6_3
        n1_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 1]
        n2_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 2]
        n3_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 3]
        w_lumped_mass_c6 = area1[c_lumped_mass_c6] / 3.0
        m1[n1_lumped_mass_c6] = m1[n1_lumped_mass_c6] + w_lumped_mass_c6
        m1[n2_lumped_mass_c6] = m1[n2_lumped_mass_c6] + w_lumped_mass_c6
        m1[n3_lumped_mass_c6] = m1[n3_lumped_mass_c6] + w_lumped_mass_c6
    end
    __inl_stiff_diag_7_5 = 1816
    __inl_stiff_diag_7_6 = 1002
    for i_stiff_diag_c7 = 1:__inl_stiff_diag_7_6
        kd1[i_stiff_diag_c7] = 0.0
    end
    for c_stiff_diag_c7 = 1:__inl_stiff_diag_7_5
        n1_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 1]
        n2_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 2]
        n3_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 3]
        push!(w_stiff_diag_c7_stack, w_stiff_diag_c7)
        w_stiff_diag_c7 = area1[c_stiff_diag_c7]
        __cse_10 = gx1[c_stiff_diag_c7, 1]
        __cse_11 = gy1[c_stiff_diag_c7, 1]
        kd1[n1_stiff_diag_c7] = kd1[n1_stiff_diag_c7] + w_stiff_diag_c7 * (__cse_10 * __cse_10 + __cse_11 * __cse_11)
        __cse_12 = gx1[c_stiff_diag_c7, 2]
        __cse_13 = gy1[c_stiff_diag_c7, 2]
        kd1[n2_stiff_diag_c7] = kd1[n2_stiff_diag_c7] + w_stiff_diag_c7 * (__cse_12 * __cse_12 + __cse_13 * __cse_13)
        __cse_14 = gx1[c_stiff_diag_c7, 3]
        __cse_15 = gy1[c_stiff_diag_c7, 3]
        kd1[n3_stiff_diag_c7] = kd1[n3_stiff_diag_c7] + w_stiff_diag_c7 * (__cse_14 * __cse_14 + __cse_15 * __cse_15)
    end
    __inl_midpoints_8_4 = 3820
    for i_midpoints_c8 = 1:__inl_midpoints_8_4
        p1_midpoints_c8 = par2[i_midpoints_c8, 1]
        p2_midpoints_c8 = par2[i_midpoints_c8, 2]
        x2[i_midpoints_c8] = 0.5 * (x1[p1_midpoints_c8] + x1[p2_midpoints_c8])
        y2[i_midpoints_c8] = 0.5 * (y1[p1_midpoints_c8] + y1[p2_midpoints_c8])
    end
    __inl_geom_cells_9_4 = 7264
    for c_geom_cells_c9 = 1:__inl_geom_cells_9_4
        n1_geom_cells_c9 = c2v2[c_geom_cells_c9, 1]
        n2_geom_cells_c9 = c2v2[c_geom_cells_c9, 2]
        n3_geom_cells_c9 = c2v2[c_geom_cells_c9, 3]
        push!(x1_geom_cells_c9_stack, x1_geom_cells_c9)
        x1_geom_cells_c9 = x2[n1_geom_cells_c9]
        push!(x2_geom_cells_c9_stack, x2_geom_cells_c9)
        x2_geom_cells_c9 = x2[n2_geom_cells_c9]
        push!(x3_geom_cells_c9_stack, x3_geom_cells_c9)
        x3_geom_cells_c9 = x2[n3_geom_cells_c9]
        push!(y1_geom_cells_c9_stack, y1_geom_cells_c9)
        y1_geom_cells_c9 = y2[n1_geom_cells_c9]
        push!(y2_geom_cells_c9_stack, y2_geom_cells_c9)
        y2_geom_cells_c9 = y2[n2_geom_cells_c9]
        push!(y3_geom_cells_c9_stack, y3_geom_cells_c9)
        y3_geom_cells_c9 = y2[n3_geom_cells_c9]
        push!(det_geom_cells_c9_stack, det_geom_cells_c9)
        __cse_16 = x2_geom_cells_c9 - x1_geom_cells_c9
        __cse_17 = y3_geom_cells_c9 - y1_geom_cells_c9
        det_geom_cells_c9 = __cse_16 * __cse_17 - (x3_geom_cells_c9 - x1_geom_cells_c9) * (y2_geom_cells_c9 - y1_geom_cells_c9)
        area2[c_geom_cells_c9] = 0.5det_geom_cells_c9
        gx2[c_geom_cells_c9, 1] = (y2_geom_cells_c9 - y3_geom_cells_c9) / det_geom_cells_c9
        gx2[c_geom_cells_c9, 2] = __cse_17 / det_geom_cells_c9
        gx2[c_geom_cells_c9, 3] = (y1_geom_cells_c9 - y2_geom_cells_c9) / det_geom_cells_c9
        gy2[c_geom_cells_c9, 1] = (x3_geom_cells_c9 - x2_geom_cells_c9) / det_geom_cells_c9
        gy2[c_geom_cells_c9, 2] = (x1_geom_cells_c9 - x3_geom_cells_c9) / det_geom_cells_c9
        gy2[c_geom_cells_c9, 3] = __cse_16 / det_geom_cells_c9
    end
    __inl_lumped_mass_10_3 = 7264
    __inl_lumped_mass_10_4 = 3820
    for i_lumped_mass_c10 = 1:__inl_lumped_mass_10_4
        m2[i_lumped_mass_c10] = 0.0
    end
    for c_lumped_mass_c10 = 1:__inl_lumped_mass_10_3
        n1_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 1]
        n2_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 2]
        n3_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 3]
        w_lumped_mass_c10 = area2[c_lumped_mass_c10] / 3.0
        m2[n1_lumped_mass_c10] = m2[n1_lumped_mass_c10] + w_lumped_mass_c10
        m2[n2_lumped_mass_c10] = m2[n2_lumped_mass_c10] + w_lumped_mass_c10
        m2[n3_lumped_mass_c10] = m2[n3_lumped_mass_c10] + w_lumped_mass_c10
    end
    __inl_stiff_diag_11_5 = 7264
    __inl_stiff_diag_11_6 = 3820
    for i_stiff_diag_c11 = 1:__inl_stiff_diag_11_6
        kd2[i_stiff_diag_c11] = 0.0
    end
    for c_stiff_diag_c11 = 1:__inl_stiff_diag_11_5
        n1_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 1]
        n2_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 2]
        n3_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 3]
        push!(w_stiff_diag_c11_stack, w_stiff_diag_c11)
        w_stiff_diag_c11 = area2[c_stiff_diag_c11]
        __cse_18 = gx2[c_stiff_diag_c11, 1]
        __cse_19 = gy2[c_stiff_diag_c11, 1]
        kd2[n1_stiff_diag_c11] = kd2[n1_stiff_diag_c11] + w_stiff_diag_c11 * (__cse_18 * __cse_18 + __cse_19 * __cse_19)
        __cse_20 = gx2[c_stiff_diag_c11, 2]
        __cse_21 = gy2[c_stiff_diag_c11, 2]
        kd2[n2_stiff_diag_c11] = kd2[n2_stiff_diag_c11] + w_stiff_diag_c11 * (__cse_20 * __cse_20 + __cse_21 * __cse_21)
        __cse_22 = gx2[c_stiff_diag_c11, 3]
        __cse_23 = gy2[c_stiff_diag_c11, 3]
        kd2[n3_stiff_diag_c11] = kd2[n3_stiff_diag_c11] + w_stiff_diag_c11 * (__cse_22 * __cse_22 + __cse_23 * __cse_23)
    end
    __inl_midpoints_12_4 = 14904
    for i_midpoints_c12 = 1:__inl_midpoints_12_4
        p1_midpoints_c12 = par3[i_midpoints_c12, 1]
        p2_midpoints_c12 = par3[i_midpoints_c12, 2]
        x3[i_midpoints_c12] = 0.5 * (x2[p1_midpoints_c12] + x2[p2_midpoints_c12])
        y3[i_midpoints_c12] = 0.5 * (y2[p1_midpoints_c12] + y2[p2_midpoints_c12])
    end
    __inl_geom_cells_13_4 = 29056
    for c_geom_cells_c13 = 1:__inl_geom_cells_13_4
        n1_geom_cells_c13 = c2v3[c_geom_cells_c13, 1]
        n2_geom_cells_c13 = c2v3[c_geom_cells_c13, 2]
        n3_geom_cells_c13 = c2v3[c_geom_cells_c13, 3]
        push!(x1_geom_cells_c13_stack, x1_geom_cells_c13)
        x1_geom_cells_c13 = x3[n1_geom_cells_c13]
        push!(x2_geom_cells_c13_stack, x2_geom_cells_c13)
        x2_geom_cells_c13 = x3[n2_geom_cells_c13]
        push!(x3_geom_cells_c13_stack, x3_geom_cells_c13)
        x3_geom_cells_c13 = x3[n3_geom_cells_c13]
        push!(y1_geom_cells_c13_stack, y1_geom_cells_c13)
        y1_geom_cells_c13 = y3[n1_geom_cells_c13]
        push!(y2_geom_cells_c13_stack, y2_geom_cells_c13)
        y2_geom_cells_c13 = y3[n2_geom_cells_c13]
        push!(y3_geom_cells_c13_stack, y3_geom_cells_c13)
        y3_geom_cells_c13 = y3[n3_geom_cells_c13]
        push!(det_geom_cells_c13_stack, det_geom_cells_c13)
        __cse_24 = x2_geom_cells_c13 - x1_geom_cells_c13
        __cse_25 = y3_geom_cells_c13 - y1_geom_cells_c13
        det_geom_cells_c13 = __cse_24 * __cse_25 - (x3_geom_cells_c13 - x1_geom_cells_c13) * (y2_geom_cells_c13 - y1_geom_cells_c13)
        area3[c_geom_cells_c13] = 0.5det_geom_cells_c13
        gx3[c_geom_cells_c13, 1] = (y2_geom_cells_c13 - y3_geom_cells_c13) / det_geom_cells_c13
        gx3[c_geom_cells_c13, 2] = __cse_25 / det_geom_cells_c13
        gx3[c_geom_cells_c13, 3] = (y1_geom_cells_c13 - y2_geom_cells_c13) / det_geom_cells_c13
        gy3[c_geom_cells_c13, 1] = (x3_geom_cells_c13 - x2_geom_cells_c13) / det_geom_cells_c13
        gy3[c_geom_cells_c13, 2] = (x1_geom_cells_c13 - x3_geom_cells_c13) / det_geom_cells_c13
        gy3[c_geom_cells_c13, 3] = __cse_24 / det_geom_cells_c13
    end
    __inl_lumped_mass_14_3 = 29056
    __inl_lumped_mass_14_4 = 14904
    for i_lumped_mass_c14 = 1:__inl_lumped_mass_14_4
        m3[i_lumped_mass_c14] = 0.0
    end
    for c_lumped_mass_c14 = 1:__inl_lumped_mass_14_3
        n1_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 1]
        n2_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 2]
        n3_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 3]
        w_lumped_mass_c14 = area3[c_lumped_mass_c14] / 3.0
        m3[n1_lumped_mass_c14] = m3[n1_lumped_mass_c14] + w_lumped_mass_c14
        m3[n2_lumped_mass_c14] = m3[n2_lumped_mass_c14] + w_lumped_mass_c14
        m3[n3_lumped_mass_c14] = m3[n3_lumped_mass_c14] + w_lumped_mass_c14
    end
    __inl_stiff_diag_15_5 = 29056
    __inl_stiff_diag_15_6 = 14904
    for i_stiff_diag_c15 = 1:__inl_stiff_diag_15_6
        kd3[i_stiff_diag_c15] = 0.0
    end
    for c_stiff_diag_c15 = 1:__inl_stiff_diag_15_5
        n1_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 1]
        n2_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 2]
        n3_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 3]
        push!(w_stiff_diag_c15_stack, w_stiff_diag_c15)
        w_stiff_diag_c15 = area3[c_stiff_diag_c15]
        __cse_26 = gx3[c_stiff_diag_c15, 1]
        __cse_27 = gy3[c_stiff_diag_c15, 1]
        kd3[n1_stiff_diag_c15] = kd3[n1_stiff_diag_c15] + w_stiff_diag_c15 * (__cse_26 * __cse_26 + __cse_27 * __cse_27)
        __cse_28 = gx3[c_stiff_diag_c15, 2]
        __cse_29 = gy3[c_stiff_diag_c15, 2]
        kd3[n2_stiff_diag_c15] = kd3[n2_stiff_diag_c15] + w_stiff_diag_c15 * (__cse_28 * __cse_28 + __cse_29 * __cse_29)
        __cse_30 = gx3[c_stiff_diag_c15, 3]
        __cse_31 = gy3[c_stiff_diag_c15, 3]
        kd3[n3_stiff_diag_c15] = kd3[n3_stiff_diag_c15] + w_stiff_diag_c15 * (__cse_30 * __cse_30 + __cse_31 * __cse_31)
    end
    push!(det_geom_cells_c1_stack, det_geom_cells_c1)
    push!(det_geom_cells_c13_stack, det_geom_cells_c13)
    push!(det_geom_cells_c5_stack, det_geom_cells_c5)
    push!(det_geom_cells_c9_stack, det_geom_cells_c9)
    push!(w_stiff_diag_c11_stack, w_stiff_diag_c11)
    push!(w_stiff_diag_c15_stack, w_stiff_diag_c15)
    push!(w_stiff_diag_c3_stack, w_stiff_diag_c3)
    push!(w_stiff_diag_c7_stack, w_stiff_diag_c7)
    push!(x1_geom_cells_c1_stack, x1_geom_cells_c1)
    push!(x1_geom_cells_c13_stack, x1_geom_cells_c13)
    push!(x1_geom_cells_c5_stack, x1_geom_cells_c5)
    push!(x1_geom_cells_c9_stack, x1_geom_cells_c9)
    push!(x2_geom_cells_c1_stack, x2_geom_cells_c1)
    push!(x2_geom_cells_c13_stack, x2_geom_cells_c13)
    push!(x2_geom_cells_c5_stack, x2_geom_cells_c5)
    push!(x2_geom_cells_c9_stack, x2_geom_cells_c9)
    push!(x3_geom_cells_c1_stack, x3_geom_cells_c1)
    push!(x3_geom_cells_c13_stack, x3_geom_cells_c13)
    push!(x3_geom_cells_c5_stack, x3_geom_cells_c5)
    push!(x3_geom_cells_c9_stack, x3_geom_cells_c9)
    push!(y1_geom_cells_c1_stack, y1_geom_cells_c1)
    push!(y1_geom_cells_c13_stack, y1_geom_cells_c13)
    push!(y1_geom_cells_c5_stack, y1_geom_cells_c5)
    push!(y1_geom_cells_c9_stack, y1_geom_cells_c9)
    push!(y2_geom_cells_c1_stack, y2_geom_cells_c1)
    push!(y2_geom_cells_c13_stack, y2_geom_cells_c13)
    push!(y2_geom_cells_c5_stack, y2_geom_cells_c5)
    push!(y2_geom_cells_c9_stack, y2_geom_cells_c9)
    push!(y3_geom_cells_c1_stack, y3_geom_cells_c1)
    push!(y3_geom_cells_c13_stack, y3_geom_cells_c13)
    push!(y3_geom_cells_c5_stack, y3_geom_cells_c5)
    push!(y3_geom_cells_c9_stack, y3_geom_cells_c9)
    det_geom_cells_c1 = pop!(det_geom_cells_c1_stack)
    det_geom_cells_c13 = pop!(det_geom_cells_c13_stack)
    det_geom_cells_c5 = pop!(det_geom_cells_c5_stack)
    det_geom_cells_c9 = pop!(det_geom_cells_c9_stack)
    w_stiff_diag_c11 = pop!(w_stiff_diag_c11_stack)
    w_stiff_diag_c15 = pop!(w_stiff_diag_c15_stack)
    w_stiff_diag_c3 = pop!(w_stiff_diag_c3_stack)
    w_stiff_diag_c7 = pop!(w_stiff_diag_c7_stack)
    x1_geom_cells_c1 = pop!(x1_geom_cells_c1_stack)
    x1_geom_cells_c13 = pop!(x1_geom_cells_c13_stack)
    x1_geom_cells_c5 = pop!(x1_geom_cells_c5_stack)
    x1_geom_cells_c9 = pop!(x1_geom_cells_c9_stack)
    x2_geom_cells_c1 = pop!(x2_geom_cells_c1_stack)
    x2_geom_cells_c13 = pop!(x2_geom_cells_c13_stack)
    x2_geom_cells_c5 = pop!(x2_geom_cells_c5_stack)
    x2_geom_cells_c9 = pop!(x2_geom_cells_c9_stack)
    x3_geom_cells_c1 = pop!(x3_geom_cells_c1_stack)
    x3_geom_cells_c13 = pop!(x3_geom_cells_c13_stack)
    x3_geom_cells_c5 = pop!(x3_geom_cells_c5_stack)
    x3_geom_cells_c9 = pop!(x3_geom_cells_c9_stack)
    y1_geom_cells_c1 = pop!(y1_geom_cells_c1_stack)
    y1_geom_cells_c13 = pop!(y1_geom_cells_c13_stack)
    y1_geom_cells_c5 = pop!(y1_geom_cells_c5_stack)
    y1_geom_cells_c9 = pop!(y1_geom_cells_c9_stack)
    y2_geom_cells_c1 = pop!(y2_geom_cells_c1_stack)
    y2_geom_cells_c13 = pop!(y2_geom_cells_c13_stack)
    y2_geom_cells_c5 = pop!(y2_geom_cells_c5_stack)
    y2_geom_cells_c9 = pop!(y2_geom_cells_c9_stack)
    y3_geom_cells_c1 = pop!(y3_geom_cells_c1_stack)
    y3_geom_cells_c13 = pop!(y3_geom_cells_c13_stack)
    y3_geom_cells_c5 = pop!(y3_geom_cells_c5_stack)
    y3_geom_cells_c9 = pop!(y3_geom_cells_c9_stack)
    __inl_geom_cells_1_4 = 454
    __inl_lumped_mass_2_3 = 454
    __inl_lumped_mass_2_4 = 274
    __inl_stiff_diag_3_5 = 454
    __inl_stiff_diag_3_6 = 274
    __inl_midpoints_4_4 = 1002
    __inl_geom_cells_5_4 = 1816
    __inl_lumped_mass_6_3 = 1816
    __inl_lumped_mass_6_4 = 1002
    __inl_stiff_diag_7_5 = 1816
    __inl_stiff_diag_7_6 = 1002
    __inl_midpoints_8_4 = 3820
    __inl_geom_cells_9_4 = 7264
    __inl_lumped_mass_10_3 = 7264
    __inl_lumped_mass_10_4 = 3820
    __inl_stiff_diag_11_5 = 7264
    __inl_stiff_diag_11_6 = 3820
    __inl_midpoints_12_4 = 14904
    __inl_geom_cells_13_4 = 29056
    __inl_lumped_mass_14_3 = 29056
    __inl_lumped_mass_14_4 = 14904
    __inl_stiff_diag_15_5 = 29056
    __inl_stiff_diag_15_6 = 14904
    for c_stiff_diag_c15 = __inl_stiff_diag_15_5:-1:1
        n1_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 1]
        n2_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 2]
        n3_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 3]
        __cse_32 = gx3[c_stiff_diag_c15, 3]
        __cse_33 = gy3[c_stiff_diag_c15, 3]
        __cse_34 = kd3b[n3_stiff_diag_c15]
        w_stiff_diag_c15b = w_stiff_diag_c15b + (__cse_32 * __cse_32 + __cse_33 * __cse_33) * __cse_34
        __cse_35 = w_stiff_diag_c15 * __cse_34
        __cse_36 = __cse_32 * __cse_35
        gx3b[c_stiff_diag_c15, 3] = gx3b[c_stiff_diag_c15, 3] + __cse_36
        gx3b[c_stiff_diag_c15, 3] = gx3b[c_stiff_diag_c15, 3] + __cse_36
        __cse_37 = __cse_33 * __cse_35
        gy3b[c_stiff_diag_c15, 3] = gy3b[c_stiff_diag_c15, 3] + __cse_37
        gy3b[c_stiff_diag_c15, 3] = gy3b[c_stiff_diag_c15, 3] + __cse_37
        __cse_38 = gx3[c_stiff_diag_c15, 2]
        __cse_39 = gy3[c_stiff_diag_c15, 2]
        __cse_40 = kd3b[n2_stiff_diag_c15]
        w_stiff_diag_c15b = w_stiff_diag_c15b + (__cse_38 * __cse_38 + __cse_39 * __cse_39) * __cse_40
        __cse_41 = w_stiff_diag_c15 * __cse_40
        __cse_42 = __cse_38 * __cse_41
        gx3b[c_stiff_diag_c15, 2] = gx3b[c_stiff_diag_c15, 2] + __cse_42
        gx3b[c_stiff_diag_c15, 2] = gx3b[c_stiff_diag_c15, 2] + __cse_42
        __cse_43 = __cse_39 * __cse_41
        gy3b[c_stiff_diag_c15, 2] = gy3b[c_stiff_diag_c15, 2] + __cse_43
        gy3b[c_stiff_diag_c15, 2] = gy3b[c_stiff_diag_c15, 2] + __cse_43
        __cse_44 = gx3[c_stiff_diag_c15, 1]
        __cse_45 = gy3[c_stiff_diag_c15, 1]
        __cse_46 = kd3b[n1_stiff_diag_c15]
        w_stiff_diag_c15b = w_stiff_diag_c15b + (__cse_44 * __cse_44 + __cse_45 * __cse_45) * __cse_46
        __cse_47 = w_stiff_diag_c15 * __cse_46
        __cse_48 = __cse_44 * __cse_47
        gx3b[c_stiff_diag_c15, 1] = gx3b[c_stiff_diag_c15, 1] + __cse_48
        gx3b[c_stiff_diag_c15, 1] = gx3b[c_stiff_diag_c15, 1] + __cse_48
        __cse_49 = __cse_45 * __cse_47
        gy3b[c_stiff_diag_c15, 1] = gy3b[c_stiff_diag_c15, 1] + __cse_49
        gy3b[c_stiff_diag_c15, 1] = gy3b[c_stiff_diag_c15, 1] + __cse_49
        w_stiff_diag_c15 = pop!(w_stiff_diag_c15_stack)
        __oldb_1 = w_stiff_diag_c15b
        w_stiff_diag_c15b = 0.0
        area3b[c_stiff_diag_c15] = area3b[c_stiff_diag_c15] + __oldb_1
    end
    for i_stiff_diag_c15 = __inl_stiff_diag_15_6:-1:1
        kd3b[i_stiff_diag_c15] = 0.0
    end
    for c_lumped_mass_c14 = __inl_lumped_mass_14_3:-1:1
        n1_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 1]
        n2_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 2]
        n3_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 3]
        w_lumped_mass_c14b = w_lumped_mass_c14b + m3b[n3_lumped_mass_c14]
        w_lumped_mass_c14b = w_lumped_mass_c14b + m3b[n2_lumped_mass_c14]
        w_lumped_mass_c14b = w_lumped_mass_c14b + m3b[n1_lumped_mass_c14]
        __oldb_0 = w_lumped_mass_c14b
        w_lumped_mass_c14b = 0.0
        area3b[c_lumped_mass_c14] = area3b[c_lumped_mass_c14] + 0.3333333333333333__oldb_0
    end
    for i_lumped_mass_c14 = __inl_lumped_mass_14_4:-1:1
        m3b[i_lumped_mass_c14] = 0.0
    end
    for c_geom_cells_c13 = __inl_geom_cells_13_4:-1:1
        n1_geom_cells_c13 = c2v3[c_geom_cells_c13, 1]
        n2_geom_cells_c13 = c2v3[c_geom_cells_c13, 2]
        n3_geom_cells_c13 = c2v3[c_geom_cells_c13, 3]
        __oldb_0 = gy3b[c_geom_cells_c13, 3]
        gy3b[c_geom_cells_c13, 3] = 0.0
        __cse_50 = 1.0 / det_geom_cells_c13
        __cse_51 = __cse_50 * __oldb_0
        x2_geom_cells_c13b = x2_geom_cells_c13b + __cse_51
        x1_geom_cells_c13b = x1_geom_cells_c13b + -__cse_51
        __cse_52 = x2_geom_cells_c13 - x1_geom_cells_c13
        __cse_53 = det_geom_cells_c13 ^ 2
        det_geom_cells_c13b = det_geom_cells_c13b + -(__cse_52 / __cse_53) * __oldb_0
        __oldb_0 = gy3b[c_geom_cells_c13, 2]
        gy3b[c_geom_cells_c13, 2] = 0.0
        __cse_54 = __cse_50 * __oldb_0
        x1_geom_cells_c13b = x1_geom_cells_c13b + __cse_54
        x3_geom_cells_c13b = x3_geom_cells_c13b + -__cse_54
        det_geom_cells_c13b = det_geom_cells_c13b + -((x1_geom_cells_c13 - x3_geom_cells_c13) / __cse_53) * __oldb_0
        __oldb_0 = gy3b[c_geom_cells_c13, 1]
        gy3b[c_geom_cells_c13, 1] = 0.0
        __cse_55 = __cse_50 * __oldb_0
        x3_geom_cells_c13b = x3_geom_cells_c13b + __cse_55
        x2_geom_cells_c13b = x2_geom_cells_c13b + -__cse_55
        det_geom_cells_c13b = det_geom_cells_c13b + -((x3_geom_cells_c13 - x2_geom_cells_c13) / __cse_53) * __oldb_0
        __oldb_0 = gx3b[c_geom_cells_c13, 3]
        gx3b[c_geom_cells_c13, 3] = 0.0
        __cse_56 = __cse_50 * __oldb_0
        y1_geom_cells_c13b = y1_geom_cells_c13b + __cse_56
        y2_geom_cells_c13b = y2_geom_cells_c13b + -__cse_56
        det_geom_cells_c13b = det_geom_cells_c13b + -((y1_geom_cells_c13 - y2_geom_cells_c13) / __cse_53) * __oldb_0
        __oldb_0 = gx3b[c_geom_cells_c13, 2]
        gx3b[c_geom_cells_c13, 2] = 0.0
        __cse_57 = __cse_50 * __oldb_0
        y3_geom_cells_c13b = y3_geom_cells_c13b + __cse_57
        y1_geom_cells_c13b = y1_geom_cells_c13b + -__cse_57
        __cse_58 = y3_geom_cells_c13 - y1_geom_cells_c13
        det_geom_cells_c13b = det_geom_cells_c13b + -(__cse_58 / __cse_53) * __oldb_0
        __oldb_0 = gx3b[c_geom_cells_c13, 1]
        gx3b[c_geom_cells_c13, 1] = 0.0
        __cse_59 = __cse_50 * __oldb_0
        y2_geom_cells_c13b = y2_geom_cells_c13b + __cse_59
        y3_geom_cells_c13b = y3_geom_cells_c13b + -__cse_59
        det_geom_cells_c13b = det_geom_cells_c13b + -((y2_geom_cells_c13 - y3_geom_cells_c13) / __cse_53) * __oldb_0
        __oldb_0 = area3b[c_geom_cells_c13]
        area3b[c_geom_cells_c13] = 0.0
        det_geom_cells_c13b = det_geom_cells_c13b + 0.5__oldb_0
        det_geom_cells_c13 = pop!(det_geom_cells_c13_stack)
        __oldb_1 = det_geom_cells_c13b
        det_geom_cells_c13b = 0.0
        __cse_60 = __cse_58 * __oldb_1
        x2_geom_cells_c13b = x2_geom_cells_c13b + __cse_60
        x1_geom_cells_c13b = x1_geom_cells_c13b + -__cse_60
        __cse_61 = __cse_52 * __oldb_1
        y3_geom_cells_c13b = y3_geom_cells_c13b + __cse_61
        y1_geom_cells_c13b = y1_geom_cells_c13b + -__cse_61
        __cse_62 = -__oldb_1
        __cse_63 = (y2_geom_cells_c13 - y1_geom_cells_c13) * __cse_62
        x3_geom_cells_c13b = x3_geom_cells_c13b + __cse_63
        x1_geom_cells_c13b = x1_geom_cells_c13b + -__cse_63
        __cse_64 = (x3_geom_cells_c13 - x1_geom_cells_c13) * __cse_62
        y2_geom_cells_c13b = y2_geom_cells_c13b + __cse_64
        y1_geom_cells_c13b = y1_geom_cells_c13b + -__cse_64
        y3_geom_cells_c13 = pop!(y3_geom_cells_c13_stack)
        __oldb_1 = y3_geom_cells_c13b
        y3_geom_cells_c13b = 0.0
        y3b[n3_geom_cells_c13] = y3b[n3_geom_cells_c13] + __oldb_1
        y2_geom_cells_c13 = pop!(y2_geom_cells_c13_stack)
        __oldb_1 = y2_geom_cells_c13b
        y2_geom_cells_c13b = 0.0
        y3b[n2_geom_cells_c13] = y3b[n2_geom_cells_c13] + __oldb_1
        y1_geom_cells_c13 = pop!(y1_geom_cells_c13_stack)
        __oldb_1 = y1_geom_cells_c13b
        y1_geom_cells_c13b = 0.0
        y3b[n1_geom_cells_c13] = y3b[n1_geom_cells_c13] + __oldb_1
        x3_geom_cells_c13 = pop!(x3_geom_cells_c13_stack)
        __oldb_1 = x3_geom_cells_c13b
        x3_geom_cells_c13b = 0.0
        x3b[n3_geom_cells_c13] = x3b[n3_geom_cells_c13] + __oldb_1
        x2_geom_cells_c13 = pop!(x2_geom_cells_c13_stack)
        __oldb_1 = x2_geom_cells_c13b
        x2_geom_cells_c13b = 0.0
        x3b[n2_geom_cells_c13] = x3b[n2_geom_cells_c13] + __oldb_1
        x1_geom_cells_c13 = pop!(x1_geom_cells_c13_stack)
        __oldb_1 = x1_geom_cells_c13b
        x1_geom_cells_c13b = 0.0
        x3b[n1_geom_cells_c13] = x3b[n1_geom_cells_c13] + __oldb_1
    end
    for i_midpoints_c12 = __inl_midpoints_12_4:-1:1
        p1_midpoints_c12 = par3[i_midpoints_c12, 1]
        p2_midpoints_c12 = par3[i_midpoints_c12, 2]
        __oldb_0 = y3b[i_midpoints_c12]
        y3b[i_midpoints_c12] = 0.0
        __cse_65 = 0.5__oldb_0
        y2b[p1_midpoints_c12] = y2b[p1_midpoints_c12] + __cse_65
        y2b[p2_midpoints_c12] = y2b[p2_midpoints_c12] + __cse_65
        __oldb_0 = x3b[i_midpoints_c12]
        x3b[i_midpoints_c12] = 0.0
        __cse_66 = 0.5__oldb_0
        x2b[p1_midpoints_c12] = x2b[p1_midpoints_c12] + __cse_66
        x2b[p2_midpoints_c12] = x2b[p2_midpoints_c12] + __cse_66
    end
    for c_stiff_diag_c11 = __inl_stiff_diag_11_5:-1:1
        n1_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 1]
        n2_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 2]
        n3_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 3]
        __cse_67 = gx2[c_stiff_diag_c11, 3]
        __cse_68 = gy2[c_stiff_diag_c11, 3]
        __cse_69 = kd2b[n3_stiff_diag_c11]
        w_stiff_diag_c11b = w_stiff_diag_c11b + (__cse_67 * __cse_67 + __cse_68 * __cse_68) * __cse_69
        __cse_70 = w_stiff_diag_c11 * __cse_69
        __cse_71 = __cse_67 * __cse_70
        gx2b[c_stiff_diag_c11, 3] = gx2b[c_stiff_diag_c11, 3] + __cse_71
        gx2b[c_stiff_diag_c11, 3] = gx2b[c_stiff_diag_c11, 3] + __cse_71
        __cse_72 = __cse_68 * __cse_70
        gy2b[c_stiff_diag_c11, 3] = gy2b[c_stiff_diag_c11, 3] + __cse_72
        gy2b[c_stiff_diag_c11, 3] = gy2b[c_stiff_diag_c11, 3] + __cse_72
        __cse_73 = gx2[c_stiff_diag_c11, 2]
        __cse_74 = gy2[c_stiff_diag_c11, 2]
        __cse_75 = kd2b[n2_stiff_diag_c11]
        w_stiff_diag_c11b = w_stiff_diag_c11b + (__cse_73 * __cse_73 + __cse_74 * __cse_74) * __cse_75
        __cse_76 = w_stiff_diag_c11 * __cse_75
        __cse_77 = __cse_73 * __cse_76
        gx2b[c_stiff_diag_c11, 2] = gx2b[c_stiff_diag_c11, 2] + __cse_77
        gx2b[c_stiff_diag_c11, 2] = gx2b[c_stiff_diag_c11, 2] + __cse_77
        __cse_78 = __cse_74 * __cse_76
        gy2b[c_stiff_diag_c11, 2] = gy2b[c_stiff_diag_c11, 2] + __cse_78
        gy2b[c_stiff_diag_c11, 2] = gy2b[c_stiff_diag_c11, 2] + __cse_78
        __cse_79 = gx2[c_stiff_diag_c11, 1]
        __cse_80 = gy2[c_stiff_diag_c11, 1]
        __cse_81 = kd2b[n1_stiff_diag_c11]
        w_stiff_diag_c11b = w_stiff_diag_c11b + (__cse_79 * __cse_79 + __cse_80 * __cse_80) * __cse_81
        __cse_82 = w_stiff_diag_c11 * __cse_81
        __cse_83 = __cse_79 * __cse_82
        gx2b[c_stiff_diag_c11, 1] = gx2b[c_stiff_diag_c11, 1] + __cse_83
        gx2b[c_stiff_diag_c11, 1] = gx2b[c_stiff_diag_c11, 1] + __cse_83
        __cse_84 = __cse_80 * __cse_82
        gy2b[c_stiff_diag_c11, 1] = gy2b[c_stiff_diag_c11, 1] + __cse_84
        gy2b[c_stiff_diag_c11, 1] = gy2b[c_stiff_diag_c11, 1] + __cse_84
        w_stiff_diag_c11 = pop!(w_stiff_diag_c11_stack)
        __oldb_1 = w_stiff_diag_c11b
        w_stiff_diag_c11b = 0.0
        area2b[c_stiff_diag_c11] = area2b[c_stiff_diag_c11] + __oldb_1
    end
    for i_stiff_diag_c11 = __inl_stiff_diag_11_6:-1:1
        kd2b[i_stiff_diag_c11] = 0.0
    end
    for c_lumped_mass_c10 = __inl_lumped_mass_10_3:-1:1
        n1_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 1]
        n2_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 2]
        n3_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 3]
        w_lumped_mass_c10b = w_lumped_mass_c10b + m2b[n3_lumped_mass_c10]
        w_lumped_mass_c10b = w_lumped_mass_c10b + m2b[n2_lumped_mass_c10]
        w_lumped_mass_c10b = w_lumped_mass_c10b + m2b[n1_lumped_mass_c10]
        __oldb_0 = w_lumped_mass_c10b
        w_lumped_mass_c10b = 0.0
        area2b[c_lumped_mass_c10] = area2b[c_lumped_mass_c10] + 0.3333333333333333__oldb_0
    end
    for i_lumped_mass_c10 = __inl_lumped_mass_10_4:-1:1
        m2b[i_lumped_mass_c10] = 0.0
    end
    for c_geom_cells_c9 = __inl_geom_cells_9_4:-1:1
        n1_geom_cells_c9 = c2v2[c_geom_cells_c9, 1]
        n2_geom_cells_c9 = c2v2[c_geom_cells_c9, 2]
        n3_geom_cells_c9 = c2v2[c_geom_cells_c9, 3]
        __oldb_0 = gy2b[c_geom_cells_c9, 3]
        gy2b[c_geom_cells_c9, 3] = 0.0
        __cse_85 = 1.0 / det_geom_cells_c9
        __cse_86 = __cse_85 * __oldb_0
        x2_geom_cells_c9b = x2_geom_cells_c9b + __cse_86
        x1_geom_cells_c9b = x1_geom_cells_c9b + -__cse_86
        __cse_87 = x2_geom_cells_c9 - x1_geom_cells_c9
        __cse_88 = det_geom_cells_c9 ^ 2
        det_geom_cells_c9b = det_geom_cells_c9b + -(__cse_87 / __cse_88) * __oldb_0
        __oldb_0 = gy2b[c_geom_cells_c9, 2]
        gy2b[c_geom_cells_c9, 2] = 0.0
        __cse_89 = __cse_85 * __oldb_0
        x1_geom_cells_c9b = x1_geom_cells_c9b + __cse_89
        x3_geom_cells_c9b = x3_geom_cells_c9b + -__cse_89
        det_geom_cells_c9b = det_geom_cells_c9b + -((x1_geom_cells_c9 - x3_geom_cells_c9) / __cse_88) * __oldb_0
        __oldb_0 = gy2b[c_geom_cells_c9, 1]
        gy2b[c_geom_cells_c9, 1] = 0.0
        __cse_90 = __cse_85 * __oldb_0
        x3_geom_cells_c9b = x3_geom_cells_c9b + __cse_90
        x2_geom_cells_c9b = x2_geom_cells_c9b + -__cse_90
        det_geom_cells_c9b = det_geom_cells_c9b + -((x3_geom_cells_c9 - x2_geom_cells_c9) / __cse_88) * __oldb_0
        __oldb_0 = gx2b[c_geom_cells_c9, 3]
        gx2b[c_geom_cells_c9, 3] = 0.0
        __cse_91 = __cse_85 * __oldb_0
        y1_geom_cells_c9b = y1_geom_cells_c9b + __cse_91
        y2_geom_cells_c9b = y2_geom_cells_c9b + -__cse_91
        det_geom_cells_c9b = det_geom_cells_c9b + -((y1_geom_cells_c9 - y2_geom_cells_c9) / __cse_88) * __oldb_0
        __oldb_0 = gx2b[c_geom_cells_c9, 2]
        gx2b[c_geom_cells_c9, 2] = 0.0
        __cse_92 = __cse_85 * __oldb_0
        y3_geom_cells_c9b = y3_geom_cells_c9b + __cse_92
        y1_geom_cells_c9b = y1_geom_cells_c9b + -__cse_92
        __cse_93 = y3_geom_cells_c9 - y1_geom_cells_c9
        det_geom_cells_c9b = det_geom_cells_c9b + -(__cse_93 / __cse_88) * __oldb_0
        __oldb_0 = gx2b[c_geom_cells_c9, 1]
        gx2b[c_geom_cells_c9, 1] = 0.0
        __cse_94 = __cse_85 * __oldb_0
        y2_geom_cells_c9b = y2_geom_cells_c9b + __cse_94
        y3_geom_cells_c9b = y3_geom_cells_c9b + -__cse_94
        det_geom_cells_c9b = det_geom_cells_c9b + -((y2_geom_cells_c9 - y3_geom_cells_c9) / __cse_88) * __oldb_0
        __oldb_0 = area2b[c_geom_cells_c9]
        area2b[c_geom_cells_c9] = 0.0
        det_geom_cells_c9b = det_geom_cells_c9b + 0.5__oldb_0
        det_geom_cells_c9 = pop!(det_geom_cells_c9_stack)
        __oldb_1 = det_geom_cells_c9b
        det_geom_cells_c9b = 0.0
        __cse_95 = __cse_93 * __oldb_1
        x2_geom_cells_c9b = x2_geom_cells_c9b + __cse_95
        x1_geom_cells_c9b = x1_geom_cells_c9b + -__cse_95
        __cse_96 = __cse_87 * __oldb_1
        y3_geom_cells_c9b = y3_geom_cells_c9b + __cse_96
        y1_geom_cells_c9b = y1_geom_cells_c9b + -__cse_96
        __cse_97 = -__oldb_1
        __cse_98 = (y2_geom_cells_c9 - y1_geom_cells_c9) * __cse_97
        x3_geom_cells_c9b = x3_geom_cells_c9b + __cse_98
        x1_geom_cells_c9b = x1_geom_cells_c9b + -__cse_98
        __cse_99 = (x3_geom_cells_c9 - x1_geom_cells_c9) * __cse_97
        y2_geom_cells_c9b = y2_geom_cells_c9b + __cse_99
        y1_geom_cells_c9b = y1_geom_cells_c9b + -__cse_99
        y3_geom_cells_c9 = pop!(y3_geom_cells_c9_stack)
        __oldb_1 = y3_geom_cells_c9b
        y3_geom_cells_c9b = 0.0
        y2b[n3_geom_cells_c9] = y2b[n3_geom_cells_c9] + __oldb_1
        y2_geom_cells_c9 = pop!(y2_geom_cells_c9_stack)
        __oldb_1 = y2_geom_cells_c9b
        y2_geom_cells_c9b = 0.0
        y2b[n2_geom_cells_c9] = y2b[n2_geom_cells_c9] + __oldb_1
        y1_geom_cells_c9 = pop!(y1_geom_cells_c9_stack)
        __oldb_1 = y1_geom_cells_c9b
        y1_geom_cells_c9b = 0.0
        y2b[n1_geom_cells_c9] = y2b[n1_geom_cells_c9] + __oldb_1
        x3_geom_cells_c9 = pop!(x3_geom_cells_c9_stack)
        __oldb_1 = x3_geom_cells_c9b
        x3_geom_cells_c9b = 0.0
        x2b[n3_geom_cells_c9] = x2b[n3_geom_cells_c9] + __oldb_1
        x2_geom_cells_c9 = pop!(x2_geom_cells_c9_stack)
        __oldb_1 = x2_geom_cells_c9b
        x2_geom_cells_c9b = 0.0
        x2b[n2_geom_cells_c9] = x2b[n2_geom_cells_c9] + __oldb_1
        x1_geom_cells_c9 = pop!(x1_geom_cells_c9_stack)
        __oldb_1 = x1_geom_cells_c9b
        x1_geom_cells_c9b = 0.0
        x2b[n1_geom_cells_c9] = x2b[n1_geom_cells_c9] + __oldb_1
    end
    for i_midpoints_c8 = __inl_midpoints_8_4:-1:1
        p1_midpoints_c8 = par2[i_midpoints_c8, 1]
        p2_midpoints_c8 = par2[i_midpoints_c8, 2]
        __oldb_0 = y2b[i_midpoints_c8]
        y2b[i_midpoints_c8] = 0.0
        __cse_100 = 0.5__oldb_0
        y1b[p1_midpoints_c8] = y1b[p1_midpoints_c8] + __cse_100
        y1b[p2_midpoints_c8] = y1b[p2_midpoints_c8] + __cse_100
        __oldb_0 = x2b[i_midpoints_c8]
        x2b[i_midpoints_c8] = 0.0
        __cse_101 = 0.5__oldb_0
        x1b[p1_midpoints_c8] = x1b[p1_midpoints_c8] + __cse_101
        x1b[p2_midpoints_c8] = x1b[p2_midpoints_c8] + __cse_101
    end
    for c_stiff_diag_c7 = __inl_stiff_diag_7_5:-1:1
        n1_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 1]
        n2_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 2]
        n3_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 3]
        __cse_102 = gx1[c_stiff_diag_c7, 3]
        __cse_103 = gy1[c_stiff_diag_c7, 3]
        __cse_104 = kd1b[n3_stiff_diag_c7]
        w_stiff_diag_c7b = w_stiff_diag_c7b + (__cse_102 * __cse_102 + __cse_103 * __cse_103) * __cse_104
        __cse_105 = w_stiff_diag_c7 * __cse_104
        __cse_106 = __cse_102 * __cse_105
        gx1b[c_stiff_diag_c7, 3] = gx1b[c_stiff_diag_c7, 3] + __cse_106
        gx1b[c_stiff_diag_c7, 3] = gx1b[c_stiff_diag_c7, 3] + __cse_106
        __cse_107 = __cse_103 * __cse_105
        gy1b[c_stiff_diag_c7, 3] = gy1b[c_stiff_diag_c7, 3] + __cse_107
        gy1b[c_stiff_diag_c7, 3] = gy1b[c_stiff_diag_c7, 3] + __cse_107
        __cse_108 = gx1[c_stiff_diag_c7, 2]
        __cse_109 = gy1[c_stiff_diag_c7, 2]
        __cse_110 = kd1b[n2_stiff_diag_c7]
        w_stiff_diag_c7b = w_stiff_diag_c7b + (__cse_108 * __cse_108 + __cse_109 * __cse_109) * __cse_110
        __cse_111 = w_stiff_diag_c7 * __cse_110
        __cse_112 = __cse_108 * __cse_111
        gx1b[c_stiff_diag_c7, 2] = gx1b[c_stiff_diag_c7, 2] + __cse_112
        gx1b[c_stiff_diag_c7, 2] = gx1b[c_stiff_diag_c7, 2] + __cse_112
        __cse_113 = __cse_109 * __cse_111
        gy1b[c_stiff_diag_c7, 2] = gy1b[c_stiff_diag_c7, 2] + __cse_113
        gy1b[c_stiff_diag_c7, 2] = gy1b[c_stiff_diag_c7, 2] + __cse_113
        __cse_114 = gx1[c_stiff_diag_c7, 1]
        __cse_115 = gy1[c_stiff_diag_c7, 1]
        __cse_116 = kd1b[n1_stiff_diag_c7]
        w_stiff_diag_c7b = w_stiff_diag_c7b + (__cse_114 * __cse_114 + __cse_115 * __cse_115) * __cse_116
        __cse_117 = w_stiff_diag_c7 * __cse_116
        __cse_118 = __cse_114 * __cse_117
        gx1b[c_stiff_diag_c7, 1] = gx1b[c_stiff_diag_c7, 1] + __cse_118
        gx1b[c_stiff_diag_c7, 1] = gx1b[c_stiff_diag_c7, 1] + __cse_118
        __cse_119 = __cse_115 * __cse_117
        gy1b[c_stiff_diag_c7, 1] = gy1b[c_stiff_diag_c7, 1] + __cse_119
        gy1b[c_stiff_diag_c7, 1] = gy1b[c_stiff_diag_c7, 1] + __cse_119
        w_stiff_diag_c7 = pop!(w_stiff_diag_c7_stack)
        __oldb_1 = w_stiff_diag_c7b
        w_stiff_diag_c7b = 0.0
        area1b[c_stiff_diag_c7] = area1b[c_stiff_diag_c7] + __oldb_1
    end
    for i_stiff_diag_c7 = __inl_stiff_diag_7_6:-1:1
        kd1b[i_stiff_diag_c7] = 0.0
    end
    for c_lumped_mass_c6 = __inl_lumped_mass_6_3:-1:1
        n1_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 1]
        n2_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 2]
        n3_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 3]
        w_lumped_mass_c6b = w_lumped_mass_c6b + m1b[n3_lumped_mass_c6]
        w_lumped_mass_c6b = w_lumped_mass_c6b + m1b[n2_lumped_mass_c6]
        w_lumped_mass_c6b = w_lumped_mass_c6b + m1b[n1_lumped_mass_c6]
        __oldb_0 = w_lumped_mass_c6b
        w_lumped_mass_c6b = 0.0
        area1b[c_lumped_mass_c6] = area1b[c_lumped_mass_c6] + 0.3333333333333333__oldb_0
    end
    for i_lumped_mass_c6 = __inl_lumped_mass_6_4:-1:1
        m1b[i_lumped_mass_c6] = 0.0
    end
    for c_geom_cells_c5 = __inl_geom_cells_5_4:-1:1
        n1_geom_cells_c5 = c2v1[c_geom_cells_c5, 1]
        n2_geom_cells_c5 = c2v1[c_geom_cells_c5, 2]
        n3_geom_cells_c5 = c2v1[c_geom_cells_c5, 3]
        __oldb_0 = gy1b[c_geom_cells_c5, 3]
        gy1b[c_geom_cells_c5, 3] = 0.0
        __cse_120 = 1.0 / det_geom_cells_c5
        __cse_121 = __cse_120 * __oldb_0
        x2_geom_cells_c5b = x2_geom_cells_c5b + __cse_121
        x1_geom_cells_c5b = x1_geom_cells_c5b + -__cse_121
        __cse_122 = x2_geom_cells_c5 - x1_geom_cells_c5
        __cse_123 = det_geom_cells_c5 ^ 2
        det_geom_cells_c5b = det_geom_cells_c5b + -(__cse_122 / __cse_123) * __oldb_0
        __oldb_0 = gy1b[c_geom_cells_c5, 2]
        gy1b[c_geom_cells_c5, 2] = 0.0
        __cse_124 = __cse_120 * __oldb_0
        x1_geom_cells_c5b = x1_geom_cells_c5b + __cse_124
        x3_geom_cells_c5b = x3_geom_cells_c5b + -__cse_124
        det_geom_cells_c5b = det_geom_cells_c5b + -((x1_geom_cells_c5 - x3_geom_cells_c5) / __cse_123) * __oldb_0
        __oldb_0 = gy1b[c_geom_cells_c5, 1]
        gy1b[c_geom_cells_c5, 1] = 0.0
        __cse_125 = __cse_120 * __oldb_0
        x3_geom_cells_c5b = x3_geom_cells_c5b + __cse_125
        x2_geom_cells_c5b = x2_geom_cells_c5b + -__cse_125
        det_geom_cells_c5b = det_geom_cells_c5b + -((x3_geom_cells_c5 - x2_geom_cells_c5) / __cse_123) * __oldb_0
        __oldb_0 = gx1b[c_geom_cells_c5, 3]
        gx1b[c_geom_cells_c5, 3] = 0.0
        __cse_126 = __cse_120 * __oldb_0
        y1_geom_cells_c5b = y1_geom_cells_c5b + __cse_126
        y2_geom_cells_c5b = y2_geom_cells_c5b + -__cse_126
        det_geom_cells_c5b = det_geom_cells_c5b + -((y1_geom_cells_c5 - y2_geom_cells_c5) / __cse_123) * __oldb_0
        __oldb_0 = gx1b[c_geom_cells_c5, 2]
        gx1b[c_geom_cells_c5, 2] = 0.0
        __cse_127 = __cse_120 * __oldb_0
        y3_geom_cells_c5b = y3_geom_cells_c5b + __cse_127
        y1_geom_cells_c5b = y1_geom_cells_c5b + -__cse_127
        __cse_128 = y3_geom_cells_c5 - y1_geom_cells_c5
        det_geom_cells_c5b = det_geom_cells_c5b + -(__cse_128 / __cse_123) * __oldb_0
        __oldb_0 = gx1b[c_geom_cells_c5, 1]
        gx1b[c_geom_cells_c5, 1] = 0.0
        __cse_129 = __cse_120 * __oldb_0
        y2_geom_cells_c5b = y2_geom_cells_c5b + __cse_129
        y3_geom_cells_c5b = y3_geom_cells_c5b + -__cse_129
        det_geom_cells_c5b = det_geom_cells_c5b + -((y2_geom_cells_c5 - y3_geom_cells_c5) / __cse_123) * __oldb_0
        __oldb_0 = area1b[c_geom_cells_c5]
        area1b[c_geom_cells_c5] = 0.0
        det_geom_cells_c5b = det_geom_cells_c5b + 0.5__oldb_0
        det_geom_cells_c5 = pop!(det_geom_cells_c5_stack)
        __oldb_1 = det_geom_cells_c5b
        det_geom_cells_c5b = 0.0
        __cse_130 = __cse_128 * __oldb_1
        x2_geom_cells_c5b = x2_geom_cells_c5b + __cse_130
        x1_geom_cells_c5b = x1_geom_cells_c5b + -__cse_130
        __cse_131 = __cse_122 * __oldb_1
        y3_geom_cells_c5b = y3_geom_cells_c5b + __cse_131
        y1_geom_cells_c5b = y1_geom_cells_c5b + -__cse_131
        __cse_132 = -__oldb_1
        __cse_133 = (y2_geom_cells_c5 - y1_geom_cells_c5) * __cse_132
        x3_geom_cells_c5b = x3_geom_cells_c5b + __cse_133
        x1_geom_cells_c5b = x1_geom_cells_c5b + -__cse_133
        __cse_134 = (x3_geom_cells_c5 - x1_geom_cells_c5) * __cse_132
        y2_geom_cells_c5b = y2_geom_cells_c5b + __cse_134
        y1_geom_cells_c5b = y1_geom_cells_c5b + -__cse_134
        y3_geom_cells_c5 = pop!(y3_geom_cells_c5_stack)
        __oldb_1 = y3_geom_cells_c5b
        y3_geom_cells_c5b = 0.0
        y1b[n3_geom_cells_c5] = y1b[n3_geom_cells_c5] + __oldb_1
        y2_geom_cells_c5 = pop!(y2_geom_cells_c5_stack)
        __oldb_1 = y2_geom_cells_c5b
        y2_geom_cells_c5b = 0.0
        y1b[n2_geom_cells_c5] = y1b[n2_geom_cells_c5] + __oldb_1
        y1_geom_cells_c5 = pop!(y1_geom_cells_c5_stack)
        __oldb_1 = y1_geom_cells_c5b
        y1_geom_cells_c5b = 0.0
        y1b[n1_geom_cells_c5] = y1b[n1_geom_cells_c5] + __oldb_1
        x3_geom_cells_c5 = pop!(x3_geom_cells_c5_stack)
        __oldb_1 = x3_geom_cells_c5b
        x3_geom_cells_c5b = 0.0
        x1b[n3_geom_cells_c5] = x1b[n3_geom_cells_c5] + __oldb_1
        x2_geom_cells_c5 = pop!(x2_geom_cells_c5_stack)
        __oldb_1 = x2_geom_cells_c5b
        x2_geom_cells_c5b = 0.0
        x1b[n2_geom_cells_c5] = x1b[n2_geom_cells_c5] + __oldb_1
        x1_geom_cells_c5 = pop!(x1_geom_cells_c5_stack)
        __oldb_1 = x1_geom_cells_c5b
        x1_geom_cells_c5b = 0.0
        x1b[n1_geom_cells_c5] = x1b[n1_geom_cells_c5] + __oldb_1
    end
    for i_midpoints_c4 = __inl_midpoints_4_4:-1:1
        p1_midpoints_c4 = par1[i_midpoints_c4, 1]
        p2_midpoints_c4 = par1[i_midpoints_c4, 2]
        __oldb_0 = y1b[i_midpoints_c4]
        y1b[i_midpoints_c4] = 0.0
        __cse_135 = 0.5__oldb_0
        y0b[p1_midpoints_c4] = y0b[p1_midpoints_c4] + __cse_135
        y0b[p2_midpoints_c4] = y0b[p2_midpoints_c4] + __cse_135
        __oldb_0 = x1b[i_midpoints_c4]
        x1b[i_midpoints_c4] = 0.0
        __cse_136 = 0.5__oldb_0
        x0b[p1_midpoints_c4] = x0b[p1_midpoints_c4] + __cse_136
        x0b[p2_midpoints_c4] = x0b[p2_midpoints_c4] + __cse_136
    end
    for c_stiff_diag_c3 = __inl_stiff_diag_3_5:-1:1
        n1_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 1]
        n2_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 2]
        n3_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 3]
        __cse_137 = gx0[c_stiff_diag_c3, 3]
        __cse_138 = gy0[c_stiff_diag_c3, 3]
        __cse_139 = kd0b[n3_stiff_diag_c3]
        w_stiff_diag_c3b = w_stiff_diag_c3b + (__cse_137 * __cse_137 + __cse_138 * __cse_138) * __cse_139
        __cse_140 = w_stiff_diag_c3 * __cse_139
        __cse_141 = __cse_137 * __cse_140
        gx0b[c_stiff_diag_c3, 3] = gx0b[c_stiff_diag_c3, 3] + __cse_141
        gx0b[c_stiff_diag_c3, 3] = gx0b[c_stiff_diag_c3, 3] + __cse_141
        __cse_142 = __cse_138 * __cse_140
        gy0b[c_stiff_diag_c3, 3] = gy0b[c_stiff_diag_c3, 3] + __cse_142
        gy0b[c_stiff_diag_c3, 3] = gy0b[c_stiff_diag_c3, 3] + __cse_142
        __cse_143 = gx0[c_stiff_diag_c3, 2]
        __cse_144 = gy0[c_stiff_diag_c3, 2]
        __cse_145 = kd0b[n2_stiff_diag_c3]
        w_stiff_diag_c3b = w_stiff_diag_c3b + (__cse_143 * __cse_143 + __cse_144 * __cse_144) * __cse_145
        __cse_146 = w_stiff_diag_c3 * __cse_145
        __cse_147 = __cse_143 * __cse_146
        gx0b[c_stiff_diag_c3, 2] = gx0b[c_stiff_diag_c3, 2] + __cse_147
        gx0b[c_stiff_diag_c3, 2] = gx0b[c_stiff_diag_c3, 2] + __cse_147
        __cse_148 = __cse_144 * __cse_146
        gy0b[c_stiff_diag_c3, 2] = gy0b[c_stiff_diag_c3, 2] + __cse_148
        gy0b[c_stiff_diag_c3, 2] = gy0b[c_stiff_diag_c3, 2] + __cse_148
        __cse_149 = gx0[c_stiff_diag_c3, 1]
        __cse_150 = gy0[c_stiff_diag_c3, 1]
        __cse_151 = kd0b[n1_stiff_diag_c3]
        w_stiff_diag_c3b = w_stiff_diag_c3b + (__cse_149 * __cse_149 + __cse_150 * __cse_150) * __cse_151
        __cse_152 = w_stiff_diag_c3 * __cse_151
        __cse_153 = __cse_149 * __cse_152
        gx0b[c_stiff_diag_c3, 1] = gx0b[c_stiff_diag_c3, 1] + __cse_153
        gx0b[c_stiff_diag_c3, 1] = gx0b[c_stiff_diag_c3, 1] + __cse_153
        __cse_154 = __cse_150 * __cse_152
        gy0b[c_stiff_diag_c3, 1] = gy0b[c_stiff_diag_c3, 1] + __cse_154
        gy0b[c_stiff_diag_c3, 1] = gy0b[c_stiff_diag_c3, 1] + __cse_154
        w_stiff_diag_c3 = pop!(w_stiff_diag_c3_stack)
        __oldb_1 = w_stiff_diag_c3b
        w_stiff_diag_c3b = 0.0
        area0b[c_stiff_diag_c3] = area0b[c_stiff_diag_c3] + __oldb_1
    end
    for i_stiff_diag_c3 = __inl_stiff_diag_3_6:-1:1
        kd0b[i_stiff_diag_c3] = 0.0
    end
    for c_lumped_mass_c2 = __inl_lumped_mass_2_3:-1:1
        n1_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 1]
        n2_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 2]
        n3_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 3]
        w_lumped_mass_c2b = w_lumped_mass_c2b + m0b[n3_lumped_mass_c2]
        w_lumped_mass_c2b = w_lumped_mass_c2b + m0b[n2_lumped_mass_c2]
        w_lumped_mass_c2b = w_lumped_mass_c2b + m0b[n1_lumped_mass_c2]
        __oldb_0 = w_lumped_mass_c2b
        w_lumped_mass_c2b = 0.0
        area0b[c_lumped_mass_c2] = area0b[c_lumped_mass_c2] + 0.3333333333333333__oldb_0
    end
    for i_lumped_mass_c2 = __inl_lumped_mass_2_4:-1:1
        m0b[i_lumped_mass_c2] = 0.0
    end
    for c_geom_cells_c1 = __inl_geom_cells_1_4:-1:1
        n1_geom_cells_c1 = c2v0[c_geom_cells_c1, 1]
        n2_geom_cells_c1 = c2v0[c_geom_cells_c1, 2]
        n3_geom_cells_c1 = c2v0[c_geom_cells_c1, 3]
        __oldb_0 = gy0b[c_geom_cells_c1, 3]
        gy0b[c_geom_cells_c1, 3] = 0.0
        __cse_155 = 1.0 / det_geom_cells_c1
        __cse_156 = __cse_155 * __oldb_0
        x2_geom_cells_c1b = x2_geom_cells_c1b + __cse_156
        x1_geom_cells_c1b = x1_geom_cells_c1b + -__cse_156
        __cse_157 = x2_geom_cells_c1 - x1_geom_cells_c1
        __cse_158 = det_geom_cells_c1 ^ 2
        det_geom_cells_c1b = det_geom_cells_c1b + -(__cse_157 / __cse_158) * __oldb_0
        __oldb_0 = gy0b[c_geom_cells_c1, 2]
        gy0b[c_geom_cells_c1, 2] = 0.0
        __cse_159 = __cse_155 * __oldb_0
        x1_geom_cells_c1b = x1_geom_cells_c1b + __cse_159
        x3_geom_cells_c1b = x3_geom_cells_c1b + -__cse_159
        det_geom_cells_c1b = det_geom_cells_c1b + -((x1_geom_cells_c1 - x3_geom_cells_c1) / __cse_158) * __oldb_0
        __oldb_0 = gy0b[c_geom_cells_c1, 1]
        gy0b[c_geom_cells_c1, 1] = 0.0
        __cse_160 = __cse_155 * __oldb_0
        x3_geom_cells_c1b = x3_geom_cells_c1b + __cse_160
        x2_geom_cells_c1b = x2_geom_cells_c1b + -__cse_160
        det_geom_cells_c1b = det_geom_cells_c1b + -((x3_geom_cells_c1 - x2_geom_cells_c1) / __cse_158) * __oldb_0
        __oldb_0 = gx0b[c_geom_cells_c1, 3]
        gx0b[c_geom_cells_c1, 3] = 0.0
        __cse_161 = __cse_155 * __oldb_0
        y1_geom_cells_c1b = y1_geom_cells_c1b + __cse_161
        y2_geom_cells_c1b = y2_geom_cells_c1b + -__cse_161
        det_geom_cells_c1b = det_geom_cells_c1b + -((y1_geom_cells_c1 - y2_geom_cells_c1) / __cse_158) * __oldb_0
        __oldb_0 = gx0b[c_geom_cells_c1, 2]
        gx0b[c_geom_cells_c1, 2] = 0.0
        __cse_162 = __cse_155 * __oldb_0
        y3_geom_cells_c1b = y3_geom_cells_c1b + __cse_162
        y1_geom_cells_c1b = y1_geom_cells_c1b + -__cse_162
        __cse_163 = y3_geom_cells_c1 - y1_geom_cells_c1
        det_geom_cells_c1b = det_geom_cells_c1b + -(__cse_163 / __cse_158) * __oldb_0
        __oldb_0 = gx0b[c_geom_cells_c1, 1]
        gx0b[c_geom_cells_c1, 1] = 0.0
        __cse_164 = __cse_155 * __oldb_0
        y2_geom_cells_c1b = y2_geom_cells_c1b + __cse_164
        y3_geom_cells_c1b = y3_geom_cells_c1b + -__cse_164
        det_geom_cells_c1b = det_geom_cells_c1b + -((y2_geom_cells_c1 - y3_geom_cells_c1) / __cse_158) * __oldb_0
        __oldb_0 = area0b[c_geom_cells_c1]
        area0b[c_geom_cells_c1] = 0.0
        det_geom_cells_c1b = det_geom_cells_c1b + 0.5__oldb_0
        det_geom_cells_c1 = pop!(det_geom_cells_c1_stack)
        __oldb_1 = det_geom_cells_c1b
        det_geom_cells_c1b = 0.0
        __cse_165 = __cse_163 * __oldb_1
        x2_geom_cells_c1b = x2_geom_cells_c1b + __cse_165
        x1_geom_cells_c1b = x1_geom_cells_c1b + -__cse_165
        __cse_166 = __cse_157 * __oldb_1
        y3_geom_cells_c1b = y3_geom_cells_c1b + __cse_166
        y1_geom_cells_c1b = y1_geom_cells_c1b + -__cse_166
        __cse_167 = -__oldb_1
        __cse_168 = (y2_geom_cells_c1 - y1_geom_cells_c1) * __cse_167
        x3_geom_cells_c1b = x3_geom_cells_c1b + __cse_168
        x1_geom_cells_c1b = x1_geom_cells_c1b + -__cse_168
        __cse_169 = (x3_geom_cells_c1 - x1_geom_cells_c1) * __cse_167
        y2_geom_cells_c1b = y2_geom_cells_c1b + __cse_169
        y1_geom_cells_c1b = y1_geom_cells_c1b + -__cse_169
        y3_geom_cells_c1 = pop!(y3_geom_cells_c1_stack)
        __oldb_1 = y3_geom_cells_c1b
        y3_geom_cells_c1b = 0.0
        y0b[n3_geom_cells_c1] = y0b[n3_geom_cells_c1] + __oldb_1
        y2_geom_cells_c1 = pop!(y2_geom_cells_c1_stack)
        __oldb_1 = y2_geom_cells_c1b
        y2_geom_cells_c1b = 0.0
        y0b[n2_geom_cells_c1] = y0b[n2_geom_cells_c1] + __oldb_1
        y1_geom_cells_c1 = pop!(y1_geom_cells_c1_stack)
        __oldb_1 = y1_geom_cells_c1b
        y1_geom_cells_c1b = 0.0
        y0b[n1_geom_cells_c1] = y0b[n1_geom_cells_c1] + __oldb_1
        x3_geom_cells_c1 = pop!(x3_geom_cells_c1_stack)
        __oldb_1 = x3_geom_cells_c1b
        x3_geom_cells_c1b = 0.0
        x0b[n3_geom_cells_c1] = x0b[n3_geom_cells_c1] + __oldb_1
        x2_geom_cells_c1 = pop!(x2_geom_cells_c1_stack)
        __oldb_1 = x2_geom_cells_c1b
        x2_geom_cells_c1b = 0.0
        x0b[n2_geom_cells_c1] = x0b[n2_geom_cells_c1] + __oldb_1
        x1_geom_cells_c1 = pop!(x1_geom_cells_c1_stack)
        __oldb_1 = x1_geom_cells_c1b
        x1_geom_cells_c1b = 0.0
        x0b[n1_geom_cells_c1] = x0b[n1_geom_cells_c1] + __oldb_1
    end
    return nothing
end

function root_geometry(x0, y0, c2v0, area0, gx0, gy0, m0, kd0, x1, y1, c2v1, area1, gx1, gy1, m1, kd1, par1, x2, y2, c2v2, area2, gx2, gy2, m2, kd2, par2, x3, y3, c2v3, area3, gx3, gy3, m3, kd3, par3)
    __inl_geom_cells_1_4 = 454
    for c_geom_cells_c1 = 1:__inl_geom_cells_1_4
        n1_geom_cells_c1 = c2v0[c_geom_cells_c1, 1]
        n2_geom_cells_c1 = c2v0[c_geom_cells_c1, 2]
        n3_geom_cells_c1 = c2v0[c_geom_cells_c1, 3]
        x1_geom_cells_c1 = x0[n1_geom_cells_c1]
        x2_geom_cells_c1 = x0[n2_geom_cells_c1]
        x3_geom_cells_c1 = x0[n3_geom_cells_c1]
        y1_geom_cells_c1 = y0[n1_geom_cells_c1]
        y2_geom_cells_c1 = y0[n2_geom_cells_c1]
        y3_geom_cells_c1 = y0[n3_geom_cells_c1]
        det_geom_cells_c1 = (x2_geom_cells_c1 - x1_geom_cells_c1) * (y3_geom_cells_c1 - y1_geom_cells_c1) - (x3_geom_cells_c1 - x1_geom_cells_c1) * (y2_geom_cells_c1 - y1_geom_cells_c1)
        area0[c_geom_cells_c1] = 0.5det_geom_cells_c1
        gx0[c_geom_cells_c1, 1] = (y2_geom_cells_c1 - y3_geom_cells_c1) / det_geom_cells_c1
        gx0[c_geom_cells_c1, 2] = (y3_geom_cells_c1 - y1_geom_cells_c1) / det_geom_cells_c1
        gx0[c_geom_cells_c1, 3] = (y1_geom_cells_c1 - y2_geom_cells_c1) / det_geom_cells_c1
        gy0[c_geom_cells_c1, 1] = (x3_geom_cells_c1 - x2_geom_cells_c1) / det_geom_cells_c1
        gy0[c_geom_cells_c1, 2] = (x1_geom_cells_c1 - x3_geom_cells_c1) / det_geom_cells_c1
        gy0[c_geom_cells_c1, 3] = (x2_geom_cells_c1 - x1_geom_cells_c1) / det_geom_cells_c1
    end
    __inl_lumped_mass_2_3 = 454
    __inl_lumped_mass_2_4 = 274
    for i_lumped_mass_c2 = 1:__inl_lumped_mass_2_4
        m0[i_lumped_mass_c2] = 0.0
    end
    for c_lumped_mass_c2 = 1:__inl_lumped_mass_2_3
        n1_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 1]
        n2_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 2]
        n3_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 3]
        w_lumped_mass_c2 = area0[c_lumped_mass_c2] / 3.0
        m0[n1_lumped_mass_c2] = m0[n1_lumped_mass_c2] + w_lumped_mass_c2
        m0[n2_lumped_mass_c2] = m0[n2_lumped_mass_c2] + w_lumped_mass_c2
        m0[n3_lumped_mass_c2] = m0[n3_lumped_mass_c2] + w_lumped_mass_c2
    end
    __inl_stiff_diag_3_5 = 454
    __inl_stiff_diag_3_6 = 274
    for i_stiff_diag_c3 = 1:__inl_stiff_diag_3_6
        kd0[i_stiff_diag_c3] = 0.0
    end
    for c_stiff_diag_c3 = 1:__inl_stiff_diag_3_5
        n1_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 1]
        n2_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 2]
        n3_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 3]
        w_stiff_diag_c3 = area0[c_stiff_diag_c3]
        kd0[n1_stiff_diag_c3] = kd0[n1_stiff_diag_c3] + w_stiff_diag_c3 * (gx0[c_stiff_diag_c3, 1] * gx0[c_stiff_diag_c3, 1] + gy0[c_stiff_diag_c3, 1] * gy0[c_stiff_diag_c3, 1])
        kd0[n2_stiff_diag_c3] = kd0[n2_stiff_diag_c3] + w_stiff_diag_c3 * (gx0[c_stiff_diag_c3, 2] * gx0[c_stiff_diag_c3, 2] + gy0[c_stiff_diag_c3, 2] * gy0[c_stiff_diag_c3, 2])
        kd0[n3_stiff_diag_c3] = kd0[n3_stiff_diag_c3] + w_stiff_diag_c3 * (gx0[c_stiff_diag_c3, 3] * gx0[c_stiff_diag_c3, 3] + gy0[c_stiff_diag_c3, 3] * gy0[c_stiff_diag_c3, 3])
    end
    __inl_midpoints_4_4 = 1002
    for i_midpoints_c4 = 1:__inl_midpoints_4_4
        p1_midpoints_c4 = par1[i_midpoints_c4, 1]
        p2_midpoints_c4 = par1[i_midpoints_c4, 2]
        x1[i_midpoints_c4] = 0.5 * (x0[p1_midpoints_c4] + x0[p2_midpoints_c4])
        y1[i_midpoints_c4] = 0.5 * (y0[p1_midpoints_c4] + y0[p2_midpoints_c4])
    end
    __inl_geom_cells_5_4 = 1816
    for c_geom_cells_c5 = 1:__inl_geom_cells_5_4
        n1_geom_cells_c5 = c2v1[c_geom_cells_c5, 1]
        n2_geom_cells_c5 = c2v1[c_geom_cells_c5, 2]
        n3_geom_cells_c5 = c2v1[c_geom_cells_c5, 3]
        x1_geom_cells_c5 = x1[n1_geom_cells_c5]
        x2_geom_cells_c5 = x1[n2_geom_cells_c5]
        x3_geom_cells_c5 = x1[n3_geom_cells_c5]
        y1_geom_cells_c5 = y1[n1_geom_cells_c5]
        y2_geom_cells_c5 = y1[n2_geom_cells_c5]
        y3_geom_cells_c5 = y1[n3_geom_cells_c5]
        det_geom_cells_c5 = (x2_geom_cells_c5 - x1_geom_cells_c5) * (y3_geom_cells_c5 - y1_geom_cells_c5) - (x3_geom_cells_c5 - x1_geom_cells_c5) * (y2_geom_cells_c5 - y1_geom_cells_c5)
        area1[c_geom_cells_c5] = 0.5det_geom_cells_c5
        gx1[c_geom_cells_c5, 1] = (y2_geom_cells_c5 - y3_geom_cells_c5) / det_geom_cells_c5
        gx1[c_geom_cells_c5, 2] = (y3_geom_cells_c5 - y1_geom_cells_c5) / det_geom_cells_c5
        gx1[c_geom_cells_c5, 3] = (y1_geom_cells_c5 - y2_geom_cells_c5) / det_geom_cells_c5
        gy1[c_geom_cells_c5, 1] = (x3_geom_cells_c5 - x2_geom_cells_c5) / det_geom_cells_c5
        gy1[c_geom_cells_c5, 2] = (x1_geom_cells_c5 - x3_geom_cells_c5) / det_geom_cells_c5
        gy1[c_geom_cells_c5, 3] = (x2_geom_cells_c5 - x1_geom_cells_c5) / det_geom_cells_c5
    end
    __inl_lumped_mass_6_3 = 1816
    __inl_lumped_mass_6_4 = 1002
    for i_lumped_mass_c6 = 1:__inl_lumped_mass_6_4
        m1[i_lumped_mass_c6] = 0.0
    end
    for c_lumped_mass_c6 = 1:__inl_lumped_mass_6_3
        n1_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 1]
        n2_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 2]
        n3_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 3]
        w_lumped_mass_c6 = area1[c_lumped_mass_c6] / 3.0
        m1[n1_lumped_mass_c6] = m1[n1_lumped_mass_c6] + w_lumped_mass_c6
        m1[n2_lumped_mass_c6] = m1[n2_lumped_mass_c6] + w_lumped_mass_c6
        m1[n3_lumped_mass_c6] = m1[n3_lumped_mass_c6] + w_lumped_mass_c6
    end
    __inl_stiff_diag_7_5 = 1816
    __inl_stiff_diag_7_6 = 1002
    for i_stiff_diag_c7 = 1:__inl_stiff_diag_7_6
        kd1[i_stiff_diag_c7] = 0.0
    end
    for c_stiff_diag_c7 = 1:__inl_stiff_diag_7_5
        n1_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 1]
        n2_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 2]
        n3_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 3]
        w_stiff_diag_c7 = area1[c_stiff_diag_c7]
        kd1[n1_stiff_diag_c7] = kd1[n1_stiff_diag_c7] + w_stiff_diag_c7 * (gx1[c_stiff_diag_c7, 1] * gx1[c_stiff_diag_c7, 1] + gy1[c_stiff_diag_c7, 1] * gy1[c_stiff_diag_c7, 1])
        kd1[n2_stiff_diag_c7] = kd1[n2_stiff_diag_c7] + w_stiff_diag_c7 * (gx1[c_stiff_diag_c7, 2] * gx1[c_stiff_diag_c7, 2] + gy1[c_stiff_diag_c7, 2] * gy1[c_stiff_diag_c7, 2])
        kd1[n3_stiff_diag_c7] = kd1[n3_stiff_diag_c7] + w_stiff_diag_c7 * (gx1[c_stiff_diag_c7, 3] * gx1[c_stiff_diag_c7, 3] + gy1[c_stiff_diag_c7, 3] * gy1[c_stiff_diag_c7, 3])
    end
    __inl_midpoints_8_4 = 3820
    for i_midpoints_c8 = 1:__inl_midpoints_8_4
        p1_midpoints_c8 = par2[i_midpoints_c8, 1]
        p2_midpoints_c8 = par2[i_midpoints_c8, 2]
        x2[i_midpoints_c8] = 0.5 * (x1[p1_midpoints_c8] + x1[p2_midpoints_c8])
        y2[i_midpoints_c8] = 0.5 * (y1[p1_midpoints_c8] + y1[p2_midpoints_c8])
    end
    __inl_geom_cells_9_4 = 7264
    for c_geom_cells_c9 = 1:__inl_geom_cells_9_4
        n1_geom_cells_c9 = c2v2[c_geom_cells_c9, 1]
        n2_geom_cells_c9 = c2v2[c_geom_cells_c9, 2]
        n3_geom_cells_c9 = c2v2[c_geom_cells_c9, 3]
        x1_geom_cells_c9 = x2[n1_geom_cells_c9]
        x2_geom_cells_c9 = x2[n2_geom_cells_c9]
        x3_geom_cells_c9 = x2[n3_geom_cells_c9]
        y1_geom_cells_c9 = y2[n1_geom_cells_c9]
        y2_geom_cells_c9 = y2[n2_geom_cells_c9]
        y3_geom_cells_c9 = y2[n3_geom_cells_c9]
        det_geom_cells_c9 = (x2_geom_cells_c9 - x1_geom_cells_c9) * (y3_geom_cells_c9 - y1_geom_cells_c9) - (x3_geom_cells_c9 - x1_geom_cells_c9) * (y2_geom_cells_c9 - y1_geom_cells_c9)
        area2[c_geom_cells_c9] = 0.5det_geom_cells_c9
        gx2[c_geom_cells_c9, 1] = (y2_geom_cells_c9 - y3_geom_cells_c9) / det_geom_cells_c9
        gx2[c_geom_cells_c9, 2] = (y3_geom_cells_c9 - y1_geom_cells_c9) / det_geom_cells_c9
        gx2[c_geom_cells_c9, 3] = (y1_geom_cells_c9 - y2_geom_cells_c9) / det_geom_cells_c9
        gy2[c_geom_cells_c9, 1] = (x3_geom_cells_c9 - x2_geom_cells_c9) / det_geom_cells_c9
        gy2[c_geom_cells_c9, 2] = (x1_geom_cells_c9 - x3_geom_cells_c9) / det_geom_cells_c9
        gy2[c_geom_cells_c9, 3] = (x2_geom_cells_c9 - x1_geom_cells_c9) / det_geom_cells_c9
    end
    __inl_lumped_mass_10_3 = 7264
    __inl_lumped_mass_10_4 = 3820
    for i_lumped_mass_c10 = 1:__inl_lumped_mass_10_4
        m2[i_lumped_mass_c10] = 0.0
    end
    for c_lumped_mass_c10 = 1:__inl_lumped_mass_10_3
        n1_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 1]
        n2_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 2]
        n3_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 3]
        w_lumped_mass_c10 = area2[c_lumped_mass_c10] / 3.0
        m2[n1_lumped_mass_c10] = m2[n1_lumped_mass_c10] + w_lumped_mass_c10
        m2[n2_lumped_mass_c10] = m2[n2_lumped_mass_c10] + w_lumped_mass_c10
        m2[n3_lumped_mass_c10] = m2[n3_lumped_mass_c10] + w_lumped_mass_c10
    end
    __inl_stiff_diag_11_5 = 7264
    __inl_stiff_diag_11_6 = 3820
    for i_stiff_diag_c11 = 1:__inl_stiff_diag_11_6
        kd2[i_stiff_diag_c11] = 0.0
    end
    for c_stiff_diag_c11 = 1:__inl_stiff_diag_11_5
        n1_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 1]
        n2_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 2]
        n3_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 3]
        w_stiff_diag_c11 = area2[c_stiff_diag_c11]
        kd2[n1_stiff_diag_c11] = kd2[n1_stiff_diag_c11] + w_stiff_diag_c11 * (gx2[c_stiff_diag_c11, 1] * gx2[c_stiff_diag_c11, 1] + gy2[c_stiff_diag_c11, 1] * gy2[c_stiff_diag_c11, 1])
        kd2[n2_stiff_diag_c11] = kd2[n2_stiff_diag_c11] + w_stiff_diag_c11 * (gx2[c_stiff_diag_c11, 2] * gx2[c_stiff_diag_c11, 2] + gy2[c_stiff_diag_c11, 2] * gy2[c_stiff_diag_c11, 2])
        kd2[n3_stiff_diag_c11] = kd2[n3_stiff_diag_c11] + w_stiff_diag_c11 * (gx2[c_stiff_diag_c11, 3] * gx2[c_stiff_diag_c11, 3] + gy2[c_stiff_diag_c11, 3] * gy2[c_stiff_diag_c11, 3])
    end
    __inl_midpoints_12_4 = 14904
    for i_midpoints_c12 = 1:__inl_midpoints_12_4
        p1_midpoints_c12 = par3[i_midpoints_c12, 1]
        p2_midpoints_c12 = par3[i_midpoints_c12, 2]
        x3[i_midpoints_c12] = 0.5 * (x2[p1_midpoints_c12] + x2[p2_midpoints_c12])
        y3[i_midpoints_c12] = 0.5 * (y2[p1_midpoints_c12] + y2[p2_midpoints_c12])
    end
    __inl_geom_cells_13_4 = 29056
    for c_geom_cells_c13 = 1:__inl_geom_cells_13_4
        n1_geom_cells_c13 = c2v3[c_geom_cells_c13, 1]
        n2_geom_cells_c13 = c2v3[c_geom_cells_c13, 2]
        n3_geom_cells_c13 = c2v3[c_geom_cells_c13, 3]
        x1_geom_cells_c13 = x3[n1_geom_cells_c13]
        x2_geom_cells_c13 = x3[n2_geom_cells_c13]
        x3_geom_cells_c13 = x3[n3_geom_cells_c13]
        y1_geom_cells_c13 = y3[n1_geom_cells_c13]
        y2_geom_cells_c13 = y3[n2_geom_cells_c13]
        y3_geom_cells_c13 = y3[n3_geom_cells_c13]
        det_geom_cells_c13 = (x2_geom_cells_c13 - x1_geom_cells_c13) * (y3_geom_cells_c13 - y1_geom_cells_c13) - (x3_geom_cells_c13 - x1_geom_cells_c13) * (y2_geom_cells_c13 - y1_geom_cells_c13)
        area3[c_geom_cells_c13] = 0.5det_geom_cells_c13
        gx3[c_geom_cells_c13, 1] = (y2_geom_cells_c13 - y3_geom_cells_c13) / det_geom_cells_c13
        gx3[c_geom_cells_c13, 2] = (y3_geom_cells_c13 - y1_geom_cells_c13) / det_geom_cells_c13
        gx3[c_geom_cells_c13, 3] = (y1_geom_cells_c13 - y2_geom_cells_c13) / det_geom_cells_c13
        gy3[c_geom_cells_c13, 1] = (x3_geom_cells_c13 - x2_geom_cells_c13) / det_geom_cells_c13
        gy3[c_geom_cells_c13, 2] = (x1_geom_cells_c13 - x3_geom_cells_c13) / det_geom_cells_c13
        gy3[c_geom_cells_c13, 3] = (x2_geom_cells_c13 - x1_geom_cells_c13) / det_geom_cells_c13
    end
    __inl_lumped_mass_14_3 = 29056
    __inl_lumped_mass_14_4 = 14904
    for i_lumped_mass_c14 = 1:__inl_lumped_mass_14_4
        m3[i_lumped_mass_c14] = 0.0
    end
    for c_lumped_mass_c14 = 1:__inl_lumped_mass_14_3
        n1_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 1]
        n2_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 2]
        n3_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 3]
        w_lumped_mass_c14 = area3[c_lumped_mass_c14] / 3.0
        m3[n1_lumped_mass_c14] = m3[n1_lumped_mass_c14] + w_lumped_mass_c14
        m3[n2_lumped_mass_c14] = m3[n2_lumped_mass_c14] + w_lumped_mass_c14
        m3[n3_lumped_mass_c14] = m3[n3_lumped_mass_c14] + w_lumped_mass_c14
    end
    __inl_stiff_diag_15_5 = 29056
    __inl_stiff_diag_15_6 = 14904
    for i_stiff_diag_c15 = 1:__inl_stiff_diag_15_6
        kd3[i_stiff_diag_c15] = 0.0
    end
    for c_stiff_diag_c15 = 1:__inl_stiff_diag_15_5
        n1_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 1]
        n2_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 2]
        n3_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 3]
        w_stiff_diag_c15 = area3[c_stiff_diag_c15]
        kd3[n1_stiff_diag_c15] = kd3[n1_stiff_diag_c15] + w_stiff_diag_c15 * (gx3[c_stiff_diag_c15, 1] * gx3[c_stiff_diag_c15, 1] + gy3[c_stiff_diag_c15, 1] * gy3[c_stiff_diag_c15, 1])
        kd3[n2_stiff_diag_c15] = kd3[n2_stiff_diag_c15] + w_stiff_diag_c15 * (gx3[c_stiff_diag_c15, 2] * gx3[c_stiff_diag_c15, 2] + gy3[c_stiff_diag_c15, 2] * gy3[c_stiff_diag_c15, 2])
        kd3[n3_stiff_diag_c15] = kd3[n3_stiff_diag_c15] + w_stiff_diag_c15 * (gx3[c_stiff_diag_c15, 3] * gx3[c_stiff_diag_c15, 3] + gy3[c_stiff_diag_c15, 3] * gy3[c_stiff_diag_c15, 3])
    end
end
