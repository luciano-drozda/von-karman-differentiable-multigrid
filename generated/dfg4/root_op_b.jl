function initstacks_root_op_b()
    ux_helm_apply_c1_stack = Vector{Float64}()
    uy_helm_apply_c1_stack = Vector{Float64}()
    w_helm_apply_c1_stack = Vector{Float64}()
    return (ux_helm_apply_c1_stack, uy_helm_apply_c1_stack, w_helm_apply_c1_stack)
end

function root_op_b(ab, abb, u, ub, c2v3, area3, area3b, gx3, gx3b, gy3, gy3b, m3, m3b, out, outb, ux_helm_apply_c1_stack, uy_helm_apply_c1_stack, w_helm_apply_c1_stack)
    __inl_helm_apply_1_1 = 0.0
    __inl_helm_apply_1_2 = 0.0
    ux_helm_apply_c1 = 0.0
    uy_helm_apply_c1 = 0.0
    w_helm_apply_c1 = 0.0
    __inl_helm_apply_1_1b = 0.0
    __inl_helm_apply_1_2b = 0.0
    ux_helm_apply_c1b = 0.0
    uy_helm_apply_c1b = 0.0
    w_helm_apply_c1b = 0.0
    __inl_helm_apply_1_1 = ab[1]
    __inl_helm_apply_1_2 = ab[2]
    __inl_helm_apply_1_9 = 29056
    __inl_helm_apply_1_10 = 14904
    for i_helm_apply_c1 = 1:__inl_helm_apply_1_10
        out[i_helm_apply_c1] = __inl_helm_apply_1_1 * m3[i_helm_apply_c1] * u[i_helm_apply_c1]
    end
    for c_helm_apply_c1 = 1:__inl_helm_apply_1_9
        n1_helm_apply_c1 = c2v3[c_helm_apply_c1, 1]
        n2_helm_apply_c1 = c2v3[c_helm_apply_c1, 2]
        n3_helm_apply_c1 = c2v3[c_helm_apply_c1, 3]
        push!(ux_helm_apply_c1_stack, ux_helm_apply_c1)
        ux_helm_apply_c1 = gx3[c_helm_apply_c1, 1] * u[n1_helm_apply_c1] + gx3[c_helm_apply_c1, 2] * u[n2_helm_apply_c1] + gx3[c_helm_apply_c1, 3] * u[n3_helm_apply_c1]
        push!(uy_helm_apply_c1_stack, uy_helm_apply_c1)
        uy_helm_apply_c1 = gy3[c_helm_apply_c1, 1] * u[n1_helm_apply_c1] + gy3[c_helm_apply_c1, 2] * u[n2_helm_apply_c1] + gy3[c_helm_apply_c1, 3] * u[n3_helm_apply_c1]
        push!(w_helm_apply_c1_stack, w_helm_apply_c1)
        w_helm_apply_c1 = __inl_helm_apply_1_2 * area3[c_helm_apply_c1]
        out[n1_helm_apply_c1] = out[n1_helm_apply_c1] + w_helm_apply_c1 * (gx3[c_helm_apply_c1, 1] * ux_helm_apply_c1 + gy3[c_helm_apply_c1, 1] * uy_helm_apply_c1)
        out[n2_helm_apply_c1] = out[n2_helm_apply_c1] + w_helm_apply_c1 * (gx3[c_helm_apply_c1, 2] * ux_helm_apply_c1 + gy3[c_helm_apply_c1, 2] * uy_helm_apply_c1)
        out[n3_helm_apply_c1] = out[n3_helm_apply_c1] + w_helm_apply_c1 * (gx3[c_helm_apply_c1, 3] * ux_helm_apply_c1 + gy3[c_helm_apply_c1, 3] * uy_helm_apply_c1)
    end
    push!(ux_helm_apply_c1_stack, ux_helm_apply_c1)
    push!(uy_helm_apply_c1_stack, uy_helm_apply_c1)
    push!(w_helm_apply_c1_stack, w_helm_apply_c1)
    ux_helm_apply_c1 = pop!(ux_helm_apply_c1_stack)
    uy_helm_apply_c1 = pop!(uy_helm_apply_c1_stack)
    w_helm_apply_c1 = pop!(w_helm_apply_c1_stack)
    __inl_helm_apply_1_9 = 29056
    __inl_helm_apply_1_10 = 14904
    for c_helm_apply_c1 = __inl_helm_apply_1_9:-1:1
        n1_helm_apply_c1 = c2v3[c_helm_apply_c1, 1]
        n2_helm_apply_c1 = c2v3[c_helm_apply_c1, 2]
        n3_helm_apply_c1 = c2v3[c_helm_apply_c1, 3]
        __cse_0 = gx3[c_helm_apply_c1, 3]
        __cse_1 = gy3[c_helm_apply_c1, 3]
        __cse_2 = outb[n3_helm_apply_c1]
        w_helm_apply_c1b = w_helm_apply_c1b + (__cse_0 * ux_helm_apply_c1 + __cse_1 * uy_helm_apply_c1) * __cse_2
        __cse_3 = w_helm_apply_c1 * __cse_2
        gx3b[c_helm_apply_c1, 3] = gx3b[c_helm_apply_c1, 3] + ux_helm_apply_c1 * __cse_3
        ux_helm_apply_c1b = ux_helm_apply_c1b + __cse_0 * __cse_3
        gy3b[c_helm_apply_c1, 3] = gy3b[c_helm_apply_c1, 3] + uy_helm_apply_c1 * __cse_3
        uy_helm_apply_c1b = uy_helm_apply_c1b + __cse_1 * __cse_3
        __cse_4 = gx3[c_helm_apply_c1, 2]
        __cse_5 = gy3[c_helm_apply_c1, 2]
        __cse_6 = outb[n2_helm_apply_c1]
        w_helm_apply_c1b = w_helm_apply_c1b + (__cse_4 * ux_helm_apply_c1 + __cse_5 * uy_helm_apply_c1) * __cse_6
        __cse_7 = w_helm_apply_c1 * __cse_6
        gx3b[c_helm_apply_c1, 2] = gx3b[c_helm_apply_c1, 2] + ux_helm_apply_c1 * __cse_7
        ux_helm_apply_c1b = ux_helm_apply_c1b + __cse_4 * __cse_7
        gy3b[c_helm_apply_c1, 2] = gy3b[c_helm_apply_c1, 2] + uy_helm_apply_c1 * __cse_7
        uy_helm_apply_c1b = uy_helm_apply_c1b + __cse_5 * __cse_7
        __cse_8 = gx3[c_helm_apply_c1, 1]
        __cse_9 = gy3[c_helm_apply_c1, 1]
        __cse_10 = outb[n1_helm_apply_c1]
        w_helm_apply_c1b = w_helm_apply_c1b + (__cse_8 * ux_helm_apply_c1 + __cse_9 * uy_helm_apply_c1) * __cse_10
        __cse_11 = w_helm_apply_c1 * __cse_10
        gx3b[c_helm_apply_c1, 1] = gx3b[c_helm_apply_c1, 1] + ux_helm_apply_c1 * __cse_11
        ux_helm_apply_c1b = ux_helm_apply_c1b + __cse_8 * __cse_11
        gy3b[c_helm_apply_c1, 1] = gy3b[c_helm_apply_c1, 1] + uy_helm_apply_c1 * __cse_11
        uy_helm_apply_c1b = uy_helm_apply_c1b + __cse_9 * __cse_11
        w_helm_apply_c1 = pop!(w_helm_apply_c1_stack)
        __oldb_1 = w_helm_apply_c1b
        w_helm_apply_c1b = 0.0
        __inl_helm_apply_1_2b = __inl_helm_apply_1_2b + area3[c_helm_apply_c1] * __oldb_1
        area3b[c_helm_apply_c1] = area3b[c_helm_apply_c1] + __inl_helm_apply_1_2 * __oldb_1
        uy_helm_apply_c1 = pop!(uy_helm_apply_c1_stack)
        __oldb_1 = uy_helm_apply_c1b
        uy_helm_apply_c1b = 0.0
        __cse_12 = u[n1_helm_apply_c1]
        gy3b[c_helm_apply_c1, 1] = gy3b[c_helm_apply_c1, 1] + __cse_12 * __oldb_1
        ub[n1_helm_apply_c1] = ub[n1_helm_apply_c1] + __cse_9 * __oldb_1
        __cse_13 = u[n2_helm_apply_c1]
        gy3b[c_helm_apply_c1, 2] = gy3b[c_helm_apply_c1, 2] + __cse_13 * __oldb_1
        ub[n2_helm_apply_c1] = ub[n2_helm_apply_c1] + __cse_5 * __oldb_1
        __cse_14 = u[n3_helm_apply_c1]
        gy3b[c_helm_apply_c1, 3] = gy3b[c_helm_apply_c1, 3] + __cse_14 * __oldb_1
        ub[n3_helm_apply_c1] = ub[n3_helm_apply_c1] + __cse_1 * __oldb_1
        ux_helm_apply_c1 = pop!(ux_helm_apply_c1_stack)
        __oldb_1 = ux_helm_apply_c1b
        ux_helm_apply_c1b = 0.0
        gx3b[c_helm_apply_c1, 1] = gx3b[c_helm_apply_c1, 1] + __cse_12 * __oldb_1
        ub[n1_helm_apply_c1] = ub[n1_helm_apply_c1] + __cse_8 * __oldb_1
        gx3b[c_helm_apply_c1, 2] = gx3b[c_helm_apply_c1, 2] + __cse_13 * __oldb_1
        ub[n2_helm_apply_c1] = ub[n2_helm_apply_c1] + __cse_4 * __oldb_1
        gx3b[c_helm_apply_c1, 3] = gx3b[c_helm_apply_c1, 3] + __cse_14 * __oldb_1
        ub[n3_helm_apply_c1] = ub[n3_helm_apply_c1] + __cse_0 * __oldb_1
    end
    for i_helm_apply_c1 = __inl_helm_apply_1_10:-1:1
        __oldb_0 = outb[i_helm_apply_c1]
        outb[i_helm_apply_c1] = 0.0
        __cse_15 = m3[i_helm_apply_c1]
        __cse_16 = u[i_helm_apply_c1]
        __inl_helm_apply_1_1b = __inl_helm_apply_1_1b + (__cse_15 * __cse_16) * __oldb_0
        m3b[i_helm_apply_c1] = m3b[i_helm_apply_c1] + (__inl_helm_apply_1_1 * __cse_16) * __oldb_0
        ub[i_helm_apply_c1] = ub[i_helm_apply_c1] + (__inl_helm_apply_1_1 * __cse_15) * __oldb_0
    end
    __oldb_0 = __inl_helm_apply_1_2b
    __inl_helm_apply_1_2b = 0.0
    abb[2] = abb[2] + __oldb_0
    __oldb_0 = __inl_helm_apply_1_1b
    __inl_helm_apply_1_1b = 0.0
    abb[1] = abb[1] + __oldb_0
    return nothing
