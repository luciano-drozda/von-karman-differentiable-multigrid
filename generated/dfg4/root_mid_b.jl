function initstacks_root_mid_b()
    w_div_apply_c1_stack = Vector{Float64}()
    d_div_apply_c1_stack = Vector{Float64}()
    return (w_div_apply_c1_stack, d_div_apply_c1_stack)
end

function root_mid_b(prm, prmb, c2v3, area3, area3b, gx3, gx3b, gy3, gy3b, sx, sxb, sy, syb, dv, dvb, fp, fpb, phi, phib, w_div_apply_c1_stack, d_div_apply_c1_stack)
    bd0 = 0.0
    d_div_apply_c1 = 0.0
    dt = 0.0
    w_div_apply_c1 = 0.0
    bd0b = 0.0
    d_div_apply_c1b = 0.0
    dtb = 0.0
    w_div_apply_c1b = 0.0
    nu = prm[1]
    dt = prm[2]
    bd0 = prm[3]
    bd1 = prm[4]
    bd2 = prm[5]
    ex1 = prm[6]
    ex2 = prm[7]
    amp = prm[8]
    chi = prm[9]
    cstab = prm[10]
    epsv = prm[11]
    __inl_div_apply_1_7 = 29056
    __inl_div_apply_1_8 = 14904
    for i_div_apply_c1 = 1:__inl_div_apply_1_8
        dv[i_div_apply_c1] = 0.0
    end
    for c_div_apply_c1 = 1:__inl_div_apply_1_7
        n1_div_apply_c1 = c2v3[c_div_apply_c1, 1]
        n2_div_apply_c1 = c2v3[c_div_apply_c1, 2]
        n3_div_apply_c1 = c2v3[c_div_apply_c1, 3]
        push!(w_div_apply_c1_stack, w_div_apply_c1)
        w_div_apply_c1 = area3[c_div_apply_c1] / 3.0
        push!(d_div_apply_c1_stack, d_div_apply_c1)
        d_div_apply_c1 = gx3[c_div_apply_c1, 1] * sx[n1_div_apply_c1] + gx3[c_div_apply_c1, 2] * sx[n2_div_apply_c1] + gx3[c_div_apply_c1, 3] * sx[n3_div_apply_c1] + gy3[c_div_apply_c1, 1] * sy[n1_div_apply_c1] + gy3[c_div_apply_c1, 2] * sy[n2_div_apply_c1] + gy3[c_div_apply_c1, 3] * sy[n3_div_apply_c1]
        __cse_0 = w_div_apply_c1 * d_div_apply_c1
        dv[n1_div_apply_c1] = dv[n1_div_apply_c1] + __cse_0
        dv[n2_div_apply_c1] = dv[n2_div_apply_c1] + __cse_0
        dv[n3_div_apply_c1] = dv[n3_div_apply_c1] + __cse_0
    end
    for i3 = 1:14904
        fp[i3] = (-bd0 / dt) * dv[i3]
        phi[i3] = 0.0
    end
    push!(d_div_apply_c1_stack, d_div_apply_c1)
    push!(w_div_apply_c1_stack, w_div_apply_c1)
    d_div_apply_c1 = pop!(d_div_apply_c1_stack)
    w_div_apply_c1 = pop!(w_div_apply_c1_stack)
    __inl_div_apply_1_7 = 29056
    __inl_div_apply_1_8 = 14904
    for i3 = 14904:-1:1
        phib[i3] = 0.0
        __oldb_0 = fpb[i3]
        fpb[i3] = 0.0
        __cse_1 = dv[i3] * __oldb_0
        bd0b = bd0b + -((1.0 / dt) * __cse_1)
        __cse_2 = -bd0
        dtb = dtb + -(__cse_2 / dt ^ 2) * __cse_1
        dvb[i3] = dvb[i3] + (__cse_2 / dt) * __oldb_0
    end
    for c_div_apply_c1 = __inl_div_apply_1_7:-1:1
        n1_div_apply_c1 = c2v3[c_div_apply_c1, 1]
        n2_div_apply_c1 = c2v3[c_div_apply_c1, 2]
        n3_div_apply_c1 = c2v3[c_div_apply_c1, 3]
        __cse_3 = dvb[n3_div_apply_c1]
        w_div_apply_c1b = w_div_apply_c1b + d_div_apply_c1 * __cse_3
        d_div_apply_c1b = d_div_apply_c1b + w_div_apply_c1 * __cse_3
        __cse_4 = dvb[n2_div_apply_c1]
        w_div_apply_c1b = w_div_apply_c1b + d_div_apply_c1 * __cse_4
        d_div_apply_c1b = d_div_apply_c1b + w_div_apply_c1 * __cse_4
        __cse_5 = dvb[n1_div_apply_c1]
        w_div_apply_c1b = w_div_apply_c1b + d_div_apply_c1 * __cse_5
        d_div_apply_c1b = d_div_apply_c1b + w_div_apply_c1 * __cse_5
        d_div_apply_c1 = pop!(d_div_apply_c1_stack)
        __oldb_1 = d_div_apply_c1b
        d_div_apply_c1b = 0.0
        gx3b[c_div_apply_c1, 1] = gx3b[c_div_apply_c1, 1] + sx[n1_div_apply_c1] * __oldb_1
        sxb[n1_div_apply_c1] = sxb[n1_div_apply_c1] + gx3[c_div_apply_c1, 1] * __oldb_1
        gx3b[c_div_apply_c1, 2] = gx3b[c_div_apply_c1, 2] + sx[n2_div_apply_c1] * __oldb_1
        sxb[n2_div_apply_c1] = sxb[n2_div_apply_c1] + gx3[c_div_apply_c1, 2] * __oldb_1
        gx3b[c_div_apply_c1, 3] = gx3b[c_div_apply_c1, 3] + sx[n3_div_apply_c1] * __oldb_1
        sxb[n3_div_apply_c1] = sxb[n3_div_apply_c1] + gx3[c_div_apply_c1, 3] * __oldb_1
        gy3b[c_div_apply_c1, 1] = gy3b[c_div_apply_c1, 1] + sy[n1_div_apply_c1] * __oldb_1
        syb[n1_div_apply_c1] = syb[n1_div_apply_c1] + gy3[c_div_apply_c1, 1] * __oldb_1
        gy3b[c_div_apply_c1, 2] = gy3b[c_div_apply_c1, 2] + sy[n2_div_apply_c1] * __oldb_1
        syb[n2_div_apply_c1] = syb[n2_div_apply_c1] + gy3[c_div_apply_c1, 2] * __oldb_1
        gy3b[c_div_apply_c1, 3] = gy3b[c_div_apply_c1, 3] + sy[n3_div_apply_c1] * __oldb_1
        syb[n3_div_apply_c1] = syb[n3_div_apply_c1] + gy3[c_div_apply_c1, 3] * __oldb_1
        w_div_apply_c1 = pop!(w_div_apply_c1_stack)
        __oldb_1 = w_div_apply_c1b
        w_div_apply_c1b = 0.0
        area3b[c_div_apply_c1] = area3b[c_div_apply_c1] + 0.3333333333333333__oldb_1
    end
    for i_div_apply_c1 = __inl_div_apply_1_8:-1:1
        dvb[i_div_apply_c1] = 0.0
    end
    epsvb = 0.0
    cstabb = 0.0
    chib = 0.0
    ampb = 0.0
    ex2b = 0.0
    ex1b = 0.0
    bd2b = 0.0
    bd1b = 0.0
    __oldb_0 = bd0b
    bd0b = 0.0
    prmb[3] = prmb[3] + __oldb_0
    __oldb_0 = dtb
    dtb = 0.0
    prmb[2] = prmb[2] + __oldb_0
    nub = 0.0
    return nothing
