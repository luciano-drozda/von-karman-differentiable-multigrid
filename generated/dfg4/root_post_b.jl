function initstacks_root_post_b()
    w_grad_apply_c1_stack = Vector{Float64}()
    px_grad_apply_c1_stack = Vector{Float64}()
    py_grad_apply_c1_stack = Vector{Float64}()
    return (w_grad_apply_c1_stack, px_grad_apply_c1_stack, py_grad_apply_c1_stack)
end

function root_post_b(prm, prmb, c2v3, area3, area3b, gx3, gx3b, gy3, gy3b, m3, m3b, lv3, vbx, vbxb, vby, vbyb, sx, sxb, sy, syb, phi, phib, dv, dvb, p, pb, unx, unxb, uny, unyb, pn, pnb, qx, qxb, qy, qyb, w_grad_apply_c1_stack, px_grad_apply_c1_stack, py_grad_apply_c1_stack)
    amp = 0.0
    bd0 = 0.0
    chi = 0.0
    dt = 0.0
    nu = 0.0
    px_grad_apply_c1 = 0.0
    py_grad_apply_c1 = 0.0
    w_grad_apply_c1 = 0.0
    ampb = 0.0
    bd0b = 0.0
    chib = 0.0
    dtb = 0.0
    nub = 0.0
    px_grad_apply_c1b = 0.0
    py_grad_apply_c1b = 0.0
    w_grad_apply_c1b = 0.0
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
    __inl_grad_apply_1_6 = 29056
    __inl_grad_apply_1_7 = 14904
    for i_grad_apply_c1 = 1:__inl_grad_apply_1_7
        qx[i_grad_apply_c1] = 0.0
        qy[i_grad_apply_c1] = 0.0
    end
    for c_grad_apply_c1 = 1:__inl_grad_apply_1_6
        n1_grad_apply_c1 = c2v3[c_grad_apply_c1, 1]
        n2_grad_apply_c1 = c2v3[c_grad_apply_c1, 2]
        n3_grad_apply_c1 = c2v3[c_grad_apply_c1, 3]
        push!(w_grad_apply_c1_stack, w_grad_apply_c1)
        w_grad_apply_c1 = area3[c_grad_apply_c1] / 3.0
        push!(px_grad_apply_c1_stack, px_grad_apply_c1)
        px_grad_apply_c1 = gx3[c_grad_apply_c1, 1] * phi[n1_grad_apply_c1] + gx3[c_grad_apply_c1, 2] * phi[n2_grad_apply_c1] + gx3[c_grad_apply_c1, 3] * phi[n3_grad_apply_c1]
        push!(py_grad_apply_c1_stack, py_grad_apply_c1)
        py_grad_apply_c1 = gy3[c_grad_apply_c1, 1] * phi[n1_grad_apply_c1] + gy3[c_grad_apply_c1, 2] * phi[n2_grad_apply_c1] + gy3[c_grad_apply_c1, 3] * phi[n3_grad_apply_c1]
        __cse_0 = w_grad_apply_c1 * px_grad_apply_c1
        qx[n1_grad_apply_c1] = qx[n1_grad_apply_c1] + __cse_0
        qx[n2_grad_apply_c1] = qx[n2_grad_apply_c1] + __cse_0
        qx[n3_grad_apply_c1] = qx[n3_grad_apply_c1] + __cse_0
        __cse_1 = w_grad_apply_c1 * py_grad_apply_c1
        qy[n1_grad_apply_c1] = qy[n1_grad_apply_c1] + __cse_1
        qy[n2_grad_apply_c1] = qy[n2_grad_apply_c1] + __cse_1
        qy[n3_grad_apply_c1] = qy[n3_grad_apply_c1] + __cse_1
    end
    for i4 = 1:14904
        __cse_2 = dt / bd0
        __cse_3 = m3[i4]
        unx[i4] = sx[i4] - (__cse_2 * qx[i4]) / __cse_3
        uny[i4] = sy[i4] - (__cse_2 * qy[i4]) / __cse_3
        pn[i4] = (p[i4] + phi[i4]) - (chi * nu * dv[i4]) / __cse_3
    end
    __inl_set_at_2_5 = 728
    for k_set_at_c2 = 1:__inl_set_at_2_5
        v_set_at_c2 = lv3[k_set_at_c2]
        unx[v_set_at_c2] = amp * vbx[k_set_at_c2]
    end
    __inl_set_at_3_5 = 728
    for k_set_at_c3 = 1:__inl_set_at_3_5
        v_set_at_c3 = lv3[k_set_at_c3]
        uny[v_set_at_c3] = amp * vby[k_set_at_c3]
    end
    push!(px_grad_apply_c1_stack, px_grad_apply_c1)
    push!(py_grad_apply_c1_stack, py_grad_apply_c1)
    push!(w_grad_apply_c1_stack, w_grad_apply_c1)
    px_grad_apply_c1 = pop!(px_grad_apply_c1_stack)
    py_grad_apply_c1 = pop!(py_grad_apply_c1_stack)
    w_grad_apply_c1 = pop!(w_grad_apply_c1_stack)
    __inl_grad_apply_1_6 = 29056
    __inl_grad_apply_1_7 = 14904
    __inl_set_at_2_5 = 728
    __inl_set_at_3_5 = 728
    for k_set_at_c3 = __inl_set_at_3_5:-1:1
        v_set_at_c3 = lv3[k_set_at_c3]
        __oldb_0 = unyb[v_set_at_c3]
        unyb[v_set_at_c3] = 0.0
        ampb = ampb + vby[k_set_at_c3] * __oldb_0
        vbyb[k_set_at_c3] = vbyb[k_set_at_c3] + amp * __oldb_0
    end
    for k_set_at_c2 = __inl_set_at_2_5:-1:1
        v_set_at_c2 = lv3[k_set_at_c2]
        __oldb_0 = unxb[v_set_at_c2]
        unxb[v_set_at_c2] = 0.0
        ampb = ampb + vbx[k_set_at_c2] * __oldb_0
        vbxb[k_set_at_c2] = vbxb[k_set_at_c2] + amp * __oldb_0
    end
    for i4 = 14904:-1:1
        __oldb_0 = pnb[i4]
        pnb[i4] = 0.0
        pb[i4] = pb[i4] + __oldb_0
        phib[i4] = phib[i4] + __oldb_0
        __cse_4 = dv[i4]
        __cse_5 = m3[i4]
        __cse_6 = 1.0 / __cse_5
        __cse_7 = -__oldb_0
        __cse_8 = __cse_6 * __cse_7
        chib = chib + (nu * __cse_4) * __cse_8
        nub = nub + (chi * __cse_4) * __cse_8
        dvb[i4] = dvb[i4] + (chi * nu) * __cse_8
        __cse_9 = __cse_5 ^ 2
        m3b[i4] = m3b[i4] + -((chi * nu * __cse_4) / __cse_9) * __cse_7
        __oldb_0 = unyb[i4]
        unyb[i4] = 0.0
        syb[i4] = syb[i4] + __oldb_0
        __cse_10 = 1.0 / bd0
        __cse_11 = qy[i4]
        __cse_12 = -__oldb_0
        __cse_13 = __cse_6 * __cse_12
        __cse_14 = __cse_11 * __cse_13
        dtb = dtb + __cse_10 * __cse_14
        __cse_15 = -(dt / bd0 ^ 2)
        bd0b = bd0b + __cse_15 * __cse_14
        __cse_16 = dt / bd0
        qyb[i4] = qyb[i4] + __cse_16 * __cse_13
        m3b[i4] = m3b[i4] + -((__cse_16 * __cse_11) / __cse_9) * __cse_12
        __oldb_0 = unxb[i4]
        unxb[i4] = 0.0
        sxb[i4] = sxb[i4] + __oldb_0
        __cse_17 = qx[i4]
        __cse_18 = -__oldb_0
        __cse_19 = __cse_6 * __cse_18
        __cse_20 = __cse_17 * __cse_19
        dtb = dtb + __cse_10 * __cse_20
        bd0b = bd0b + __cse_15 * __cse_20
        qxb[i4] = qxb[i4] + __cse_16 * __cse_19
        m3b[i4] = m3b[i4] + -((__cse_16 * __cse_17) / __cse_9) * __cse_18
    end
    for c_grad_apply_c1 = __inl_grad_apply_1_6:-1:1
        n1_grad_apply_c1 = c2v3[c_grad_apply_c1, 1]
        n2_grad_apply_c1 = c2v3[c_grad_apply_c1, 2]
        n3_grad_apply_c1 = c2v3[c_grad_apply_c1, 3]
        __cse_21 = qyb[n3_grad_apply_c1]
        w_grad_apply_c1b = w_grad_apply_c1b + py_grad_apply_c1 * __cse_21
        py_grad_apply_c1b = py_grad_apply_c1b + w_grad_apply_c1 * __cse_21
        __cse_22 = qyb[n2_grad_apply_c1]
        w_grad_apply_c1b = w_grad_apply_c1b + py_grad_apply_c1 * __cse_22
        py_grad_apply_c1b = py_grad_apply_c1b + w_grad_apply_c1 * __cse_22
        __cse_23 = qyb[n1_grad_apply_c1]
        w_grad_apply_c1b = w_grad_apply_c1b + py_grad_apply_c1 * __cse_23
        py_grad_apply_c1b = py_grad_apply_c1b + w_grad_apply_c1 * __cse_23
        __cse_24 = qxb[n3_grad_apply_c1]
        w_grad_apply_c1b = w_grad_apply_c1b + px_grad_apply_c1 * __cse_24
        px_grad_apply_c1b = px_grad_apply_c1b + w_grad_apply_c1 * __cse_24
        __cse_25 = qxb[n2_grad_apply_c1]
        w_grad_apply_c1b = w_grad_apply_c1b + px_grad_apply_c1 * __cse_25
        px_grad_apply_c1b = px_grad_apply_c1b + w_grad_apply_c1 * __cse_25
        __cse_26 = qxb[n1_grad_apply_c1]
        w_grad_apply_c1b = w_grad_apply_c1b + px_grad_apply_c1 * __cse_26
        px_grad_apply_c1b = px_grad_apply_c1b + w_grad_apply_c1 * __cse_26
        py_grad_apply_c1 = pop!(py_grad_apply_c1_stack)
        __oldb_1 = py_grad_apply_c1b
        py_grad_apply_c1b = 0.0
        __cse_27 = phi[n1_grad_apply_c1]
        gy3b[c_grad_apply_c1, 1] = gy3b[c_grad_apply_c1, 1] + __cse_27 * __oldb_1
        phib[n1_grad_apply_c1] = phib[n1_grad_apply_c1] + gy3[c_grad_apply_c1, 1] * __oldb_1
        __cse_28 = phi[n2_grad_apply_c1]
        gy3b[c_grad_apply_c1, 2] = gy3b[c_grad_apply_c1, 2] + __cse_28 * __oldb_1
        phib[n2_grad_apply_c1] = phib[n2_grad_apply_c1] + gy3[c_grad_apply_c1, 2] * __oldb_1
        __cse_29 = phi[n3_grad_apply_c1]
        gy3b[c_grad_apply_c1, 3] = gy3b[c_grad_apply_c1, 3] + __cse_29 * __oldb_1
        phib[n3_grad_apply_c1] = phib[n3_grad_apply_c1] + gy3[c_grad_apply_c1, 3] * __oldb_1
        px_grad_apply_c1 = pop!(px_grad_apply_c1_stack)
        __oldb_1 = px_grad_apply_c1b
        px_grad_apply_c1b = 0.0
        gx3b[c_grad_apply_c1, 1] = gx3b[c_grad_apply_c1, 1] + __cse_27 * __oldb_1
        phib[n1_grad_apply_c1] = phib[n1_grad_apply_c1] + gx3[c_grad_apply_c1, 1] * __oldb_1
        gx3b[c_grad_apply_c1, 2] = gx3b[c_grad_apply_c1, 2] + __cse_28 * __oldb_1
        phib[n2_grad_apply_c1] = phib[n2_grad_apply_c1] + gx3[c_grad_apply_c1, 2] * __oldb_1
        gx3b[c_grad_apply_c1, 3] = gx3b[c_grad_apply_c1, 3] + __cse_29 * __oldb_1
        phib[n3_grad_apply_c1] = phib[n3_grad_apply_c1] + gx3[c_grad_apply_c1, 3] * __oldb_1
        w_grad_apply_c1 = pop!(w_grad_apply_c1_stack)
        __oldb_1 = w_grad_apply_c1b
        w_grad_apply_c1b = 0.0
        area3b[c_grad_apply_c1] = area3b[c_grad_apply_c1] + 0.3333333333333333__oldb_1
    end
    for i_grad_apply_c1 = __inl_grad_apply_1_7:-1:1
        qyb[i_grad_apply_c1] = 0.0
        qxb[i_grad_apply_c1] = 0.0
    end
    epsvb = 0.0
    cstabb = 0.0
    __oldb_0 = chib
    chib = 0.0
    prmb[9] = prmb[9] + __oldb_0
    __oldb_0 = ampb
    ampb = 0.0
    prmb[8] = prmb[8] + __oldb_0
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
    __oldb_0 = nub
    nub = 0.0
    prmb[1] = prmb[1] + __oldb_0
    return nothing
