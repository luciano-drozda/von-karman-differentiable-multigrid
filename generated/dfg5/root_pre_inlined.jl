function root_pre(prm, c2v4, area4, gx4, gy4, m4, lv4, vbx, vby, ux, uy, p, uxo, uyo, fx, fy, sx, sy, wx, wy, cvx, cvy, gpx, gpy)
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
    for i1 = 1:58864
        wx[i1] = ex1 * ux[i1] + ex2 * uxo[i1]
        wy[i1] = ex1 * uy[i1] + ex2 * uyo[i1]
    end
    __inl_conv_apply_1_11 = 116224
    __inl_conv_apply_1_12 = 58864
    for i_conv_apply_c1 = 1:__inl_conv_apply_1_12
        cvx[i_conv_apply_c1] = 0.0
        cvy[i_conv_apply_c1] = 0.0
    end
    for c_conv_apply_c1 = 1:__inl_conv_apply_1_11
        n1_conv_apply_c1 = c2v4[c_conv_apply_c1, 1]
        n2_conv_apply_c1 = c2v4[c_conv_apply_c1, 2]
        n3_conv_apply_c1 = c2v4[c_conv_apply_c1, 3]
        a_conv_apply_c1 = area4[c_conv_apply_c1]
        wcx_conv_apply_c1 = (wx[n1_conv_apply_c1] + wx[n2_conv_apply_c1] + wx[n3_conv_apply_c1]) / 3.0
        wcy_conv_apply_c1 = (wy[n1_conv_apply_c1] + wy[n2_conv_apply_c1] + wy[n3_conv_apply_c1]) / 3.0
        divw_conv_apply_c1 = gx4[c_conv_apply_c1, 1] * wx[n1_conv_apply_c1] + gx4[c_conv_apply_c1, 2] * wx[n2_conv_apply_c1] + gx4[c_conv_apply_c1, 3] * wx[n3_conv_apply_c1] + gy4[c_conv_apply_c1, 1] * wy[n1_conv_apply_c1] + gy4[c_conv_apply_c1, 2] * wy[n2_conv_apply_c1] + gy4[c_conv_apply_c1, 3] * wy[n3_conv_apply_c1]
        uxx_conv_apply_c1 = gx4[c_conv_apply_c1, 1] * ux[n1_conv_apply_c1] + gx4[c_conv_apply_c1, 2] * ux[n2_conv_apply_c1] + gx4[c_conv_apply_c1, 3] * ux[n3_conv_apply_c1]
        uxy_conv_apply_c1 = gy4[c_conv_apply_c1, 1] * ux[n1_conv_apply_c1] + gy4[c_conv_apply_c1, 2] * ux[n2_conv_apply_c1] + gy4[c_conv_apply_c1, 3] * ux[n3_conv_apply_c1]
        uyx_conv_apply_c1 = gx4[c_conv_apply_c1, 1] * uy[n1_conv_apply_c1] + gx4[c_conv_apply_c1, 2] * uy[n2_conv_apply_c1] + gx4[c_conv_apply_c1, 3] * uy[n3_conv_apply_c1]
        uyy_conv_apply_c1 = gy4[c_conv_apply_c1, 1] * uy[n1_conv_apply_c1] + gy4[c_conv_apply_c1, 2] * uy[n2_conv_apply_c1] + gy4[c_conv_apply_c1, 3] * uy[n3_conv_apply_c1]
        ucx_conv_apply_c1 = (ux[n1_conv_apply_c1] + ux[n2_conv_apply_c1] + ux[n3_conv_apply_c1]) / 3.0
        ucy_conv_apply_c1 = (uy[n1_conv_apply_c1] + uy[n2_conv_apply_c1] + uy[n3_conv_apply_c1]) / 3.0
        adx_conv_apply_c1 = wcx_conv_apply_c1 * uxx_conv_apply_c1 + wcy_conv_apply_c1 * uxy_conv_apply_c1
        ady_conv_apply_c1 = wcx_conv_apply_c1 * uyx_conv_apply_c1 + wcy_conv_apply_c1 * uyy_conv_apply_c1
        tx_conv_apply_c1 = (a_conv_apply_c1 / 3.0) * (adx_conv_apply_c1 + 0.5 * divw_conv_apply_c1 * ucx_conv_apply_c1)
        ty_conv_apply_c1 = (a_conv_apply_c1 / 3.0) * (ady_conv_apply_c1 + 0.5 * divw_conv_apply_c1 * ucy_conv_apply_c1)
        tau_conv_apply_c1 = (cstab * sqrt(2.0a_conv_apply_c1)) / sqrt(wcx_conv_apply_c1 * wcx_conv_apply_c1 + wcy_conv_apply_c1 * wcy_conv_apply_c1 + epsv)
        sx_conv_apply_c1 = tau_conv_apply_c1 * a_conv_apply_c1 * adx_conv_apply_c1
        sy_conv_apply_c1 = tau_conv_apply_c1 * a_conv_apply_c1 * ady_conv_apply_c1
        cvx[n1_conv_apply_c1] = cvx[n1_conv_apply_c1] + tx_conv_apply_c1 + sx_conv_apply_c1 * (wcx_conv_apply_c1 * gx4[c_conv_apply_c1, 1] + wcy_conv_apply_c1 * gy4[c_conv_apply_c1, 1])
        cvx[n2_conv_apply_c1] = cvx[n2_conv_apply_c1] + tx_conv_apply_c1 + sx_conv_apply_c1 * (wcx_conv_apply_c1 * gx4[c_conv_apply_c1, 2] + wcy_conv_apply_c1 * gy4[c_conv_apply_c1, 2])
        cvx[n3_conv_apply_c1] = cvx[n3_conv_apply_c1] + tx_conv_apply_c1 + sx_conv_apply_c1 * (wcx_conv_apply_c1 * gx4[c_conv_apply_c1, 3] + wcy_conv_apply_c1 * gy4[c_conv_apply_c1, 3])
        cvy[n1_conv_apply_c1] = cvy[n1_conv_apply_c1] + ty_conv_apply_c1 + sy_conv_apply_c1 * (wcx_conv_apply_c1 * gx4[c_conv_apply_c1, 1] + wcy_conv_apply_c1 * gy4[c_conv_apply_c1, 1])
        cvy[n2_conv_apply_c1] = cvy[n2_conv_apply_c1] + ty_conv_apply_c1 + sy_conv_apply_c1 * (wcx_conv_apply_c1 * gx4[c_conv_apply_c1, 2] + wcy_conv_apply_c1 * gy4[c_conv_apply_c1, 2])
        cvy[n3_conv_apply_c1] = cvy[n3_conv_apply_c1] + ty_conv_apply_c1 + sy_conv_apply_c1 * (wcx_conv_apply_c1 * gx4[c_conv_apply_c1, 3] + wcy_conv_apply_c1 * gy4[c_conv_apply_c1, 3])
    end
    __inl_grad_apply_2_6 = 116224
    __inl_grad_apply_2_7 = 58864
    for i_grad_apply_c2 = 1:__inl_grad_apply_2_7
        gpx[i_grad_apply_c2] = 0.0
        gpy[i_grad_apply_c2] = 0.0
    end
    for c_grad_apply_c2 = 1:__inl_grad_apply_2_6
        n1_grad_apply_c2 = c2v4[c_grad_apply_c2, 1]
        n2_grad_apply_c2 = c2v4[c_grad_apply_c2, 2]
        n3_grad_apply_c2 = c2v4[c_grad_apply_c2, 3]
        w_grad_apply_c2 = area4[c_grad_apply_c2] / 3.0
        px_grad_apply_c2 = gx4[c_grad_apply_c2, 1] * p[n1_grad_apply_c2] + gx4[c_grad_apply_c2, 2] * p[n2_grad_apply_c2] + gx4[c_grad_apply_c2, 3] * p[n3_grad_apply_c2]
        py_grad_apply_c2 = gy4[c_grad_apply_c2, 1] * p[n1_grad_apply_c2] + gy4[c_grad_apply_c2, 2] * p[n2_grad_apply_c2] + gy4[c_grad_apply_c2, 3] * p[n3_grad_apply_c2]
        gpx[n1_grad_apply_c2] = gpx[n1_grad_apply_c2] + w_grad_apply_c2 * px_grad_apply_c2
        gpx[n2_grad_apply_c2] = gpx[n2_grad_apply_c2] + w_grad_apply_c2 * px_grad_apply_c2
        gpx[n3_grad_apply_c2] = gpx[n3_grad_apply_c2] + w_grad_apply_c2 * px_grad_apply_c2
        gpy[n1_grad_apply_c2] = gpy[n1_grad_apply_c2] + w_grad_apply_c2 * py_grad_apply_c2
        gpy[n2_grad_apply_c2] = gpy[n2_grad_apply_c2] + w_grad_apply_c2 * py_grad_apply_c2
        gpy[n3_grad_apply_c2] = gpy[n3_grad_apply_c2] + w_grad_apply_c2 * py_grad_apply_c2
    end
    for i2 = 1:58864
        fx[i2] = ((m4[i2] / dt) * (bd1 * ux[i2] + bd2 * uxo[i2]) - cvx[i2]) - gpx[i2]
        fy[i2] = ((m4[i2] / dt) * (bd1 * uy[i2] + bd2 * uyo[i2]) - cvy[i2]) - gpy[i2]
        sx[i2] = ux[i2]
        sy[i2] = uy[i2]
    end
    __inl_set_at_3_5 = 1456
    for k_set_at_c3 = 1:__inl_set_at_3_5
        v_set_at_c3 = lv4[k_set_at_c3]
        sx[v_set_at_c3] = amp * vbx[k_set_at_c3]
    end
    __inl_set_at_4_5 = 1456
    for k_set_at_c4 = 1:__inl_set_at_4_5
        v_set_at_c4 = lv4[k_set_at_c4]
        sy[v_set_at_c4] = amp * vby[k_set_at_c4]
    end
end