end

function root_mid(prm, c2v3, area3, gx3, gy3, sx, sy, dv, fp, phi)
    nu = prm[1]
    dt = prm[2]
    bd0 = prm[3]
    bd1 = prm[4]
    bd2 = prm[5]
    ex1 = prm[6]
    ex2 = prm[7]
    amp = prm[8]
    chi = prm[9]
    cstab = prm[10]
    epsv = prm[11]
    __inl_div_apply_1_7 = 29056
    __inl_div_apply_1_8 = 14904
    for i_div_apply_c1 = 1:__inl_div_apply_1_8
        dv[i_div_apply_c1] = 0.0
    end
    for c_div_apply_c1 = 1:__inl_div_apply_1_7
        n1_div_apply_c1 = c2v3[c_div_apply_c1, 1]
        n2_div_apply_c1 = c2v3[c_div_apply_c1, 2]
        n3_div_apply_c1 = c2v3[c_div_apply_c1, 3]
        w_div_apply_c1 = area3[c_div_apply_c1] / 3.0
        d_div_apply_c1 = gx3[c_div_apply_c1, 1] * sx[n1_div_apply_c1] + gx3[c_div_apply_c1, 2] * sx[n2_div_apply_c1] + gx3[c_div_apply_c1, 3] * sx[n3_div_apply_c1] + gy3[c_div_apply_c1, 1] * sy[n1_div_apply_c1] + gy3[c_div_apply_c1, 2] * sy[n2_div_apply_c1] + gy3[c_div_apply_c1, 3] * sy[n3_div_apply_c1]
        dv[n1_div_apply_c1] = dv[n1_div_apply_c1] + w_div_apply_c1 * d_div_apply_c1
        dv[n2_div_apply_c1] = dv[n2_div_apply_c1] + w_div_apply_c1 * d_div_apply_c1
        dv[n3_div_apply_c1] = dv[n3_div_apply_c1] + w_div_apply_c1 * d_div_apply_c1
    end
    for i3 = 1:14904
        fp[i3] = (-bd0 / dt) * dv[i3]
        phi[i3] = 0.0
    end
end
