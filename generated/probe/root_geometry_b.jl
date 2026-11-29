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
    return (x1_geom_cells_c1_stack, x2_geom_cells_c1_stack, x3_geom_cells_c1_stack, y1_geom_cells_c1_stack, y2_geom_cells_c1_stack, y3_geom_cells_c1_stack, det_geom_cells_c1_stack, w_stiff_diag_c3_stack, x1_geom_cells_c5_stack, x2_geom_cells_c5_stack, x3_geom_cells_c5_stack, y1_geom_cells_c5_stack, y2_geom_cells_c5_stack, y3_geom_cells_c5_stack, det_geom_cells_c5_stack, w_stiff_diag_c7_stack)
end

function root_geometry_b(x0, x0b, y0, y0b, c2v0, area0, area0b, gx0, gx0b, gy0, gy0b, m0, m0b, kd0, kd0b, x1, x1b, y1, y1b, c2v1, area1, area1b, gx1, gx1b, gy1, gy1b, m1, m1b, kd1, kd1b, par1, x1_geom_cells_c1_stack, x2_geom_cells_c1_stack, x3_geom_cells_c1_stack, y1_geom_cells_c1_stack, y2_geom_cells_c1_stack, y3_geom_cells_c1_stack, det_geom_cells_c1_stack, w_stiff_diag_c3_stack, x1_geom_cells_c5_stack, x2_geom_cells_c5_stack, x3_geom_cells_c5_stack, y1_geom_cells_c5_stack, y2_geom_cells_c5_stack, y3_geom_cells_c5_stack, det_geom_cells_c5_stack, w_stiff_diag_c7_stack)
    det_geom_cells_c1 = 0.0
    det_geom_cells_c5 = 0.0
    w_lumped_mass_c2 = 0.0
    w_lumped_mass_c6 = 0.0
    w_stiff_diag_c3 = 0.0
    w_stiff_diag_c7 = 0.0
    x1_geom_cells_c1 = 0.0
    x1_geom_cells_c5 = 0.0
    x2_geom_cells_c1 = 0.0
    x2_geom_cells_c5 = 0.0
    x3_geom_cells_c1 = 0.0
    x3_geom_cells_c5 = 0.0
    y1_geom_cells_c1 = 0.0
    y1_geom_cells_c5 = 0.0
    y2_geom_cells_c1 = 0.0
    y2_geom_cells_c5 = 0.0
    y3_geom_cells_c1 = 0.0
    y3_geom_cells_c5 = 0.0
    det_geom_cells_c1b = 0.0
    det_geom_cells_c5b = 0.0
    w_lumped_mass_c2b = 0.0
    w_lumped_mass_c6b = 0.0
    w_stiff_diag_c3b = 0.0
    w_stiff_diag_c7b = 0.0
    x1_geom_cells_c1b = 0.0
    x1_geom_cells_c5b = 0.0
    x2_geom_cells_c1b = 0.0
    x2_geom_cells_c5b = 0.0
    x3_geom_cells_c1b = 0.0
    x3_geom_cells_c5b = 0.0
    y1_geom_cells_c1b = 0.0
    y1_geom_cells_c5b = 0.0
    y2_geom_cells_c1b = 0.0
    y2_geom_cells_c5b = 0.0
    y3_geom_cells_c1b = 0.0
    y3_geom_cells_c5b = 0.0
    __inl_geom_cells_1_4 = 128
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
    __inl_lumped_mass_2_3 = 128
    __inl_lumped_mass_2_4 = 85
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
    __inl_stiff_diag_3_5 = 128
    __inl_stiff_diag_3_6 = 85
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
    __inl_midpoints_4_4 = 297
    for i_midpoints_c4 = 1:__inl_midpoints_4_4
        p1_midpoints_c4 = par1[i_midpoints_c4, 1]
        p2_midpoints_c4 = par1[i_midpoints_c4, 2]
        x1[i_midpoints_c4] = 0.5 * (x0[p1_midpoints_c4] + x0[p2_midpoints_c4])
        y1[i_midpoints_c4] = 0.5 * (y0[p1_midpoints_c4] + y0[p2_midpoints_c4])
    end
    __inl_geom_cells_5_4 = 512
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
    __inl_lumped_mass_6_3 = 512
    __inl_lumped_mass_6_4 = 297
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
    __inl_stiff_diag_7_5 = 512
    __inl_stiff_diag_7_6 = 297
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
    push!(det_geom_cells_c1_stack, det_geom_cells_c1)
    push!(det_geom_cells_c5_stack, det_geom_cells_c5)
    push!(w_stiff_diag_c3_stack, w_stiff_diag_c3)
    push!(w_stiff_diag_c7_stack, w_stiff_diag_c7)
    push!(x1_geom_cells_c1_stack, x1_geom_cells_c1)
    push!(x1_geom_cells_c5_stack, x1_geom_cells_c5)
    push!(x2_geom_cells_c1_stack, x2_geom_cells_c1)
    push!(x2_geom_cells_c5_stack, x2_geom_cells_c5)
    push!(x3_geom_cells_c1_stack, x3_geom_cells_c1)
    push!(x3_geom_cells_c5_stack, x3_geom_cells_c5)
    push!(y1_geom_cells_c1_stack, y1_geom_cells_c1)
    push!(y1_geom_cells_c5_stack, y1_geom_cells_c5)
    push!(y2_geom_cells_c1_stack, y2_geom_cells_c1)
    push!(y2_geom_cells_c5_stack, y2_geom_cells_c5)
    push!(y3_geom_cells_c1_stack, y3_geom_cells_c1)
    push!(y3_geom_cells_c5_stack, y3_geom_cells_c5)
    det_geom_cells_c1 = pop!(det_geom_cells_c1_stack)
    det_geom_cells_c5 = pop!(det_geom_cells_c5_stack)
    w_stiff_diag_c3 = pop!(w_stiff_diag_c3_stack)
    w_stiff_diag_c7 = pop!(w_stiff_diag_c7_stack)
    x1_geom_cells_c1 = pop!(x1_geom_cells_c1_stack)
    x1_geom_cells_c5 = pop!(x1_geom_cells_c5_stack)
    x2_geom_cells_c1 = pop!(x2_geom_cells_c1_stack)
    x2_geom_cells_c5 = pop!(x2_geom_cells_c5_stack)
    x3_geom_cells_c1 = pop!(x3_geom_cells_c1_stack)
    x3_geom_cells_c5 = pop!(x3_geom_cells_c5_stack)
    y1_geom_cells_c1 = pop!(y1_geom_cells_c1_stack)
    y1_geom_cells_c5 = pop!(y1_geom_cells_c5_stack)
    y2_geom_cells_c1 = pop!(y2_geom_cells_c1_stack)
    y2_geom_cells_c5 = pop!(y2_geom_cells_c5_stack)
    y3_geom_cells_c1 = pop!(y3_geom_cells_c1_stack)
    y3_geom_cells_c5 = pop!(y3_geom_cells_c5_stack)
    __inl_geom_cells_1_4 = 128
    __inl_lumped_mass_2_3 = 128
    __inl_lumped_mass_2_4 = 85
    __inl_stiff_diag_3_5 = 128
    __inl_stiff_diag_3_6 = 85
    __inl_midpoints_4_4 = 297
    __inl_geom_cells_5_4 = 512
    __inl_lumped_mass_6_3 = 512
    __inl_lumped_mass_6_4 = 297
    __inl_stiff_diag_7_5 = 512
    __inl_stiff_diag_7_6 = 297
    for c_stiff_diag_c7 = __inl_stiff_diag_7_5:-1:1
        n1_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 1]
        n2_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 2]
        n3_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 3]
        __cse_16 = gx1[c_stiff_diag_c7, 3]
        __cse_17 = gy1[c_stiff_diag_c7, 3]
        __cse_18 = kd1b[n3_stiff_diag_c7]
        w_stiff_diag_c7b = w_stiff_diag_c7b + (__cse_16 * __cse_16 + __cse_17 * __cse_17) * __cse_18
        __cse_19 = w_stiff_diag_c7 * __cse_18
        __cse_20 = __cse_16 * __cse_19
        gx1b[c_stiff_diag_c7, 3] = gx1b[c_stiff_diag_c7, 3] + __cse_20
        gx1b[c_stiff_diag_c7, 3] = gx1b[c_stiff_diag_c7, 3] + __cse_20
        __cse_21 = __cse_17 * __cse_19
        gy1b[c_stiff_diag_c7, 3] = gy1b[c_stiff_diag_c7, 3] + __cse_21
        gy1b[c_stiff_diag_c7, 3] = gy1b[c_stiff_diag_c7, 3] + __cse_21
        __cse_22 = gx1[c_stiff_diag_c7, 2]
        __cse_23 = gy1[c_stiff_diag_c7, 2]
        __cse_24 = kd1b[n2_stiff_diag_c7]
        w_stiff_diag_c7b = w_stiff_diag_c7b + (__cse_22 * __cse_22 + __cse_23 * __cse_23) * __cse_24
        __cse_25 = w_stiff_diag_c7 * __cse_24
        __cse_26 = __cse_22 * __cse_25
        gx1b[c_stiff_diag_c7, 2] = gx1b[c_stiff_diag_c7, 2] + __cse_26
        gx1b[c_stiff_diag_c7, 2] = gx1b[c_stiff_diag_c7, 2] + __cse_26
        __cse_27 = __cse_23 * __cse_25
        gy1b[c_stiff_diag_c7, 2] = gy1b[c_stiff_diag_c7, 2] + __cse_27
        gy1b[c_stiff_diag_c7, 2] = gy1b[c_stiff_diag_c7, 2] + __cse_27
        __cse_28 = gx1[c_stiff_diag_c7, 1]
        __cse_29 = gy1[c_stiff_diag_c7, 1]
        __cse_30 = kd1b[n1_stiff_diag_c7]
        w_stiff_diag_c7b = w_stiff_diag_c7b + (__cse_28 * __cse_28 + __cse_29 * __cse_29) * __cse_30
        __cse_31 = w_stiff_diag_c7 * __cse_30
        __cse_32 = __cse_28 * __cse_31
        gx1b[c_stiff_diag_c7, 1] = gx1b[c_stiff_diag_c7, 1] + __cse_32
        gx1b[c_stiff_diag_c7, 1] = gx1b[c_stiff_diag_c7, 1] + __cse_32
        __cse_33 = __cse_29 * __cse_31
        gy1b[c_stiff_diag_c7, 1] = gy1b[c_stiff_diag_c7, 1] + __cse_33
        gy1b[c_stiff_diag_c7, 1] = gy1b[c_stiff_diag_c7, 1] + __cse_33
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
        __cse_34 = 1.0 / det_geom_cells_c5
        __cse_35 = __cse_34 * __oldb_0
        x2_geom_cells_c5b = x2_geom_cells_c5b + __cse_35
        x1_geom_cells_c5b = x1_geom_cells_c5b + -__cse_35
        __cse_36 = x2_geom_cells_c5 - x1_geom_cells_c5
        __cse_37 = det_geom_cells_c5 ^ 2
        det_geom_cells_c5b = det_geom_cells_c5b + -(__cse_36 / __cse_37) * __oldb_0
        __oldb_0 = gy1b[c_geom_cells_c5, 2]
        gy1b[c_geom_cells_c5, 2] = 0.0
        __cse_38 = __cse_34 * __oldb_0
        x1_geom_cells_c5b = x1_geom_cells_c5b + __cse_38
        x3_geom_cells_c5b = x3_geom_cells_c5b + -__cse_38
        det_geom_cells_c5b = det_geom_cells_c5b + -((x1_geom_cells_c5 - x3_geom_cells_c5) / __cse_37) * __oldb_0
        __oldb_0 = gy1b[c_geom_cells_c5, 1]
        gy1b[c_geom_cells_c5, 1] = 0.0
        __cse_39 = __cse_34 * __oldb_0
        x3_geom_cells_c5b = x3_geom_cells_c5b + __cse_39
        x2_geom_cells_c5b = x2_geom_cells_c5b + -__cse_39
        det_geom_cells_c5b = det_geom_cells_c5b + -((x3_geom_cells_c5 - x2_geom_cells_c5) / __cse_37) * __oldb_0
        __oldb_0 = gx1b[c_geom_cells_c5, 3]
        gx1b[c_geom_cells_c5, 3] = 0.0
        __cse_40 = __cse_34 * __oldb_0
        y1_geom_cells_c5b = y1_geom_cells_c5b + __cse_40
        y2_geom_cells_c5b = y2_geom_cells_c5b + -__cse_40
        det_geom_cells_c5b = det_geom_cells_c5b + -((y1_geom_cells_c5 - y2_geom_cells_c5) / __cse_37) * __oldb_0
        __oldb_0 = gx1b[c_geom_cells_c5, 2]
        gx1b[c_geom_cells_c5, 2] = 0.0
        __cse_41 = __cse_34 * __oldb_0
        y3_geom_cells_c5b = y3_geom_cells_c5b + __cse_41
        y1_geom_cells_c5b = y1_geom_cells_c5b + -__cse_41
        __cse_42 = y3_geom_cells_c5 - y1_geom_cells_c5
        det_geom_cells_c5b = det_geom_cells_c5b + -(__cse_42 / __cse_37) * __oldb_0
        __oldb_0 = gx1b[c_geom_cells_c5, 1]
        gx1b[c_geom_cells_c5, 1] = 0.0
        __cse_43 = __cse_34 * __oldb_0
        y2_geom_cells_c5b = y2_geom_cells_c5b + __cse_43
        y3_geom_cells_c5b = y3_geom_cells_c5b + -__cse_43
        det_geom_cells_c5b = det_geom_cells_c5b + -((y2_geom_cells_c5 - y3_geom_cells_c5) / __cse_37) * __oldb_0
        __oldb_0 = area1b[c_geom_cells_c5]
        area1b[c_geom_cells_c5] = 0.0
        det_geom_cells_c5b = det_geom_cells_c5b + 0.5__oldb_0
        det_geom_cells_c5 = pop!(det_geom_cells_c5_stack)
        __oldb_1 = det_geom_cells_c5b
        det_geom_cells_c5b = 0.0
        __cse_44 = __cse_42 * __oldb_1
        x2_geom_cells_c5b = x2_geom_cells_c5b + __cse_44
        x1_geom_cells_c5b = x1_geom_cells_c5b + -__cse_44
        __cse_45 = __cse_36 * __oldb_1
        y3_geom_cells_c5b = y3_geom_cells_c5b + __cse_45
        y1_geom_cells_c5b = y1_geom_cells_c5b + -__cse_45
        __cse_46 = -__oldb_1
        __cse_47 = (y2_geom_cells_c5 - y1_geom_cells_c5) * __cse_46
        x3_geom_cells_c5b = x3_geom_cells_c5b + __cse_47
        x1_geom_cells_c5b = x1_geom_cells_c5b + -__cse_47
        __cse_48 = (x3_geom_cells_c5 - x1_geom_cells_c5) * __cse_46
        y2_geom_cells_c5b = y2_geom_cells_c5b + __cse_48
        y1_geom_cells_c5b = y1_geom_cells_c5b + -__cse_48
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
        __cse_49 = 0.5__oldb_0
        y0b[p1_midpoints_c4] = y0b[p1_midpoints_c4] + __cse_49
        y0b[p2_midpoints_c4] = y0b[p2_midpoints_c4] + __cse_49
        __oldb_0 = x1b[i_midpoints_c4]
        x1b[i_midpoints_c4] = 0.0
        __cse_50 = 0.5__oldb_0
        x0b[p1_midpoints_c4] = x0b[p1_midpoints_c4] + __cse_50
        x0b[p2_midpoints_c4] = x0b[p2_midpoints_c4] + __cse_50
    end
    for c_stiff_diag_c3 = __inl_stiff_diag_3_5:-1:1
        n1_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 1]
        n2_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 2]
        n3_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 3]
        __cse_51 = gx0[c_stiff_diag_c3, 3]
        __cse_52 = gy0[c_stiff_diag_c3, 3]
        __cse_53 = kd0b[n3_stiff_diag_c3]
        w_stiff_diag_c3b = w_stiff_diag_c3b + (__cse_51 * __cse_51 + __cse_52 * __cse_52) * __cse_53
        __cse_54 = w_stiff_diag_c3 * __cse_53
        __cse_55 = __cse_51 * __cse_54
        gx0b[c_stiff_diag_c3, 3] = gx0b[c_stiff_diag_c3, 3] + __cse_55
        gx0b[c_stiff_diag_c3, 3] = gx0b[c_stiff_diag_c3, 3] + __cse_55
        __cse_56 = __cse_52 * __cse_54
        gy0b[c_stiff_diag_c3, 3] = gy0b[c_stiff_diag_c3, 3] + __cse_56
        gy0b[c_stiff_diag_c3, 3] = gy0b[c_stiff_diag_c3, 3] + __cse_56
        __cse_57 = gx0[c_stiff_diag_c3, 2]
        __cse_58 = gy0[c_stiff_diag_c3, 2]
        __cse_59 = kd0b[n2_stiff_diag_c3]
        w_stiff_diag_c3b = w_stiff_diag_c3b + (__cse_57 * __cse_57 + __cse_58 * __cse_58) * __cse_59
        __cse_60 = w_stiff_diag_c3 * __cse_59
        __cse_61 = __cse_57 * __cse_60
        gx0b[c_stiff_diag_c3, 2] = gx0b[c_stiff_diag_c3, 2] + __cse_61
        gx0b[c_stiff_diag_c3, 2] = gx0b[c_stiff_diag_c3, 2] + __cse_61
        __cse_62 = __cse_58 * __cse_60
        gy0b[c_stiff_diag_c3, 2] = gy0b[c_stiff_diag_c3, 2] + __cse_62
        gy0b[c_stiff_diag_c3, 2] = gy0b[c_stiff_diag_c3, 2] + __cse_62
        __cse_63 = gx0[c_stiff_diag_c3, 1]
        __cse_64 = gy0[c_stiff_diag_c3, 1]
        __cse_65 = kd0b[n1_stiff_diag_c3]
        w_stiff_diag_c3b = w_stiff_diag_c3b + (__cse_63 * __cse_63 + __cse_64 * __cse_64) * __cse_65
        __cse_66 = w_stiff_diag_c3 * __cse_65
        __cse_67 = __cse_63 * __cse_66
        gx0b[c_stiff_diag_c3, 1] = gx0b[c_stiff_diag_c3, 1] + __cse_67
        gx0b[c_stiff_diag_c3, 1] = gx0b[c_stiff_diag_c3, 1] + __cse_67
        __cse_68 = __cse_64 * __cse_66
        gy0b[c_stiff_diag_c3, 1] = gy0b[c_stiff_diag_c3, 1] + __cse_68
        gy0b[c_stiff_diag_c3, 1] = gy0b[c_stiff_diag_c3, 1] + __cse_68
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
        __cse_69 = 1.0 / det_geom_cells_c1
        __cse_70 = __cse_69 * __oldb_0
        x2_geom_cells_c1b = x2_geom_cells_c1b + __cse_70
        x1_geom_cells_c1b = x1_geom_cells_c1b + -__cse_70
        __cse_71 = x2_geom_cells_c1 - x1_geom_cells_c1
        __cse_72 = det_geom_cells_c1 ^ 2
        det_geom_cells_c1b = det_geom_cells_c1b + -(__cse_71 / __cse_72) * __oldb_0
        __oldb_0 = gy0b[c_geom_cells_c1, 2]
        gy0b[c_geom_cells_c1, 2] = 0.0
        __cse_73 = __cse_69 * __oldb_0
        x1_geom_cells_c1b = x1_geom_cells_c1b + __cse_73
        x3_geom_cells_c1b = x3_geom_cells_c1b + -__cse_73
        det_geom_cells_c1b = det_geom_cells_c1b + -((x1_geom_cells_c1 - x3_geom_cells_c1) / __cse_72) * __oldb_0
        __oldb_0 = gy0b[c_geom_cells_c1, 1]
        gy0b[c_geom_cells_c1, 1] = 0.0
        __cse_74 = __cse_69 * __oldb_0
        x3_geom_cells_c1b = x3_geom_cells_c1b + __cse_74
        x2_geom_cells_c1b = x2_geom_cells_c1b + -__cse_74
        det_geom_cells_c1b = det_geom_cells_c1b + -((x3_geom_cells_c1 - x2_geom_cells_c1) / __cse_72) * __oldb_0
        __oldb_0 = gx0b[c_geom_cells_c1, 3]
        gx0b[c_geom_cells_c1, 3] = 0.0
        __cse_75 = __cse_69 * __oldb_0
        y1_geom_cells_c1b = y1_geom_cells_c1b + __cse_75
        y2_geom_cells_c1b = y2_geom_cells_c1b + -__cse_75
        det_geom_cells_c1b = det_geom_cells_c1b + -((y1_geom_cells_c1 - y2_geom_cells_c1) / __cse_72) * __oldb_0
        __oldb_0 = gx0b[c_geom_cells_c1, 2]
        gx0b[c_geom_cells_c1, 2] = 0.0
        __cse_76 = __cse_69 * __oldb_0
        y3_geom_cells_c1b = y3_geom_cells_c1b + __cse_76
        y1_geom_cells_c1b = y1_geom_cells_c1b + -__cse_76
        __cse_77 = y3_geom_cells_c1 - y1_geom_cells_c1
        det_geom_cells_c1b = det_geom_cells_c1b + -(__cse_77 / __cse_72) * __oldb_0
        __oldb_0 = gx0b[c_geom_cells_c1, 1]
        gx0b[c_geom_cells_c1, 1] = 0.0
        __cse_78 = __cse_69 * __oldb_0
        y2_geom_cells_c1b = y2_geom_cells_c1b + __cse_78
        y3_geom_cells_c1b = y3_geom_cells_c1b + -__cse_78
        det_geom_cells_c1b = det_geom_cells_c1b + -((y2_geom_cells_c1 - y3_geom_cells_c1) / __cse_72) * __oldb_0
        __oldb_0 = area0b[c_geom_cells_c1]
        area0b[c_geom_cells_c1] = 0.0
        det_geom_cells_c1b = det_geom_cells_c1b + 0.5__oldb_0
        det_geom_cells_c1 = pop!(det_geom_cells_c1_stack)
        __oldb_1 = det_geom_cells_c1b
        det_geom_cells_c1b = 0.0
        __cse_79 = __cse_77 * __oldb_1
        x2_geom_cells_c1b = x2_geom_cells_c1b + __cse_79
        x1_geom_cells_c1b = x1_geom_cells_c1b + -__cse_79
        __cse_80 = __cse_71 * __oldb_1
        y3_geom_cells_c1b = y3_geom_cells_c1b + __cse_80
        y1_geom_cells_c1b = y1_geom_cells_c1b + -__cse_80
        __cse_81 = -__oldb_1
        __cse_82 = (y2_geom_cells_c1 - y1_geom_cells_c1) * __cse_81
        x3_geom_cells_c1b = x3_geom_cells_c1b + __cse_82
        x1_geom_cells_c1b = x1_geom_cells_c1b + -__cse_82
        __cse_83 = (x3_geom_cells_c1 - x1_geom_cells_c1) * __cse_81
        y2_geom_cells_c1b = y2_geom_cells_c1b + __cse_83
        y1_geom_cells_c1b = y1_geom_cells_c1b + -__cse_83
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

function root_geometry(x0, y0, c2v0, area0, gx0, gy0, m0, kd0, x1, y1, c2v1, area1, gx1, gy1, m1, kd1, par1)
    __inl_geom_cells_1_4 = 128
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
    __inl_lumped_mass_2_3 = 128
    __inl_lumped_mass_2_4 = 85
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
    __inl_stiff_diag_3_5 = 128
    __inl_stiff_diag_3_6 = 85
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
    __inl_midpoints_4_4 = 297
    for i_midpoints_c4 = 1:__inl_midpoints_4_4
        p1_midpoints_c4 = par1[i_midpoints_c4, 1]
        p2_midpoints_c4 = par1[i_midpoints_c4, 2]
        x1[i_midpoints_c4] = 0.5 * (x0[p1_midpoints_c4] + x0[p2_midpoints_c4])
        y1[i_midpoints_c4] = 0.5 * (y0[p1_midpoints_c4] + y0[p2_midpoints_c4])
    end
    __inl_geom_cells_5_4 = 512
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
    __inl_lumped_mass_6_3 = 512
    __inl_lumped_mass_6_4 = 297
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
    __inl_stiff_diag_7_5 = 512
    __inl_stiff_diag_7_6 = 297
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
end