end

function root_op(ab, u, c2v3, area3, gx3, gy3, m3, out)
    __inl_helm_apply_1_1 = ab[1]
    __inl_helm_apply_1_2 = ab[2]
    __inl_helm_apply_1_9 = 29056
    __inl_helm_apply_1_10 = 14904
    for i_helm_apply_c1 = 1:__inl_helm_apply_1_10
        out[i_helm_apply_c1] = __inl_helm_apply_1_1 * m3[i_helm_apply_c1] * u[i_helm_apply_c1]
    end
    for c_helm_apply_c1 = 1:__inl_helm_apply_1_9
        n1_helm_apply_c1 = c2v3[c_helm_apply_c1, 1]
        n2_helm_apply_c1 = c2v3[c_helm_apply_c1, 2]
        n3_helm_apply_c1 = c2v3[c_helm_apply_c1, 3]
        ux_helm_apply_c1 = gx3[c_helm_apply_c1, 1] * u[n1_helm_apply_c1] + gx3[c_helm_apply_c1, 2] * u[n2_helm_apply_c1] + gx3[c_helm_apply_c1, 3] * u[n3_helm_apply_c1]
        uy_helm_apply_c1 = gy3[c_helm_apply_c1, 1] * u[n1_helm_apply_c1] + gy3[c_helm_apply_c1, 2] * u[n2_helm_apply_c1] + gy3[c_helm_apply_c1, 3] * u[n3_helm_apply_c1]
        w_helm_apply_c1 = __inl_helm_apply_1_2 * area3[c_helm_apply_c1]
        out[n1_helm_apply_c1] = out[n1_helm_apply_c1] + w_helm_apply_c1 * (gx3[c_helm_apply_c1, 1] * ux_helm_apply_c1 + gy3[c_helm_apply_c1, 1] * uy_helm_apply_c1)
        out[n2_helm_apply_c1] = out[n2_helm_apply_c1] + w_helm_apply_c1 * (gx3[c_helm_apply_c1, 2] * ux_helm_apply_c1 + gy3[c_helm_apply_c1, 2] * uy_helm_apply_c1)
        out[n3_helm_apply_c1] = out[n3_helm_apply_c1] + w_helm_apply_c1 * (gx3[c_helm_apply_c1, 3] * ux_helm_apply_c1 + gy3[c_helm_apply_c1, 3] * uy_helm_apply_c1)
    end
end