end

function root_post(prm, c2v3, area3, gx3, gy3, m3, lv3, vbx, vby, sx, sy, phi, dv, p, unx, uny, pn, qx, qy)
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
    __inl_grad_apply_1_6 = 29056
    __inl_grad_apply_1_7 = 14904
    for i_grad_apply_c1 = 1:__inl_grad_apply_1_7
        qx[i_grad_apply_c1] = 0.0
        qy[i_grad_apply_c1] = 0.0
    end
    for c_grad_apply_c1 = 1:__inl_grad_apply_1_6
        n1_grad_apply_c1 = c2v3[c_grad_apply_c1, 1]
        n2_grad_apply_c1 = c2v3[c_grad_apply_c1, 2]
        n3_grad_apply_c1 = c2v3[c_grad_apply_c1, 3]
        w_grad_apply_c1 = area3[c_grad_apply_c1] / 3.0
        px_grad_apply_c1 = gx3[c_grad_apply_c1, 1] * phi[n1_grad_apply_c1] + gx3[c_grad_apply_c1, 2] * phi[n2_grad_apply_c1] + gx3[c_grad_apply_c1, 3] * phi[n3_grad_apply_c1]
        py_grad_apply_c1 = gy3[c_grad_apply_c1, 1] * phi[n1_grad_apply_c1] + gy3[c_grad_apply_c1, 2] * phi[n2_grad_apply_c1] + gy3[c_grad_apply_c1, 3] * phi[n3_grad_apply_c1]
        qx[n1_grad_apply_c1] = qx[n1_grad_apply_c1] + w_grad_apply_c1 * px_grad_apply_c1
        qx[n2_grad_apply_c1] = qx[n2_grad_apply_c1] + w_grad_apply_c1 * px_grad_apply_c1
        qx[n3_grad_apply_c1] = qx[n3_grad_apply_c1] + w_grad_apply_c1 * px_grad_apply_c1
        qy[n1_grad_apply_c1] = qy[n1_grad_apply_c1] + w_grad_apply_c1 * py_grad_apply_c1
        qy[n2_grad_apply_c1] = qy[n2_grad_apply_c1] + w_grad_apply_c1 * py_grad_apply_c1
        qy[n3_grad_apply_c1] = qy[n3_grad_apply_c1] + w_grad_apply_c1 * py_grad_apply_c1
    end
    for i4 = 1:14904
        unx[i4] = sx[i4] - ((dt / bd0) * qx[i4]) / m3[i4]
        uny[i4] = sy[i4] - ((dt / bd0) * qy[i4]) / m3[i4]
        pn[i4] = (p[i4] + phi[i4]) - (chi * nu * dv[i4]) / m3[i4]
    end
    __inl_set_at_2_5 = 728
    for k_set_at_c2 = 1:__inl_set_at_2_5
        v_set_at_c2 = lv3[k_set_at_c2]
        unx[v_set_at_c2] = amp * vbx[k_set_at_c2]
    end
    __inl_set_at_3_5 = 728
    for k_set_at_c3 = 1:__inl_set_at_3_5
        v_set_at_c3 = lv3[k_set_at_c3]
        uny[v_set_at_c3] = amp * vby[k_set_at_c3]
    end
end
