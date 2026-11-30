function root_step(prm, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, c2v0, area0, gx0, gy0, m0, kd0, dg0, lv0, lp0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lv1, lp1, r1, e1, u1, f1, par1, c2v2, area2, gx2, gy2, m2, kd2, dg2, lv2, lp2, r2, e2, u2, f2, par2, c2v3, area3, gx3, gy3, m3, kd3, dg3, lv3, lp3, r3, e3, par3, vbx, vby, ux, uy, p, uxo, uyo, unx, uny, pn, wx, wy, cvx, cvy, gpx, gpy, fx, fy, sx, sy, dv, phi, fp, qx, qy, rnv, nitx, nity, nitp)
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
    a_v = bd0 / dt
    b_v = nu
    for i1 = 1:14904
        wx[i1] = ex1 * ux[i1] + ex2 * uxo[i1]
        wy[i1] = ex1 * uy[i1] + ex2 * uyo[i1]
    end
    __inl_conv_apply_1_11 = 29056
    __inl_conv_apply_1_12 = 14904
    for i_conv_apply_c1 = 1:__inl_conv_apply_1_12
        cvx[i_conv_apply_c1] = 0.0
        cvy[i_conv_apply_c1] = 0.0
    end
    for c_conv_apply_c1 = 1:__inl_conv_apply_1_11
        n1_conv_apply_c1 = c2v3[c_conv_apply_c1, 1]
        n2_conv_apply_c1 = c2v3[c_conv_apply_c1, 2]
        n3_conv_apply_c1 = c2v3[c_conv_apply_c1, 3]
        a_conv_apply_c1 = area3[c_conv_apply_c1]
        wcx_conv_apply_c1 = (wx[n1_conv_apply_c1] + wx[n2_conv_apply_c1] + wx[n3_conv_apply_c1]) / 3.0
        wcy_conv_apply_c1 = (wy[n1_conv_apply_c1] + wy[n2_conv_apply_c1] + wy[n3_conv_apply_c1]) / 3.0
        divw_conv_apply_c1 = gx3[c_conv_apply_c1, 1] * wx[n1_conv_apply_c1] + gx3[c_conv_apply_c1, 2] * wx[n2_conv_apply_c1] + gx3[c_conv_apply_c1, 3] * wx[n3_conv_apply_c1] + gy3[c_conv_apply_c1, 1] * wy[n1_conv_apply_c1] + gy3[c_conv_apply_c1, 2] * wy[n2_conv_apply_c1] + gy3[c_conv_apply_c1, 3] * wy[n3_conv_apply_c1]
        uxx_conv_apply_c1 = gx3[c_conv_apply_c1, 1] * ux[n1_conv_apply_c1] + gx3[c_conv_apply_c1, 2] * ux[n2_conv_apply_c1] + gx3[c_conv_apply_c1, 3] * ux[n3_conv_apply_c1]
        uxy_conv_apply_c1 = gy3[c_conv_apply_c1, 1] * ux[n1_conv_apply_c1] + gy3[c_conv_apply_c1, 2] * ux[n2_conv_apply_c1] + gy3[c_conv_apply_c1, 3] * ux[n3_conv_apply_c1]
        uyx_conv_apply_c1 = gx3[c_conv_apply_c1, 1] * uy[n1_conv_apply_c1] + gx3[c_conv_apply_c1, 2] * uy[n2_conv_apply_c1] + gx3[c_conv_apply_c1, 3] * uy[n3_conv_apply_c1]
        uyy_conv_apply_c1 = gy3[c_conv_apply_c1, 1] * uy[n1_conv_apply_c1] + gy3[c_conv_apply_c1, 2] * uy[n2_conv_apply_c1] + gy3[c_conv_apply_c1, 3] * uy[n3_conv_apply_c1]
        ucx_conv_apply_c1 = (ux[n1_conv_apply_c1] + ux[n2_conv_apply_c1] + ux[n3_conv_apply_c1]) / 3.0
        ucy_conv_apply_c1 = (uy[n1_conv_apply_c1] + uy[n2_conv_apply_c1] + uy[n3_conv_apply_c1]) / 3.0
        adx_conv_apply_c1 = wcx_conv_apply_c1 * uxx_conv_apply_c1 + wcy_conv_apply_c1 * uxy_conv_apply_c1
        ady_conv_apply_c1 = wcx_conv_apply_c1 * uyx_conv_apply_c1 + wcy_conv_apply_c1 * uyy_conv_apply_c1
        tx_conv_apply_c1 = (a_conv_apply_c1 / 3.0) * (adx_conv_apply_c1 + 0.5 * divw_conv_apply_c1 * ucx_conv_apply_c1)
        ty_conv_apply_c1 = (a_conv_apply_c1 / 3.0) * (ady_conv_apply_c1 + 0.5 * divw_conv_apply_c1 * ucy_conv_apply_c1)
        tau_conv_apply_c1 = (cstab * sqrt(2.0a_conv_apply_c1)) / sqrt(wcx_conv_apply_c1 * wcx_conv_apply_c1 + wcy_conv_apply_c1 * wcy_conv_apply_c1 + epsv)
        sx_conv_apply_c1 = tau_conv_apply_c1 * a_conv_apply_c1 * adx_conv_apply_c1
        sy_conv_apply_c1 = tau_conv_apply_c1 * a_conv_apply_c1 * ady_conv_apply_c1
        cvx[n1_conv_apply_c1] = cvx[n1_conv_apply_c1] + tx_conv_apply_c1 + sx_conv_apply_c1 * (wcx_conv_apply_c1 * gx3[c_conv_apply_c1, 1] + wcy_conv_apply_c1 * gy3[c_conv_apply_c1, 1])
        cvx[n2_conv_apply_c1] = cvx[n2_conv_apply_c1] + tx_conv_apply_c1 + sx_conv_apply_c1 * (wcx_conv_apply_c1 * gx3[c_conv_apply_c1, 2] + wcy_conv_apply_c1 * gy3[c_conv_apply_c1, 2])
        cvx[n3_conv_apply_c1] = cvx[n3_conv_apply_c1] + tx_conv_apply_c1 + sx_conv_apply_c1 * (wcx_conv_apply_c1 * gx3[c_conv_apply_c1, 3] + wcy_conv_apply_c1 * gy3[c_conv_apply_c1, 3])
        cvy[n1_conv_apply_c1] = cvy[n1_conv_apply_c1] + ty_conv_apply_c1 + sy_conv_apply_c1 * (wcx_conv_apply_c1 * gx3[c_conv_apply_c1, 1] + wcy_conv_apply_c1 * gy3[c_conv_apply_c1, 1])
        cvy[n2_conv_apply_c1] = cvy[n2_conv_apply_c1] + ty_conv_apply_c1 + sy_conv_apply_c1 * (wcx_conv_apply_c1 * gx3[c_conv_apply_c1, 2] + wcy_conv_apply_c1 * gy3[c_conv_apply_c1, 2])
        cvy[n3_conv_apply_c1] = cvy[n3_conv_apply_c1] + ty_conv_apply_c1 + sy_conv_apply_c1 * (wcx_conv_apply_c1 * gx3[c_conv_apply_c1, 3] + wcy_conv_apply_c1 * gy3[c_conv_apply_c1, 3])
    end
    __inl_grad_apply_2_6 = 29056
    __inl_grad_apply_2_7 = 14904
    for i_grad_apply_c2 = 1:__inl_grad_apply_2_7
        gpx[i_grad_apply_c2] = 0.0
        gpy[i_grad_apply_c2] = 0.0
    end
    for c_grad_apply_c2 = 1:__inl_grad_apply_2_6
        n1_grad_apply_c2 = c2v3[c_grad_apply_c2, 1]
        n2_grad_apply_c2 = c2v3[c_grad_apply_c2, 2]
        n3_grad_apply_c2 = c2v3[c_grad_apply_c2, 3]
        w_grad_apply_c2 = area3[c_grad_apply_c2] / 3.0
        px_grad_apply_c2 = gx3[c_grad_apply_c2, 1] * p[n1_grad_apply_c2] + gx3[c_grad_apply_c2, 2] * p[n2_grad_apply_c2] + gx3[c_grad_apply_c2, 3] * p[n3_grad_apply_c2]
        py_grad_apply_c2 = gy3[c_grad_apply_c2, 1] * p[n1_grad_apply_c2] + gy3[c_grad_apply_c2, 2] * p[n2_grad_apply_c2] + gy3[c_grad_apply_c2, 3] * p[n3_grad_apply_c2]
        gpx[n1_grad_apply_c2] = gpx[n1_grad_apply_c2] + w_grad_apply_c2 * px_grad_apply_c2
        gpx[n2_grad_apply_c2] = gpx[n2_grad_apply_c2] + w_grad_apply_c2 * px_grad_apply_c2
        gpx[n3_grad_apply_c2] = gpx[n3_grad_apply_c2] + w_grad_apply_c2 * px_grad_apply_c2
        gpy[n1_grad_apply_c2] = gpy[n1_grad_apply_c2] + w_grad_apply_c2 * py_grad_apply_c2
        gpy[n2_grad_apply_c2] = gpy[n2_grad_apply_c2] + w_grad_apply_c2 * py_grad_apply_c2
        gpy[n3_grad_apply_c2] = gpy[n3_grad_apply_c2] + w_grad_apply_c2 * py_grad_apply_c2
    end
    for i2 = 1:14904
        fx[i2] = ((m3[i2] / dt) * (bd1 * ux[i2] + bd2 * uxo[i2]) - cvx[i2]) - gpx[i2]
        fy[i2] = ((m3[i2] / dt) * (bd1 * uy[i2] + bd2 * uyo[i2]) - cvy[i2]) - gpy[i2]
        sx[i2] = ux[i2]
        sy[i2] = uy[i2]
    end
    __inl_set_at_3_5 = 728
    for k_set_at_c3 = 1:__inl_set_at_3_5
        v_set_at_c3 = lv3[k_set_at_c3]
        sx[v_set_at_c3] = amp * vbx[k_set_at_c3]
    end
    __inl_set_at_4_5 = 728
    for k_set_at_c4 = 1:__inl_set_at_4_5
        v_set_at_c4 = lv3[k_set_at_c4]
        sy[v_set_at_c4] = amp * vby[k_set_at_c4]
    end
    __inl_diag_set_1_5_mg_vel_c5 = 274
    for i_diag_set_c1_mg_vel_c5 = 1:__inl_diag_set_1_5_mg_vel_c5
        dg0[i_diag_set_c1_mg_vel_c5] = a_v * m0[i_diag_set_c1_mg_vel_c5] + b_v * kd0[i_diag_set_c1_mg_vel_c5]
    end
    __inl_diag_set_2_5_mg_vel_c5 = 1002
    for i_diag_set_c2_mg_vel_c5 = 1:__inl_diag_set_2_5_mg_vel_c5
        dg1[i_diag_set_c2_mg_vel_c5] = a_v * m1[i_diag_set_c2_mg_vel_c5] + b_v * kd1[i_diag_set_c2_mg_vel_c5]
    end
    __inl_diag_set_3_5_mg_vel_c5 = 3820
    for i_diag_set_c3_mg_vel_c5 = 1:__inl_diag_set_3_5_mg_vel_c5
        dg2[i_diag_set_c3_mg_vel_c5] = a_v * m2[i_diag_set_c3_mg_vel_c5] + b_v * kd2[i_diag_set_c3_mg_vel_c5]
    end
    __inl_diag_set_4_5_mg_vel_c5 = 14904
    for i_diag_set_c4_mg_vel_c5 = 1:__inl_diag_set_4_5_mg_vel_c5
        dg3[i_diag_set_c4_mg_vel_c5] = a_v * m3[i_diag_set_c4_mg_vel_c5] + b_v * kd3[i_diag_set_c4_mg_vel_c5]
    end
    __inl_zero_at_5_3_mg_vel_c5 = 728
    for k_zero_at_c5_mg_vel_c5 = 1:__inl_zero_at_5_3_mg_vel_c5
        v_zero_at_c5_mg_vel_c5 = lv3[k_zero_at_c5_mg_vel_c5]
        fx[v_zero_at_c5_mg_vel_c5] = 0.0
    end
    __inl_sqnorm_set_6_2_mg_vel_c5 = 14904
    rnv[1] = 0.0
    for i_sqnorm_set_c6_mg_vel_c5 = 1:__inl_sqnorm_set_6_2_mg_vel_c5
        rnv[1] = rnv[1] + fx[i_sqnorm_set_c6_mg_vel_c5] * fx[i_sqnorm_set_c6_mg_vel_c5]
    end
    tolsq_mg_vel_c5 = rtol * rtol * rnv[1] + atol * atol
    __inl_residual_set_7_11_mg_vel_c5 = 728
    __inl_residual_set_7_12_mg_vel_c5 = 29056
    __inl_residual_set_7_13_mg_vel_c5 = 14904
    for i_helm_apply_c1_residual_set_c7_mg_vel_c5 = 1:__inl_residual_set_7_13_mg_vel_c5
        r3[i_helm_apply_c1_residual_set_c7_mg_vel_c5] = a_v * m3[i_helm_apply_c1_residual_set_c7_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c7_mg_vel_c5]
    end
    for c_helm_apply_c1_residual_set_c7_mg_vel_c5 = 1:__inl_residual_set_7_12_mg_vel_c5
        n1_helm_apply_c1_residual_set_c7_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 1]
        n2_helm_apply_c1_residual_set_c7_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 2]
        n3_helm_apply_c1_residual_set_c7_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 3]
        ux_helm_apply_c1_residual_set_c7_mg_vel_c5 = gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c7_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c7_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c7_mg_vel_c5]
        uy_helm_apply_c1_residual_set_c7_mg_vel_c5 = gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c7_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c7_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c7_mg_vel_c5]
        w_helm_apply_c1_residual_set_c7_mg_vel_c5 = b_v * area3[c_helm_apply_c1_residual_set_c7_mg_vel_c5]
        r3[n1_helm_apply_c1_residual_set_c7_mg_vel_c5] = r3[n1_helm_apply_c1_residual_set_c7_mg_vel_c5] + w_helm_apply_c1_residual_set_c7_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c7_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c7_mg_vel_c5)
        r3[n2_helm_apply_c1_residual_set_c7_mg_vel_c5] = r3[n2_helm_apply_c1_residual_set_c7_mg_vel_c5] + w_helm_apply_c1_residual_set_c7_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c7_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c7_mg_vel_c5)
        r3[n3_helm_apply_c1_residual_set_c7_mg_vel_c5] = r3[n3_helm_apply_c1_residual_set_c7_mg_vel_c5] + w_helm_apply_c1_residual_set_c7_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c7_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c7_mg_vel_c5)
    end
    for i_residual_set_c7_mg_vel_c5 = 1:__inl_residual_set_7_13_mg_vel_c5
        r3[i_residual_set_c7_mg_vel_c5] = fx[i_residual_set_c7_mg_vel_c5] - r3[i_residual_set_c7_mg_vel_c5]
    end
    for k_zero_at_c2_residual_set_c7_mg_vel_c5 = 1:__inl_residual_set_7_11_mg_vel_c5
        v_zero_at_c2_residual_set_c7_mg_vel_c5 = lv3[k_zero_at_c2_residual_set_c7_mg_vel_c5]
        r3[v_zero_at_c2_residual_set_c7_mg_vel_c5] = 0.0
    end
    __inl_sqnorm_set_8_2_mg_vel_c5 = 14904
    rnv[1] = 0.0
    for i_sqnorm_set_c8_mg_vel_c5 = 1:__inl_sqnorm_set_8_2_mg_vel_c5
        rnv[1] = rnv[1] + r3[i_sqnorm_set_c8_mg_vel_c5] * r3[i_sqnorm_set_c8_mg_vel_c5]
    end
    rn_mg_vel_c5 = rnv[1]
    nitx[1] = 0.0
    for kk_mg_vel_c5 = 1:maxit
        if rn_mg_vel_c5 > tolsq_mg_vel_c5
            for sa1_mg_vel_c5 = 1:nu1
                __inl_cheb_sweep_9_3_mg_vel_c5 = lmax[4]
                __inl_cheb_sweep_9_17_mg_vel_c5 = 728
                __inl_cheb_sweep_9_18_mg_vel_c5 = 29056
                __inl_cheb_sweep_9_19_mg_vel_c5 = 14904
                lmin_cheb_sweep_c9_mg_vel_c5 = __inl_cheb_sweep_9_3_mg_vel_c5 / cratio
                theta_cheb_sweep_c9_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_9_3_mg_vel_c5 + lmin_cheb_sweep_c9_mg_vel_c5)
                delta_cheb_sweep_c9_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_9_3_mg_vel_c5 - lmin_cheb_sweep_c9_mg_vel_c5)
                sig_cheb_sweep_c9_mg_vel_c5 = theta_cheb_sweep_c9_mg_vel_c5 / delta_cheb_sweep_c9_mg_vel_c5
                rho_cheb_sweep_c9_mg_vel_c5 = 1.0 / sig_cheb_sweep_c9_mg_vel_c5
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = 1:__inl_cheb_sweep_9_19_mg_vel_c5
                    r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] = a_v * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = 1:__inl_cheb_sweep_9_18_mg_vel_c5
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = b_v * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5]
                    r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] = r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5)
                    r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] = r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5)
                    r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] = r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5)
                end
                for i_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = 1:__inl_cheb_sweep_9_19_mg_vel_c5
                    r3[i_residual_set_c1_cheb_sweep_c9_mg_vel_c5] = fx[i_residual_set_c1_cheb_sweep_c9_mg_vel_c5] - r3[i_residual_set_c1_cheb_sweep_c9_mg_vel_c5]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = 1:__inl_cheb_sweep_9_17_mg_vel_c5
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = lv3[k_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_vel_c5]
                    r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_vel_c5] = 0.0
                end
                for i_cheb_sweep_c9_mg_vel_c5 = 1:__inl_cheb_sweep_9_19_mg_vel_c5
                    e3[i_cheb_sweep_c9_mg_vel_c5] = r3[i_cheb_sweep_c9_mg_vel_c5] / (dg3[i_cheb_sweep_c9_mg_vel_c5] * theta_cheb_sweep_c9_mg_vel_c5)
                    sx[i_cheb_sweep_c9_mg_vel_c5] = sx[i_cheb_sweep_c9_mg_vel_c5] + e3[i_cheb_sweep_c9_mg_vel_c5]
                end
                for j_cheb_sweep_c9_mg_vel_c5 = 2:cdeg
                    rho1_cheb_sweep_c9_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c9_mg_vel_c5 - rho_cheb_sweep_c9_mg_vel_c5)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = 1:__inl_cheb_sweep_9_19_mg_vel_c5
                        r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] = a_v * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = 1:__inl_cheb_sweep_9_18_mg_vel_c5
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = b_v * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5]
                        r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] = r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5)
                        r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] = r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5)
                        r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] = r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5)
                    end
                    for i_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = 1:__inl_cheb_sweep_9_19_mg_vel_c5
                        r3[i_residual_set_c2_cheb_sweep_c9_mg_vel_c5] = fx[i_residual_set_c2_cheb_sweep_c9_mg_vel_c5] - r3[i_residual_set_c2_cheb_sweep_c9_mg_vel_c5]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = 1:__inl_cheb_sweep_9_17_mg_vel_c5
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = lv3[k_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_vel_c5]
                        r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_vel_c5] = 0.0
                    end
                    for i2_cheb_sweep_c9_mg_vel_c5 = 1:__inl_cheb_sweep_9_19_mg_vel_c5
                        e3[i2_cheb_sweep_c9_mg_vel_c5] = rho1_cheb_sweep_c9_mg_vel_c5 * rho_cheb_sweep_c9_mg_vel_c5 * e3[i2_cheb_sweep_c9_mg_vel_c5] + (((2.0rho1_cheb_sweep_c9_mg_vel_c5) / delta_cheb_sweep_c9_mg_vel_c5) * r3[i2_cheb_sweep_c9_mg_vel_c5]) / dg3[i2_cheb_sweep_c9_mg_vel_c5]
                        sx[i2_cheb_sweep_c9_mg_vel_c5] = sx[i2_cheb_sweep_c9_mg_vel_c5] + e3[i2_cheb_sweep_c9_mg_vel_c5]
                    end
                    rho_cheb_sweep_c9_mg_vel_c5 = rho1_cheb_sweep_c9_mg_vel_c5
                end
            end
            __inl_residual_set_10_11_mg_vel_c5 = 728
            __inl_residual_set_10_12_mg_vel_c5 = 29056
            __inl_residual_set_10_13_mg_vel_c5 = 14904
            for i_helm_apply_c1_residual_set_c10_mg_vel_c5 = 1:__inl_residual_set_10_13_mg_vel_c5
                r3[i_helm_apply_c1_residual_set_c10_mg_vel_c5] = a_v * m3[i_helm_apply_c1_residual_set_c10_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c10_mg_vel_c5]
            end
            for c_helm_apply_c1_residual_set_c10_mg_vel_c5 = 1:__inl_residual_set_10_12_mg_vel_c5
                n1_helm_apply_c1_residual_set_c10_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 1]
                n2_helm_apply_c1_residual_set_c10_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 2]
                n3_helm_apply_c1_residual_set_c10_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 3]
                ux_helm_apply_c1_residual_set_c10_mg_vel_c5 = gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c10_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c10_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c10_mg_vel_c5]
                uy_helm_apply_c1_residual_set_c10_mg_vel_c5 = gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c10_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c10_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c10_mg_vel_c5]
                w_helm_apply_c1_residual_set_c10_mg_vel_c5 = b_v * area3[c_helm_apply_c1_residual_set_c10_mg_vel_c5]
                r3[n1_helm_apply_c1_residual_set_c10_mg_vel_c5] = r3[n1_helm_apply_c1_residual_set_c10_mg_vel_c5] + w_helm_apply_c1_residual_set_c10_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c10_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c10_mg_vel_c5)
                r3[n2_helm_apply_c1_residual_set_c10_mg_vel_c5] = r3[n2_helm_apply_c1_residual_set_c10_mg_vel_c5] + w_helm_apply_c1_residual_set_c10_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c10_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c10_mg_vel_c5)
                r3[n3_helm_apply_c1_residual_set_c10_mg_vel_c5] = r3[n3_helm_apply_c1_residual_set_c10_mg_vel_c5] + w_helm_apply_c1_residual_set_c10_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c10_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c10_mg_vel_c5)
            end
            for i_residual_set_c10_mg_vel_c5 = 1:__inl_residual_set_10_13_mg_vel_c5
                r3[i_residual_set_c10_mg_vel_c5] = fx[i_residual_set_c10_mg_vel_c5] - r3[i_residual_set_c10_mg_vel_c5]
            end
            for k_zero_at_c2_residual_set_c10_mg_vel_c5 = 1:__inl_residual_set_10_11_mg_vel_c5
                v_zero_at_c2_residual_set_c10_mg_vel_c5 = lv3[k_zero_at_c2_residual_set_c10_mg_vel_c5]
                r3[v_zero_at_c2_residual_set_c10_mg_vel_c5] = 0.0
            end
            __inl_restrict_to_11_3_mg_vel_c5 = 14904
            __inl_restrict_to_11_4_mg_vel_c5 = 3820
            for j_restrict_to_c11_mg_vel_c5 = 1:__inl_restrict_to_11_4_mg_vel_c5
                f2[j_restrict_to_c11_mg_vel_c5] = 0.0
            end
            for i_restrict_to_c11_mg_vel_c5 = 1:__inl_restrict_to_11_3_mg_vel_c5
                p1_restrict_to_c11_mg_vel_c5 = par3[i_restrict_to_c11_mg_vel_c5, 1]
                p2_restrict_to_c11_mg_vel_c5 = par3[i_restrict_to_c11_mg_vel_c5, 2]
                h_restrict_to_c11_mg_vel_c5 = 0.5 * r3[i_restrict_to_c11_mg_vel_c5]
                f2[p1_restrict_to_c11_mg_vel_c5] = f2[p1_restrict_to_c11_mg_vel_c5] + h_restrict_to_c11_mg_vel_c5
                f2[p2_restrict_to_c11_mg_vel_c5] = f2[p2_restrict_to_c11_mg_vel_c5] + h_restrict_to_c11_mg_vel_c5
            end
            __inl_zero_at_12_3_mg_vel_c5 = 364
            for k_zero_at_c12_mg_vel_c5 = 1:__inl_zero_at_12_3_mg_vel_c5
                v_zero_at_c12_mg_vel_c5 = lv2[k_zero_at_c12_mg_vel_c5]
                f2[v_zero_at_c12_mg_vel_c5] = 0.0
            end
            __inl_fill_zero_13_2_mg_vel_c5 = 3820
            for i_fill_zero_c13_mg_vel_c5 = 1:__inl_fill_zero_13_2_mg_vel_c5
                u2[i_fill_zero_c13_mg_vel_c5] = 0.0
            end
            for sa2_mg_vel_c5 = 1:nu1
                __inl_cheb_sweep_14_3_mg_vel_c5 = lmax[3]
                __inl_cheb_sweep_14_17_mg_vel_c5 = 364
                __inl_cheb_sweep_14_18_mg_vel_c5 = 7264
                __inl_cheb_sweep_14_19_mg_vel_c5 = 3820
                lmin_cheb_sweep_c14_mg_vel_c5 = __inl_cheb_sweep_14_3_mg_vel_c5 / cratio
                theta_cheb_sweep_c14_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_14_3_mg_vel_c5 + lmin_cheb_sweep_c14_mg_vel_c5)
                delta_cheb_sweep_c14_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_14_3_mg_vel_c5 - lmin_cheb_sweep_c14_mg_vel_c5)
                sig_cheb_sweep_c14_mg_vel_c5 = theta_cheb_sweep_c14_mg_vel_c5 / delta_cheb_sweep_c14_mg_vel_c5
                rho_cheb_sweep_c14_mg_vel_c5 = 1.0 / sig_cheb_sweep_c14_mg_vel_c5
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = 1:__inl_cheb_sweep_14_19_mg_vel_c5
                    r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] = a_v * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = 1:__inl_cheb_sweep_14_18_mg_vel_c5
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = b_v * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5]
                    r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] = r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5)
                    r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] = r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5)
                    r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] = r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5)
                end
                for i_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = 1:__inl_cheb_sweep_14_19_mg_vel_c5
                    r2[i_residual_set_c1_cheb_sweep_c14_mg_vel_c5] = f2[i_residual_set_c1_cheb_sweep_c14_mg_vel_c5] - r2[i_residual_set_c1_cheb_sweep_c14_mg_vel_c5]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = 1:__inl_cheb_sweep_14_17_mg_vel_c5
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = lv2[k_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_vel_c5]
                    r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_vel_c5] = 0.0
                end
                for i_cheb_sweep_c14_mg_vel_c5 = 1:__inl_cheb_sweep_14_19_mg_vel_c5
                    e2[i_cheb_sweep_c14_mg_vel_c5] = r2[i_cheb_sweep_c14_mg_vel_c5] / (dg2[i_cheb_sweep_c14_mg_vel_c5] * theta_cheb_sweep_c14_mg_vel_c5)
                    u2[i_cheb_sweep_c14_mg_vel_c5] = u2[i_cheb_sweep_c14_mg_vel_c5] + e2[i_cheb_sweep_c14_mg_vel_c5]
                end
                for j_cheb_sweep_c14_mg_vel_c5 = 2:cdeg
                    rho1_cheb_sweep_c14_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c14_mg_vel_c5 - rho_cheb_sweep_c14_mg_vel_c5)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = 1:__inl_cheb_sweep_14_19_mg_vel_c5
                        r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] = a_v * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = 1:__inl_cheb_sweep_14_18_mg_vel_c5
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = b_v * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5]
                        r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] = r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5)
                        r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] = r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5)
                        r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] = r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5)
                    end
                    for i_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = 1:__inl_cheb_sweep_14_19_mg_vel_c5
                        r2[i_residual_set_c2_cheb_sweep_c14_mg_vel_c5] = f2[i_residual_set_c2_cheb_sweep_c14_mg_vel_c5] - r2[i_residual_set_c2_cheb_sweep_c14_mg_vel_c5]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = 1:__inl_cheb_sweep_14_17_mg_vel_c5
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = lv2[k_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_vel_c5]
                        r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_vel_c5] = 0.0
                    end
                    for i2_cheb_sweep_c14_mg_vel_c5 = 1:__inl_cheb_sweep_14_19_mg_vel_c5
                        e2[i2_cheb_sweep_c14_mg_vel_c5] = rho1_cheb_sweep_c14_mg_vel_c5 * rho_cheb_sweep_c14_mg_vel_c5 * e2[i2_cheb_sweep_c14_mg_vel_c5] + (((2.0rho1_cheb_sweep_c14_mg_vel_c5) / delta_cheb_sweep_c14_mg_vel_c5) * r2[i2_cheb_sweep_c14_mg_vel_c5]) / dg2[i2_cheb_sweep_c14_mg_vel_c5]
                        u2[i2_cheb_sweep_c14_mg_vel_c5] = u2[i2_cheb_sweep_c14_mg_vel_c5] + e2[i2_cheb_sweep_c14_mg_vel_c5]
                    end
                    rho_cheb_sweep_c14_mg_vel_c5 = rho1_cheb_sweep_c14_mg_vel_c5
                end
            end
            __inl_residual_set_15_11_mg_vel_c5 = 364
            __inl_residual_set_15_12_mg_vel_c5 = 7264
            __inl_residual_set_15_13_mg_vel_c5 = 3820
            for i_helm_apply_c1_residual_set_c15_mg_vel_c5 = 1:__inl_residual_set_15_13_mg_vel_c5
                r2[i_helm_apply_c1_residual_set_c15_mg_vel_c5] = a_v * m2[i_helm_apply_c1_residual_set_c15_mg_vel_c5] * u2[i_helm_apply_c1_residual_set_c15_mg_vel_c5]
            end
            for c_helm_apply_c1_residual_set_c15_mg_vel_c5 = 1:__inl_residual_set_15_12_mg_vel_c5
                n1_helm_apply_c1_residual_set_c15_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 1]
                n2_helm_apply_c1_residual_set_c15_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 2]
                n3_helm_apply_c1_residual_set_c15_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 3]
                ux_helm_apply_c1_residual_set_c15_mg_vel_c5 = gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c15_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c15_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c15_mg_vel_c5]
                uy_helm_apply_c1_residual_set_c15_mg_vel_c5 = gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c15_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c15_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c15_mg_vel_c5]
                w_helm_apply_c1_residual_set_c15_mg_vel_c5 = b_v * area2[c_helm_apply_c1_residual_set_c15_mg_vel_c5]
                r2[n1_helm_apply_c1_residual_set_c15_mg_vel_c5] = r2[n1_helm_apply_c1_residual_set_c15_mg_vel_c5] + w_helm_apply_c1_residual_set_c15_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c15_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c15_mg_vel_c5)
                r2[n2_helm_apply_c1_residual_set_c15_mg_vel_c5] = r2[n2_helm_apply_c1_residual_set_c15_mg_vel_c5] + w_helm_apply_c1_residual_set_c15_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c15_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c15_mg_vel_c5)
                r2[n3_helm_apply_c1_residual_set_c15_mg_vel_c5] = r2[n3_helm_apply_c1_residual_set_c15_mg_vel_c5] + w_helm_apply_c1_residual_set_c15_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c15_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c15_mg_vel_c5)
            end
            for i_residual_set_c15_mg_vel_c5 = 1:__inl_residual_set_15_13_mg_vel_c5
                r2[i_residual_set_c15_mg_vel_c5] = f2[i_residual_set_c15_mg_vel_c5] - r2[i_residual_set_c15_mg_vel_c5]
            end
            for k_zero_at_c2_residual_set_c15_mg_vel_c5 = 1:__inl_residual_set_15_11_mg_vel_c5
                v_zero_at_c2_residual_set_c15_mg_vel_c5 = lv2[k_zero_at_c2_residual_set_c15_mg_vel_c5]
                r2[v_zero_at_c2_residual_set_c15_mg_vel_c5] = 0.0
            end
            __inl_restrict_to_16_3_mg_vel_c5 = 3820
            __inl_restrict_to_16_4_mg_vel_c5 = 1002
            for j_restrict_to_c16_mg_vel_c5 = 1:__inl_restrict_to_16_4_mg_vel_c5
                f1[j_restrict_to_c16_mg_vel_c5] = 0.0
            end
            for i_restrict_to_c16_mg_vel_c5 = 1:__inl_restrict_to_16_3_mg_vel_c5
                p1_restrict_to_c16_mg_vel_c5 = par2[i_restrict_to_c16_mg_vel_c5, 1]
                p2_restrict_to_c16_mg_vel_c5 = par2[i_restrict_to_c16_mg_vel_c5, 2]
                h_restrict_to_c16_mg_vel_c5 = 0.5 * r2[i_restrict_to_c16_mg_vel_c5]
                f1[p1_restrict_to_c16_mg_vel_c5] = f1[p1_restrict_to_c16_mg_vel_c5] + h_restrict_to_c16_mg_vel_c5
                f1[p2_restrict_to_c16_mg_vel_c5] = f1[p2_restrict_to_c16_mg_vel_c5] + h_restrict_to_c16_mg_vel_c5
            end
            __inl_zero_at_17_3_mg_vel_c5 = 182
            for k_zero_at_c17_mg_vel_c5 = 1:__inl_zero_at_17_3_mg_vel_c5
                v_zero_at_c17_mg_vel_c5 = lv1[k_zero_at_c17_mg_vel_c5]
                f1[v_zero_at_c17_mg_vel_c5] = 0.0
            end
            __inl_fill_zero_18_2_mg_vel_c5 = 1002
            for i_fill_zero_c18_mg_vel_c5 = 1:__inl_fill_zero_18_2_mg_vel_c5
                u1[i_fill_zero_c18_mg_vel_c5] = 0.0
            end
            for sa3_mg_vel_c5 = 1:nu1
                __inl_cheb_sweep_19_3_mg_vel_c5 = lmax[2]
                __inl_cheb_sweep_19_17_mg_vel_c5 = 182
                __inl_cheb_sweep_19_18_mg_vel_c5 = 1816
                __inl_cheb_sweep_19_19_mg_vel_c5 = 1002
                lmin_cheb_sweep_c19_mg_vel_c5 = __inl_cheb_sweep_19_3_mg_vel_c5 / cratio
                theta_cheb_sweep_c19_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_19_3_mg_vel_c5 + lmin_cheb_sweep_c19_mg_vel_c5)
                delta_cheb_sweep_c19_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_19_3_mg_vel_c5 - lmin_cheb_sweep_c19_mg_vel_c5)
                sig_cheb_sweep_c19_mg_vel_c5 = theta_cheb_sweep_c19_mg_vel_c5 / delta_cheb_sweep_c19_mg_vel_c5
                rho_cheb_sweep_c19_mg_vel_c5 = 1.0 / sig_cheb_sweep_c19_mg_vel_c5
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = 1:__inl_cheb_sweep_19_19_mg_vel_c5
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = 1:__inl_cheb_sweep_19_18_mg_vel_c5
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5]
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5)
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5)
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5)
                end
                for i_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = 1:__inl_cheb_sweep_19_19_mg_vel_c5
                    r1[i_residual_set_c1_cheb_sweep_c19_mg_vel_c5] = f1[i_residual_set_c1_cheb_sweep_c19_mg_vel_c5] - r1[i_residual_set_c1_cheb_sweep_c19_mg_vel_c5]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = 1:__inl_cheb_sweep_19_17_mg_vel_c5
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_vel_c5]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_vel_c5] = 0.0
                end
                for i_cheb_sweep_c19_mg_vel_c5 = 1:__inl_cheb_sweep_19_19_mg_vel_c5
                    e1[i_cheb_sweep_c19_mg_vel_c5] = r1[i_cheb_sweep_c19_mg_vel_c5] / (dg1[i_cheb_sweep_c19_mg_vel_c5] * theta_cheb_sweep_c19_mg_vel_c5)
                    u1[i_cheb_sweep_c19_mg_vel_c5] = u1[i_cheb_sweep_c19_mg_vel_c5] + e1[i_cheb_sweep_c19_mg_vel_c5]
                end
                for j_cheb_sweep_c19_mg_vel_c5 = 2:cdeg
                    rho1_cheb_sweep_c19_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c19_mg_vel_c5 - rho_cheb_sweep_c19_mg_vel_c5)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = 1:__inl_cheb_sweep_19_19_mg_vel_c5
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = 1:__inl_cheb_sweep_19_18_mg_vel_c5
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5]
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5)
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5)
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5)
                    end
                    for i_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = 1:__inl_cheb_sweep_19_19_mg_vel_c5
                        r1[i_residual_set_c2_cheb_sweep_c19_mg_vel_c5] = f1[i_residual_set_c2_cheb_sweep_c19_mg_vel_c5] - r1[i_residual_set_c2_cheb_sweep_c19_mg_vel_c5]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = 1:__inl_cheb_sweep_19_17_mg_vel_c5
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_vel_c5]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_vel_c5] = 0.0
                    end
                    for i2_cheb_sweep_c19_mg_vel_c5 = 1:__inl_cheb_sweep_19_19_mg_vel_c5
                        e1[i2_cheb_sweep_c19_mg_vel_c5] = rho1_cheb_sweep_c19_mg_vel_c5 * rho_cheb_sweep_c19_mg_vel_c5 * e1[i2_cheb_sweep_c19_mg_vel_c5] + (((2.0rho1_cheb_sweep_c19_mg_vel_c5) / delta_cheb_sweep_c19_mg_vel_c5) * r1[i2_cheb_sweep_c19_mg_vel_c5]) / dg1[i2_cheb_sweep_c19_mg_vel_c5]
                        u1[i2_cheb_sweep_c19_mg_vel_c5] = u1[i2_cheb_sweep_c19_mg_vel_c5] + e1[i2_cheb_sweep_c19_mg_vel_c5]
                    end
                    rho_cheb_sweep_c19_mg_vel_c5 = rho1_cheb_sweep_c19_mg_vel_c5
                end
            end
            __inl_residual_set_20_11_mg_vel_c5 = 182
            __inl_residual_set_20_12_mg_vel_c5 = 1816
            __inl_residual_set_20_13_mg_vel_c5 = 1002
            for i_helm_apply_c1_residual_set_c20_mg_vel_c5 = 1:__inl_residual_set_20_13_mg_vel_c5
                r1[i_helm_apply_c1_residual_set_c20_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c20_mg_vel_c5] * u1[i_helm_apply_c1_residual_set_c20_mg_vel_c5]
            end
            for c_helm_apply_c1_residual_set_c20_mg_vel_c5 = 1:__inl_residual_set_20_12_mg_vel_c5
                n1_helm_apply_c1_residual_set_c20_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 1]
                n2_helm_apply_c1_residual_set_c20_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 2]
                n3_helm_apply_c1_residual_set_c20_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 3]
                ux_helm_apply_c1_residual_set_c20_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c20_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c20_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c20_mg_vel_c5]
                uy_helm_apply_c1_residual_set_c20_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c20_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c20_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c20_mg_vel_c5]
                w_helm_apply_c1_residual_set_c20_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c20_mg_vel_c5]
                r1[n1_helm_apply_c1_residual_set_c20_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c20_mg_vel_c5] + w_helm_apply_c1_residual_set_c20_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c20_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c20_mg_vel_c5)
                r1[n2_helm_apply_c1_residual_set_c20_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c20_mg_vel_c5] + w_helm_apply_c1_residual_set_c20_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c20_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c20_mg_vel_c5)
                r1[n3_helm_apply_c1_residual_set_c20_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c20_mg_vel_c5] + w_helm_apply_c1_residual_set_c20_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c20_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c20_mg_vel_c5)
            end
            for i_residual_set_c20_mg_vel_c5 = 1:__inl_residual_set_20_13_mg_vel_c5
                r1[i_residual_set_c20_mg_vel_c5] = f1[i_residual_set_c20_mg_vel_c5] - r1[i_residual_set_c20_mg_vel_c5]
            end
            for k_zero_at_c2_residual_set_c20_mg_vel_c5 = 1:__inl_residual_set_20_11_mg_vel_c5
                v_zero_at_c2_residual_set_c20_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c20_mg_vel_c5]
                r1[v_zero_at_c2_residual_set_c20_mg_vel_c5] = 0.0
            end
            __inl_restrict_to_21_3_mg_vel_c5 = 1002
            __inl_restrict_to_21_4_mg_vel_c5 = 274
            for j_restrict_to_c21_mg_vel_c5 = 1:__inl_restrict_to_21_4_mg_vel_c5
                f0[j_restrict_to_c21_mg_vel_c5] = 0.0
            end
            for i_restrict_to_c21_mg_vel_c5 = 1:__inl_restrict_to_21_3_mg_vel_c5
                p1_restrict_to_c21_mg_vel_c5 = par1[i_restrict_to_c21_mg_vel_c5, 1]
                p2_restrict_to_c21_mg_vel_c5 = par1[i_restrict_to_c21_mg_vel_c5, 2]
                h_restrict_to_c21_mg_vel_c5 = 0.5 * r1[i_restrict_to_c21_mg_vel_c5]
                f0[p1_restrict_to_c21_mg_vel_c5] = f0[p1_restrict_to_c21_mg_vel_c5] + h_restrict_to_c21_mg_vel_c5
                f0[p2_restrict_to_c21_mg_vel_c5] = f0[p2_restrict_to_c21_mg_vel_c5] + h_restrict_to_c21_mg_vel_c5
            end
            __inl_zero_at_22_3_mg_vel_c5 = 91
            for k_zero_at_c22_mg_vel_c5 = 1:__inl_zero_at_22_3_mg_vel_c5
                v_zero_at_c22_mg_vel_c5 = lv0[k_zero_at_c22_mg_vel_c5]
                f0[v_zero_at_c22_mg_vel_c5] = 0.0
            end
            __inl_fill_zero_23_2_mg_vel_c5 = 274
            for i_fill_zero_c23_mg_vel_c5 = 1:__inl_fill_zero_23_2_mg_vel_c5
                u0[i_fill_zero_c23_mg_vel_c5] = 0.0
            end
            for sb4_mg_vel_c5 = 1:ncs
                __inl_cheb_sweep_24_3_mg_vel_c5 = lmax[1]
                __inl_cheb_sweep_24_17_mg_vel_c5 = 91
                __inl_cheb_sweep_24_18_mg_vel_c5 = 454
                __inl_cheb_sweep_24_19_mg_vel_c5 = 274
                lmin_cheb_sweep_c24_mg_vel_c5 = __inl_cheb_sweep_24_3_mg_vel_c5 / cratio0
                theta_cheb_sweep_c24_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_24_3_mg_vel_c5 + lmin_cheb_sweep_c24_mg_vel_c5)
                delta_cheb_sweep_c24_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_24_3_mg_vel_c5 - lmin_cheb_sweep_c24_mg_vel_c5)
                sig_cheb_sweep_c24_mg_vel_c5 = theta_cheb_sweep_c24_mg_vel_c5 / delta_cheb_sweep_c24_mg_vel_c5
                rho_cheb_sweep_c24_mg_vel_c5 = 1.0 / sig_cheb_sweep_c24_mg_vel_c5
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = 1:__inl_cheb_sweep_24_19_mg_vel_c5
                    r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] = a_v * m0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] * u0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = 1:__inl_cheb_sweep_24_18_mg_vel_c5
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = b_v * area0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5]
                    r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] = r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5)
                    r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] = r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5)
                    r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] = r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5)
                end
                for i_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = 1:__inl_cheb_sweep_24_19_mg_vel_c5
                    r0[i_residual_set_c1_cheb_sweep_c24_mg_vel_c5] = f0[i_residual_set_c1_cheb_sweep_c24_mg_vel_c5] - r0[i_residual_set_c1_cheb_sweep_c24_mg_vel_c5]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = 1:__inl_cheb_sweep_24_17_mg_vel_c5
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = lv0[k_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_vel_c5]
                    r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_vel_c5] = 0.0
                end
                for i_cheb_sweep_c24_mg_vel_c5 = 1:__inl_cheb_sweep_24_19_mg_vel_c5
                    e0[i_cheb_sweep_c24_mg_vel_c5] = r0[i_cheb_sweep_c24_mg_vel_c5] / (dg0[i_cheb_sweep_c24_mg_vel_c5] * theta_cheb_sweep_c24_mg_vel_c5)
                    u0[i_cheb_sweep_c24_mg_vel_c5] = u0[i_cheb_sweep_c24_mg_vel_c5] + e0[i_cheb_sweep_c24_mg_vel_c5]
                end
                for j_cheb_sweep_c24_mg_vel_c5 = 2:cdeg0
                    rho1_cheb_sweep_c24_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c24_mg_vel_c5 - rho_cheb_sweep_c24_mg_vel_c5)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = 1:__inl_cheb_sweep_24_19_mg_vel_c5
                        r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] = a_v * m0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] * u0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = 1:__inl_cheb_sweep_24_18_mg_vel_c5
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = b_v * area0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5]
                        r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] = r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5)
                        r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] = r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5)
                        r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] = r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5)
                    end
                    for i_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = 1:__inl_cheb_sweep_24_19_mg_vel_c5
                        r0[i_residual_set_c2_cheb_sweep_c24_mg_vel_c5] = f0[i_residual_set_c2_cheb_sweep_c24_mg_vel_c5] - r0[i_residual_set_c2_cheb_sweep_c24_mg_vel_c5]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = 1:__inl_cheb_sweep_24_17_mg_vel_c5
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = lv0[k_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_vel_c5]
                        r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_vel_c5] = 0.0
                    end
                    for i2_cheb_sweep_c24_mg_vel_c5 = 1:__inl_cheb_sweep_24_19_mg_vel_c5
                        e0[i2_cheb_sweep_c24_mg_vel_c5] = rho1_cheb_sweep_c24_mg_vel_c5 * rho_cheb_sweep_c24_mg_vel_c5 * e0[i2_cheb_sweep_c24_mg_vel_c5] + (((2.0rho1_cheb_sweep_c24_mg_vel_c5) / delta_cheb_sweep_c24_mg_vel_c5) * r0[i2_cheb_sweep_c24_mg_vel_c5]) / dg0[i2_cheb_sweep_c24_mg_vel_c5]
                        u0[i2_cheb_sweep_c24_mg_vel_c5] = u0[i2_cheb_sweep_c24_mg_vel_c5] + e0[i2_cheb_sweep_c24_mg_vel_c5]
                    end
                    rho_cheb_sweep_c24_mg_vel_c5 = rho1_cheb_sweep_c24_mg_vel_c5
                end
            end
            __inl_prolong_set_25_3_mg_vel_c5 = 1002
            for i_prolong_set_c25_mg_vel_c5 = 1:__inl_prolong_set_25_3_mg_vel_c5
                p1_prolong_set_c25_mg_vel_c5 = par1[i_prolong_set_c25_mg_vel_c5, 1]
                p2_prolong_set_c25_mg_vel_c5 = par1[i_prolong_set_c25_mg_vel_c5, 2]
                e1[i_prolong_set_c25_mg_vel_c5] = 0.5 * (u0[p1_prolong_set_c25_mg_vel_c5] + u0[p2_prolong_set_c25_mg_vel_c5])
            end
            __inl_zero_at_26_3_mg_vel_c5 = 182
            for k_zero_at_c26_mg_vel_c5 = 1:__inl_zero_at_26_3_mg_vel_c5
                v_zero_at_c26_mg_vel_c5 = lv1[k_zero_at_c26_mg_vel_c5]
                e1[v_zero_at_c26_mg_vel_c5] = 0.0
            end
            __inl_add_to_27_3_mg_vel_c5 = 1002
            for i_add_to_c27_mg_vel_c5 = 1:__inl_add_to_27_3_mg_vel_c5
                u1[i_add_to_c27_mg_vel_c5] = u1[i_add_to_c27_mg_vel_c5] + e1[i_add_to_c27_mg_vel_c5]
            end
            for sc5_mg_vel_c5 = 1:nu2
                __inl_cheb_sweep_28_3_mg_vel_c5 = lmax[2]
                __inl_cheb_sweep_28_17_mg_vel_c5 = 182
                __inl_cheb_sweep_28_18_mg_vel_c5 = 1816
                __inl_cheb_sweep_28_19_mg_vel_c5 = 1002
                lmin_cheb_sweep_c28_mg_vel_c5 = __inl_cheb_sweep_28_3_mg_vel_c5 / cratio
                theta_cheb_sweep_c28_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_28_3_mg_vel_c5 + lmin_cheb_sweep_c28_mg_vel_c5)
                delta_cheb_sweep_c28_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_28_3_mg_vel_c5 - lmin_cheb_sweep_c28_mg_vel_c5)
                sig_cheb_sweep_c28_mg_vel_c5 = theta_cheb_sweep_c28_mg_vel_c5 / delta_cheb_sweep_c28_mg_vel_c5
                rho_cheb_sweep_c28_mg_vel_c5 = 1.0 / sig_cheb_sweep_c28_mg_vel_c5
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = 1:__inl_cheb_sweep_28_19_mg_vel_c5
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = 1:__inl_cheb_sweep_28_18_mg_vel_c5
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5]
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5)
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5)
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5)
                end
                for i_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = 1:__inl_cheb_sweep_28_19_mg_vel_c5
                    r1[i_residual_set_c1_cheb_sweep_c28_mg_vel_c5] = f1[i_residual_set_c1_cheb_sweep_c28_mg_vel_c5] - r1[i_residual_set_c1_cheb_sweep_c28_mg_vel_c5]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = 1:__inl_cheb_sweep_28_17_mg_vel_c5
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_vel_c5]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_vel_c5] = 0.0
                end
                for i_cheb_sweep_c28_mg_vel_c5 = 1:__inl_cheb_sweep_28_19_mg_vel_c5
                    e1[i_cheb_sweep_c28_mg_vel_c5] = r1[i_cheb_sweep_c28_mg_vel_c5] / (dg1[i_cheb_sweep_c28_mg_vel_c5] * theta_cheb_sweep_c28_mg_vel_c5)
                    u1[i_cheb_sweep_c28_mg_vel_c5] = u1[i_cheb_sweep_c28_mg_vel_c5] + e1[i_cheb_sweep_c28_mg_vel_c5]
                end
                for j_cheb_sweep_c28_mg_vel_c5 = 2:cdeg
                    rho1_cheb_sweep_c28_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c28_mg_vel_c5 - rho_cheb_sweep_c28_mg_vel_c5)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = 1:__inl_cheb_sweep_28_19_mg_vel_c5
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = 1:__inl_cheb_sweep_28_18_mg_vel_c5
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5]
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5)
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5)
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5)
                    end
                    for i_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = 1:__inl_cheb_sweep_28_19_mg_vel_c5
                        r1[i_residual_set_c2_cheb_sweep_c28_mg_vel_c5] = f1[i_residual_set_c2_cheb_sweep_c28_mg_vel_c5] - r1[i_residual_set_c2_cheb_sweep_c28_mg_vel_c5]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = 1:__inl_cheb_sweep_28_17_mg_vel_c5
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_vel_c5]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_vel_c5] = 0.0
                    end
                    for i2_cheb_sweep_c28_mg_vel_c5 = 1:__inl_cheb_sweep_28_19_mg_vel_c5
                        e1[i2_cheb_sweep_c28_mg_vel_c5] = rho1_cheb_sweep_c28_mg_vel_c5 * rho_cheb_sweep_c28_mg_vel_c5 * e1[i2_cheb_sweep_c28_mg_vel_c5] + (((2.0rho1_cheb_sweep_c28_mg_vel_c5) / delta_cheb_sweep_c28_mg_vel_c5) * r1[i2_cheb_sweep_c28_mg_vel_c5]) / dg1[i2_cheb_sweep_c28_mg_vel_c5]
                        u1[i2_cheb_sweep_c28_mg_vel_c5] = u1[i2_cheb_sweep_c28_mg_vel_c5] + e1[i2_cheb_sweep_c28_mg_vel_c5]
                    end
                    rho_cheb_sweep_c28_mg_vel_c5 = rho1_cheb_sweep_c28_mg_vel_c5
                end
            end
            __inl_prolong_set_29_3_mg_vel_c5 = 3820
            for i_prolong_set_c29_mg_vel_c5 = 1:__inl_prolong_set_29_3_mg_vel_c5
                p1_prolong_set_c29_mg_vel_c5 = par2[i_prolong_set_c29_mg_vel_c5, 1]
                p2_prolong_set_c29_mg_vel_c5 = par2[i_prolong_set_c29_mg_vel_c5, 2]
                e2[i_prolong_set_c29_mg_vel_c5] = 0.5 * (u1[p1_prolong_set_c29_mg_vel_c5] + u1[p2_prolong_set_c29_mg_vel_c5])
            end
            __inl_zero_at_30_3_mg_vel_c5 = 364
            for k_zero_at_c30_mg_vel_c5 = 1:__inl_zero_at_30_3_mg_vel_c5
                v_zero_at_c30_mg_vel_c5 = lv2[k_zero_at_c30_mg_vel_c5]
                e2[v_zero_at_c30_mg_vel_c5] = 0.0
            end
            __inl_add_to_31_3_mg_vel_c5 = 3820
            for i_add_to_c31_mg_vel_c5 = 1:__inl_add_to_31_3_mg_vel_c5
                u2[i_add_to_c31_mg_vel_c5] = u2[i_add_to_c31_mg_vel_c5] + e2[i_add_to_c31_mg_vel_c5]
            end
            for sc6_mg_vel_c5 = 1:nu2
                __inl_cheb_sweep_32_3_mg_vel_c5 = lmax[3]
                __inl_cheb_sweep_32_17_mg_vel_c5 = 364
                __inl_cheb_sweep_32_18_mg_vel_c5 = 7264
                __inl_cheb_sweep_32_19_mg_vel_c5 = 3820
                lmin_cheb_sweep_c32_mg_vel_c5 = __inl_cheb_sweep_32_3_mg_vel_c5 / cratio
                theta_cheb_sweep_c32_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_32_3_mg_vel_c5 + lmin_cheb_sweep_c32_mg_vel_c5)
                delta_cheb_sweep_c32_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_32_3_mg_vel_c5 - lmin_cheb_sweep_c32_mg_vel_c5)
                sig_cheb_sweep_c32_mg_vel_c5 = theta_cheb_sweep_c32_mg_vel_c5 / delta_cheb_sweep_c32_mg_vel_c5
                rho_cheb_sweep_c32_mg_vel_c5 = 1.0 / sig_cheb_sweep_c32_mg_vel_c5
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = 1:__inl_cheb_sweep_32_19_mg_vel_c5
                    r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] = a_v * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = 1:__inl_cheb_sweep_32_18_mg_vel_c5
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = b_v * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5]
                    r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] = r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5)
                    r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] = r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5)
                    r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] = r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5)
                end
                for i_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = 1:__inl_cheb_sweep_32_19_mg_vel_c5
                    r2[i_residual_set_c1_cheb_sweep_c32_mg_vel_c5] = f2[i_residual_set_c1_cheb_sweep_c32_mg_vel_c5] - r2[i_residual_set_c1_cheb_sweep_c32_mg_vel_c5]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = 1:__inl_cheb_sweep_32_17_mg_vel_c5
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = lv2[k_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_vel_c5]
                    r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_vel_c5] = 0.0
                end
                for i_cheb_sweep_c32_mg_vel_c5 = 1:__inl_cheb_sweep_32_19_mg_vel_c5
                    e2[i_cheb_sweep_c32_mg_vel_c5] = r2[i_cheb_sweep_c32_mg_vel_c5] / (dg2[i_cheb_sweep_c32_mg_vel_c5] * theta_cheb_sweep_c32_mg_vel_c5)
                    u2[i_cheb_sweep_c32_mg_vel_c5] = u2[i_cheb_sweep_c32_mg_vel_c5] + e2[i_cheb_sweep_c32_mg_vel_c5]
                end
                for j_cheb_sweep_c32_mg_vel_c5 = 2:cdeg
                    rho1_cheb_sweep_c32_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c32_mg_vel_c5 - rho_cheb_sweep_c32_mg_vel_c5)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = 1:__inl_cheb_sweep_32_19_mg_vel_c5
                        r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] = a_v * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = 1:__inl_cheb_sweep_32_18_mg_vel_c5
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = b_v * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5]
                        r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] = r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5)
                        r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] = r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5)
                        r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] = r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5)
                    end
                    for i_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = 1:__inl_cheb_sweep_32_19_mg_vel_c5
                        r2[i_residual_set_c2_cheb_sweep_c32_mg_vel_c5] = f2[i_residual_set_c2_cheb_sweep_c32_mg_vel_c5] - r2[i_residual_set_c2_cheb_sweep_c32_mg_vel_c5]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = 1:__inl_cheb_sweep_32_17_mg_vel_c5
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = lv2[k_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_vel_c5]
                        r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_vel_c5] = 0.0
                    end
                    for i2_cheb_sweep_c32_mg_vel_c5 = 1:__inl_cheb_sweep_32_19_mg_vel_c5
                        e2[i2_cheb_sweep_c32_mg_vel_c5] = rho1_cheb_sweep_c32_mg_vel_c5 * rho_cheb_sweep_c32_mg_vel_c5 * e2[i2_cheb_sweep_c32_mg_vel_c5] + (((2.0rho1_cheb_sweep_c32_mg_vel_c5) / delta_cheb_sweep_c32_mg_vel_c5) * r2[i2_cheb_sweep_c32_mg_vel_c5]) / dg2[i2_cheb_sweep_c32_mg_vel_c5]
                        u2[i2_cheb_sweep_c32_mg_vel_c5] = u2[i2_cheb_sweep_c32_mg_vel_c5] + e2[i2_cheb_sweep_c32_mg_vel_c5]
                    end
                    rho_cheb_sweep_c32_mg_vel_c5 = rho1_cheb_sweep_c32_mg_vel_c5
                end
            end
            __inl_prolong_set_33_3_mg_vel_c5 = 14904
            for i_prolong_set_c33_mg_vel_c5 = 1:__inl_prolong_set_33_3_mg_vel_c5
                p1_prolong_set_c33_mg_vel_c5 = par3[i_prolong_set_c33_mg_vel_c5, 1]
                p2_prolong_set_c33_mg_vel_c5 = par3[i_prolong_set_c33_mg_vel_c5, 2]
                e3[i_prolong_set_c33_mg_vel_c5] = 0.5 * (u2[p1_prolong_set_c33_mg_vel_c5] + u2[p2_prolong_set_c33_mg_vel_c5])
            end
            __inl_zero_at_34_3_mg_vel_c5 = 728
            for k_zero_at_c34_mg_vel_c5 = 1:__inl_zero_at_34_3_mg_vel_c5
                v_zero_at_c34_mg_vel_c5 = lv3[k_zero_at_c34_mg_vel_c5]
                e3[v_zero_at_c34_mg_vel_c5] = 0.0
            end
            __inl_add_to_35_3_mg_vel_c5 = 14904
            for i_add_to_c35_mg_vel_c5 = 1:__inl_add_to_35_3_mg_vel_c5
                sx[i_add_to_c35_mg_vel_c5] = sx[i_add_to_c35_mg_vel_c5] + e3[i_add_to_c35_mg_vel_c5]
            end
            for sc7_mg_vel_c5 = 1:nu2
                __inl_cheb_sweep_36_3_mg_vel_c5 = lmax[4]
                __inl_cheb_sweep_36_17_mg_vel_c5 = 728
                __inl_cheb_sweep_36_18_mg_vel_c5 = 29056
                __inl_cheb_sweep_36_19_mg_vel_c5 = 14904
                lmin_cheb_sweep_c36_mg_vel_c5 = __inl_cheb_sweep_36_3_mg_vel_c5 / cratio
                theta_cheb_sweep_c36_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_36_3_mg_vel_c5 + lmin_cheb_sweep_c36_mg_vel_c5)
                delta_cheb_sweep_c36_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_36_3_mg_vel_c5 - lmin_cheb_sweep_c36_mg_vel_c5)
                sig_cheb_sweep_c36_mg_vel_c5 = theta_cheb_sweep_c36_mg_vel_c5 / delta_cheb_sweep_c36_mg_vel_c5
                rho_cheb_sweep_c36_mg_vel_c5 = 1.0 / sig_cheb_sweep_c36_mg_vel_c5
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = 1:__inl_cheb_sweep_36_19_mg_vel_c5
                    r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] = a_v * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = 1:__inl_cheb_sweep_36_18_mg_vel_c5
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = b_v * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5]
                    r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] = r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5)
                    r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] = r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5)
                    r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] = r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5)
                end
                for i_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = 1:__inl_cheb_sweep_36_19_mg_vel_c5
                    r3[i_residual_set_c1_cheb_sweep_c36_mg_vel_c5] = fx[i_residual_set_c1_cheb_sweep_c36_mg_vel_c5] - r3[i_residual_set_c1_cheb_sweep_c36_mg_vel_c5]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = 1:__inl_cheb_sweep_36_17_mg_vel_c5
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = lv3[k_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_vel_c5]
                    r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_vel_c5] = 0.0
                end
                for i_cheb_sweep_c36_mg_vel_c5 = 1:__inl_cheb_sweep_36_19_mg_vel_c5
                    e3[i_cheb_sweep_c36_mg_vel_c5] = r3[i_cheb_sweep_c36_mg_vel_c5] / (dg3[i_cheb_sweep_c36_mg_vel_c5] * theta_cheb_sweep_c36_mg_vel_c5)
                    sx[i_cheb_sweep_c36_mg_vel_c5] = sx[i_cheb_sweep_c36_mg_vel_c5] + e3[i_cheb_sweep_c36_mg_vel_c5]
                end
                for j_cheb_sweep_c36_mg_vel_c5 = 2:cdeg
                    rho1_cheb_sweep_c36_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c36_mg_vel_c5 - rho_cheb_sweep_c36_mg_vel_c5)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = 1:__inl_cheb_sweep_36_19_mg_vel_c5
                        r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] = a_v * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = 1:__inl_cheb_sweep_36_18_mg_vel_c5
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = b_v * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5]
                        r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] = r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5)
                        r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] = r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5)
                        r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] = r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5)
                    end
                    for i_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = 1:__inl_cheb_sweep_36_19_mg_vel_c5
                        r3[i_residual_set_c2_cheb_sweep_c36_mg_vel_c5] = fx[i_residual_set_c2_cheb_sweep_c36_mg_vel_c5] - r3[i_residual_set_c2_cheb_sweep_c36_mg_vel_c5]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = 1:__inl_cheb_sweep_36_17_mg_vel_c5
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = lv3[k_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_vel_c5]
                        r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_vel_c5] = 0.0
                    end
                    for i2_cheb_sweep_c36_mg_vel_c5 = 1:__inl_cheb_sweep_36_19_mg_vel_c5
                        e3[i2_cheb_sweep_c36_mg_vel_c5] = rho1_cheb_sweep_c36_mg_vel_c5 * rho_cheb_sweep_c36_mg_vel_c5 * e3[i2_cheb_sweep_c36_mg_vel_c5] + (((2.0rho1_cheb_sweep_c36_mg_vel_c5) / delta_cheb_sweep_c36_mg_vel_c5) * r3[i2_cheb_sweep_c36_mg_vel_c5]) / dg3[i2_cheb_sweep_c36_mg_vel_c5]
                        sx[i2_cheb_sweep_c36_mg_vel_c5] = sx[i2_cheb_sweep_c36_mg_vel_c5] + e3[i2_cheb_sweep_c36_mg_vel_c5]
                    end
                    rho_cheb_sweep_c36_mg_vel_c5 = rho1_cheb_sweep_c36_mg_vel_c5
                end
            end
            __inl_residual_set_37_11_mg_vel_c5 = 728
            __inl_residual_set_37_12_mg_vel_c5 = 29056
            __inl_residual_set_37_13_mg_vel_c5 = 14904
            for i_helm_apply_c1_residual_set_c37_mg_vel_c5 = 1:__inl_residual_set_37_13_mg_vel_c5
                r3[i_helm_apply_c1_residual_set_c37_mg_vel_c5] = a_v * m3[i_helm_apply_c1_residual_set_c37_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c37_mg_vel_c5]
            end
            for c_helm_apply_c1_residual_set_c37_mg_vel_c5 = 1:__inl_residual_set_37_12_mg_vel_c5
                n1_helm_apply_c1_residual_set_c37_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 1]
                n2_helm_apply_c1_residual_set_c37_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 2]
                n3_helm_apply_c1_residual_set_c37_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 3]
                ux_helm_apply_c1_residual_set_c37_mg_vel_c5 = gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c37_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c37_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c37_mg_vel_c5]
                uy_helm_apply_c1_residual_set_c37_mg_vel_c5 = gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c37_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c37_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c37_mg_vel_c5]
                w_helm_apply_c1_residual_set_c37_mg_vel_c5 = b_v * area3[c_helm_apply_c1_residual_set_c37_mg_vel_c5]
                r3[n1_helm_apply_c1_residual_set_c37_mg_vel_c5] = r3[n1_helm_apply_c1_residual_set_c37_mg_vel_c5] + w_helm_apply_c1_residual_set_c37_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c37_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c37_mg_vel_c5)
                r3[n2_helm_apply_c1_residual_set_c37_mg_vel_c5] = r3[n2_helm_apply_c1_residual_set_c37_mg_vel_c5] + w_helm_apply_c1_residual_set_c37_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c37_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c37_mg_vel_c5)
                r3[n3_helm_apply_c1_residual_set_c37_mg_vel_c5] = r3[n3_helm_apply_c1_residual_set_c37_mg_vel_c5] + w_helm_apply_c1_residual_set_c37_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c37_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c37_mg_vel_c5)
            end
            for i_residual_set_c37_mg_vel_c5 = 1:__inl_residual_set_37_13_mg_vel_c5
                r3[i_residual_set_c37_mg_vel_c5] = fx[i_residual_set_c37_mg_vel_c5] - r3[i_residual_set_c37_mg_vel_c5]
            end
            for k_zero_at_c2_residual_set_c37_mg_vel_c5 = 1:__inl_residual_set_37_11_mg_vel_c5
                v_zero_at_c2_residual_set_c37_mg_vel_c5 = lv3[k_zero_at_c2_residual_set_c37_mg_vel_c5]
                r3[v_zero_at_c2_residual_set_c37_mg_vel_c5] = 0.0
            end
            __inl_sqnorm_set_38_2_mg_vel_c5 = 14904
            rnv[1] = 0.0
            for i_sqnorm_set_c38_mg_vel_c5 = 1:__inl_sqnorm_set_38_2_mg_vel_c5
                rnv[1] = rnv[1] + r3[i_sqnorm_set_c38_mg_vel_c5] * r3[i_sqnorm_set_c38_mg_vel_c5]
            end
            rn_mg_vel_c5 = rnv[1]
            nitx[1] = nitx[1] + 1.0
        end
    end
    __inl_diag_set_1_5_mg_vel_c6 = 274
    for i_diag_set_c1_mg_vel_c6 = 1:__inl_diag_set_1_5_mg_vel_c6
        dg0[i_diag_set_c1_mg_vel_c6] = a_v * m0[i_diag_set_c1_mg_vel_c6] + b_v * kd0[i_diag_set_c1_mg_vel_c6]
    end
    __inl_diag_set_2_5_mg_vel_c6 = 1002
    for i_diag_set_c2_mg_vel_c6 = 1:__inl_diag_set_2_5_mg_vel_c6
        dg1[i_diag_set_c2_mg_vel_c6] = a_v * m1[i_diag_set_c2_mg_vel_c6] + b_v * kd1[i_diag_set_c2_mg_vel_c6]
    end
    __inl_diag_set_3_5_mg_vel_c6 = 3820
    for i_diag_set_c3_mg_vel_c6 = 1:__inl_diag_set_3_5_mg_vel_c6
        dg2[i_diag_set_c3_mg_vel_c6] = a_v * m2[i_diag_set_c3_mg_vel_c6] + b_v * kd2[i_diag_set_c3_mg_vel_c6]
    end
    __inl_diag_set_4_5_mg_vel_c6 = 14904
    for i_diag_set_c4_mg_vel_c6 = 1:__inl_diag_set_4_5_mg_vel_c6
        dg3[i_diag_set_c4_mg_vel_c6] = a_v * m3[i_diag_set_c4_mg_vel_c6] + b_v * kd3[i_diag_set_c4_mg_vel_c6]
    end
    __inl_zero_at_5_3_mg_vel_c6 = 728
    for k_zero_at_c5_mg_vel_c6 = 1:__inl_zero_at_5_3_mg_vel_c6
        v_zero_at_c5_mg_vel_c6 = lv3[k_zero_at_c5_mg_vel_c6]
        fy[v_zero_at_c5_mg_vel_c6] = 0.0
    end
    __inl_sqnorm_set_6_2_mg_vel_c6 = 14904
    rnv[1] = 0.0
    for i_sqnorm_set_c6_mg_vel_c6 = 1:__inl_sqnorm_set_6_2_mg_vel_c6
        rnv[1] = rnv[1] + fy[i_sqnorm_set_c6_mg_vel_c6] * fy[i_sqnorm_set_c6_mg_vel_c6]
    end
    tolsq_mg_vel_c6 = rtol * rtol * rnv[1] + atol * atol
    __inl_residual_set_7_11_mg_vel_c6 = 728
    __inl_residual_set_7_12_mg_vel_c6 = 29056
    __inl_residual_set_7_13_mg_vel_c6 = 14904
    for i_helm_apply_c1_residual_set_c7_mg_vel_c6 = 1:__inl_residual_set_7_13_mg_vel_c6
        r3[i_helm_apply_c1_residual_set_c7_mg_vel_c6] = a_v * m3[i_helm_apply_c1_residual_set_c7_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c7_mg_vel_c6]
    end
    for c_helm_apply_c1_residual_set_c7_mg_vel_c6 = 1:__inl_residual_set_7_12_mg_vel_c6
        n1_helm_apply_c1_residual_set_c7_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 1]
        n2_helm_apply_c1_residual_set_c7_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 2]
        n3_helm_apply_c1_residual_set_c7_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 3]
        ux_helm_apply_c1_residual_set_c7_mg_vel_c6 = gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c7_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c7_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c7_mg_vel_c6]
        uy_helm_apply_c1_residual_set_c7_mg_vel_c6 = gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c7_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c7_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c7_mg_vel_c6]
        w_helm_apply_c1_residual_set_c7_mg_vel_c6 = b_v * area3[c_helm_apply_c1_residual_set_c7_mg_vel_c6]
        r3[n1_helm_apply_c1_residual_set_c7_mg_vel_c6] = r3[n1_helm_apply_c1_residual_set_c7_mg_vel_c6] + w_helm_apply_c1_residual_set_c7_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c7_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c7_mg_vel_c6)
        r3[n2_helm_apply_c1_residual_set_c7_mg_vel_c6] = r3[n2_helm_apply_c1_residual_set_c7_mg_vel_c6] + w_helm_apply_c1_residual_set_c7_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c7_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c7_mg_vel_c6)
        r3[n3_helm_apply_c1_residual_set_c7_mg_vel_c6] = r3[n3_helm_apply_c1_residual_set_c7_mg_vel_c6] + w_helm_apply_c1_residual_set_c7_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c7_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c7_mg_vel_c6)
    end
    for i_residual_set_c7_mg_vel_c6 = 1:__inl_residual_set_7_13_mg_vel_c6
        r3[i_residual_set_c7_mg_vel_c6] = fy[i_residual_set_c7_mg_vel_c6] - r3[i_residual_set_c7_mg_vel_c6]
    end
    for k_zero_at_c2_residual_set_c7_mg_vel_c6 = 1:__inl_residual_set_7_11_mg_vel_c6
        v_zero_at_c2_residual_set_c7_mg_vel_c6 = lv3[k_zero_at_c2_residual_set_c7_mg_vel_c6]
        r3[v_zero_at_c2_residual_set_c7_mg_vel_c6] = 0.0
    end
    __inl_sqnorm_set_8_2_mg_vel_c6 = 14904
    rnv[1] = 0.0
    for i_sqnorm_set_c8_mg_vel_c6 = 1:__inl_sqnorm_set_8_2_mg_vel_c6
        rnv[1] = rnv[1] + r3[i_sqnorm_set_c8_mg_vel_c6] * r3[i_sqnorm_set_c8_mg_vel_c6]
    end
    rn_mg_vel_c6 = rnv[1]
    nity[1] = 0.0
    for kk_mg_vel_c6 = 1:maxit
        if rn_mg_vel_c6 > tolsq_mg_vel_c6
            for sa1_mg_vel_c6 = 1:nu1
                __inl_cheb_sweep_9_3_mg_vel_c6 = lmax[4]
                __inl_cheb_sweep_9_17_mg_vel_c6 = 728
                __inl_cheb_sweep_9_18_mg_vel_c6 = 29056
                __inl_cheb_sweep_9_19_mg_vel_c6 = 14904
                lmin_cheb_sweep_c9_mg_vel_c6 = __inl_cheb_sweep_9_3_mg_vel_c6 / cratio
                theta_cheb_sweep_c9_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_9_3_mg_vel_c6 + lmin_cheb_sweep_c9_mg_vel_c6)
                delta_cheb_sweep_c9_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_9_3_mg_vel_c6 - lmin_cheb_sweep_c9_mg_vel_c6)
                sig_cheb_sweep_c9_mg_vel_c6 = theta_cheb_sweep_c9_mg_vel_c6 / delta_cheb_sweep_c9_mg_vel_c6
                rho_cheb_sweep_c9_mg_vel_c6 = 1.0 / sig_cheb_sweep_c9_mg_vel_c6
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = 1:__inl_cheb_sweep_9_19_mg_vel_c6
                    r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] = a_v * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = 1:__inl_cheb_sweep_9_18_mg_vel_c6
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = b_v * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6]
                    r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] = r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6)
                    r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] = r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6)
                    r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] = r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6)
                end
                for i_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = 1:__inl_cheb_sweep_9_19_mg_vel_c6
                    r3[i_residual_set_c1_cheb_sweep_c9_mg_vel_c6] = fy[i_residual_set_c1_cheb_sweep_c9_mg_vel_c6] - r3[i_residual_set_c1_cheb_sweep_c9_mg_vel_c6]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = 1:__inl_cheb_sweep_9_17_mg_vel_c6
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = lv3[k_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_vel_c6]
                    r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_vel_c6] = 0.0
                end
                for i_cheb_sweep_c9_mg_vel_c6 = 1:__inl_cheb_sweep_9_19_mg_vel_c6
                    e3[i_cheb_sweep_c9_mg_vel_c6] = r3[i_cheb_sweep_c9_mg_vel_c6] / (dg3[i_cheb_sweep_c9_mg_vel_c6] * theta_cheb_sweep_c9_mg_vel_c6)
                    sy[i_cheb_sweep_c9_mg_vel_c6] = sy[i_cheb_sweep_c9_mg_vel_c6] + e3[i_cheb_sweep_c9_mg_vel_c6]
                end
                for j_cheb_sweep_c9_mg_vel_c6 = 2:cdeg
                    rho1_cheb_sweep_c9_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c9_mg_vel_c6 - rho_cheb_sweep_c9_mg_vel_c6)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = 1:__inl_cheb_sweep_9_19_mg_vel_c6
                        r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] = a_v * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = 1:__inl_cheb_sweep_9_18_mg_vel_c6
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = b_v * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6]
                        r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] = r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6)
                        r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] = r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6)
                        r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] = r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6)
                    end
                    for i_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = 1:__inl_cheb_sweep_9_19_mg_vel_c6
                        r3[i_residual_set_c2_cheb_sweep_c9_mg_vel_c6] = fy[i_residual_set_c2_cheb_sweep_c9_mg_vel_c6] - r3[i_residual_set_c2_cheb_sweep_c9_mg_vel_c6]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = 1:__inl_cheb_sweep_9_17_mg_vel_c6
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = lv3[k_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_vel_c6]
                        r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_vel_c6] = 0.0
                    end
                    for i2_cheb_sweep_c9_mg_vel_c6 = 1:__inl_cheb_sweep_9_19_mg_vel_c6
                        e3[i2_cheb_sweep_c9_mg_vel_c6] = rho1_cheb_sweep_c9_mg_vel_c6 * rho_cheb_sweep_c9_mg_vel_c6 * e3[i2_cheb_sweep_c9_mg_vel_c6] + (((2.0rho1_cheb_sweep_c9_mg_vel_c6) / delta_cheb_sweep_c9_mg_vel_c6) * r3[i2_cheb_sweep_c9_mg_vel_c6]) / dg3[i2_cheb_sweep_c9_mg_vel_c6]
                        sy[i2_cheb_sweep_c9_mg_vel_c6] = sy[i2_cheb_sweep_c9_mg_vel_c6] + e3[i2_cheb_sweep_c9_mg_vel_c6]
                    end
                    rho_cheb_sweep_c9_mg_vel_c6 = rho1_cheb_sweep_c9_mg_vel_c6
                end
            end
            __inl_residual_set_10_11_mg_vel_c6 = 728
            __inl_residual_set_10_12_mg_vel_c6 = 29056
            __inl_residual_set_10_13_mg_vel_c6 = 14904
            for i_helm_apply_c1_residual_set_c10_mg_vel_c6 = 1:__inl_residual_set_10_13_mg_vel_c6
                r3[i_helm_apply_c1_residual_set_c10_mg_vel_c6] = a_v * m3[i_helm_apply_c1_residual_set_c10_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c10_mg_vel_c6]
            end
            for c_helm_apply_c1_residual_set_c10_mg_vel_c6 = 1:__inl_residual_set_10_12_mg_vel_c6
                n1_helm_apply_c1_residual_set_c10_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 1]
                n2_helm_apply_c1_residual_set_c10_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 2]
                n3_helm_apply_c1_residual_set_c10_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 3]
                ux_helm_apply_c1_residual_set_c10_mg_vel_c6 = gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c10_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c10_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c10_mg_vel_c6]
                uy_helm_apply_c1_residual_set_c10_mg_vel_c6 = gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c10_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c10_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c10_mg_vel_c6]
                w_helm_apply_c1_residual_set_c10_mg_vel_c6 = b_v * area3[c_helm_apply_c1_residual_set_c10_mg_vel_c6]
                r3[n1_helm_apply_c1_residual_set_c10_mg_vel_c6] = r3[n1_helm_apply_c1_residual_set_c10_mg_vel_c6] + w_helm_apply_c1_residual_set_c10_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c10_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c10_mg_vel_c6)
                r3[n2_helm_apply_c1_residual_set_c10_mg_vel_c6] = r3[n2_helm_apply_c1_residual_set_c10_mg_vel_c6] + w_helm_apply_c1_residual_set_c10_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c10_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c10_mg_vel_c6)
                r3[n3_helm_apply_c1_residual_set_c10_mg_vel_c6] = r3[n3_helm_apply_c1_residual_set_c10_mg_vel_c6] + w_helm_apply_c1_residual_set_c10_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c10_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c10_mg_vel_c6)
            end
            for i_residual_set_c10_mg_vel_c6 = 1:__inl_residual_set_10_13_mg_vel_c6
                r3[i_residual_set_c10_mg_vel_c6] = fy[i_residual_set_c10_mg_vel_c6] - r3[i_residual_set_c10_mg_vel_c6]
            end
            for k_zero_at_c2_residual_set_c10_mg_vel_c6 = 1:__inl_residual_set_10_11_mg_vel_c6
                v_zero_at_c2_residual_set_c10_mg_vel_c6 = lv3[k_zero_at_c2_residual_set_c10_mg_vel_c6]
                r3[v_zero_at_c2_residual_set_c10_mg_vel_c6] = 0.0
            end
            __inl_restrict_to_11_3_mg_vel_c6 = 14904
            __inl_restrict_to_11_4_mg_vel_c6 = 3820
            for j_restrict_to_c11_mg_vel_c6 = 1:__inl_restrict_to_11_4_mg_vel_c6
                f2[j_restrict_to_c11_mg_vel_c6] = 0.0
            end
            for i_restrict_to_c11_mg_vel_c6 = 1:__inl_restrict_to_11_3_mg_vel_c6
                p1_restrict_to_c11_mg_vel_c6 = par3[i_restrict_to_c11_mg_vel_c6, 1]
                p2_restrict_to_c11_mg_vel_c6 = par3[i_restrict_to_c11_mg_vel_c6, 2]
                h_restrict_to_c11_mg_vel_c6 = 0.5 * r3[i_restrict_to_c11_mg_vel_c6]
                f2[p1_restrict_to_c11_mg_vel_c6] = f2[p1_restrict_to_c11_mg_vel_c6] + h_restrict_to_c11_mg_vel_c6
                f2[p2_restrict_to_c11_mg_vel_c6] = f2[p2_restrict_to_c11_mg_vel_c6] + h_restrict_to_c11_mg_vel_c6
            end
            __inl_zero_at_12_3_mg_vel_c6 = 364
            for k_zero_at_c12_mg_vel_c6 = 1:__inl_zero_at_12_3_mg_vel_c6
                v_zero_at_c12_mg_vel_c6 = lv2[k_zero_at_c12_mg_vel_c6]
                f2[v_zero_at_c12_mg_vel_c6] = 0.0
            end
            __inl_fill_zero_13_2_mg_vel_c6 = 3820
            for i_fill_zero_c13_mg_vel_c6 = 1:__inl_fill_zero_13_2_mg_vel_c6
                u2[i_fill_zero_c13_mg_vel_c6] = 0.0
            end
            for sa2_mg_vel_c6 = 1:nu1
                __inl_cheb_sweep_14_3_mg_vel_c6 = lmax[3]
                __inl_cheb_sweep_14_17_mg_vel_c6 = 364
                __inl_cheb_sweep_14_18_mg_vel_c6 = 7264
                __inl_cheb_sweep_14_19_mg_vel_c6 = 3820
                lmin_cheb_sweep_c14_mg_vel_c6 = __inl_cheb_sweep_14_3_mg_vel_c6 / cratio
                theta_cheb_sweep_c14_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_14_3_mg_vel_c6 + lmin_cheb_sweep_c14_mg_vel_c6)
                delta_cheb_sweep_c14_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_14_3_mg_vel_c6 - lmin_cheb_sweep_c14_mg_vel_c6)
                sig_cheb_sweep_c14_mg_vel_c6 = theta_cheb_sweep_c14_mg_vel_c6 / delta_cheb_sweep_c14_mg_vel_c6
                rho_cheb_sweep_c14_mg_vel_c6 = 1.0 / sig_cheb_sweep_c14_mg_vel_c6
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = 1:__inl_cheb_sweep_14_19_mg_vel_c6
                    r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] = a_v * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = 1:__inl_cheb_sweep_14_18_mg_vel_c6
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = b_v * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6]
                    r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] = r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6)
                    r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] = r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6)
                    r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] = r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6)
                end
                for i_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = 1:__inl_cheb_sweep_14_19_mg_vel_c6
                    r2[i_residual_set_c1_cheb_sweep_c14_mg_vel_c6] = f2[i_residual_set_c1_cheb_sweep_c14_mg_vel_c6] - r2[i_residual_set_c1_cheb_sweep_c14_mg_vel_c6]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = 1:__inl_cheb_sweep_14_17_mg_vel_c6
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = lv2[k_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_vel_c6]
                    r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_vel_c6] = 0.0
                end
                for i_cheb_sweep_c14_mg_vel_c6 = 1:__inl_cheb_sweep_14_19_mg_vel_c6
                    e2[i_cheb_sweep_c14_mg_vel_c6] = r2[i_cheb_sweep_c14_mg_vel_c6] / (dg2[i_cheb_sweep_c14_mg_vel_c6] * theta_cheb_sweep_c14_mg_vel_c6)
                    u2[i_cheb_sweep_c14_mg_vel_c6] = u2[i_cheb_sweep_c14_mg_vel_c6] + e2[i_cheb_sweep_c14_mg_vel_c6]
                end
                for j_cheb_sweep_c14_mg_vel_c6 = 2:cdeg
                    rho1_cheb_sweep_c14_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c14_mg_vel_c6 - rho_cheb_sweep_c14_mg_vel_c6)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = 1:__inl_cheb_sweep_14_19_mg_vel_c6
                        r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] = a_v * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = 1:__inl_cheb_sweep_14_18_mg_vel_c6
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = b_v * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6]
                        r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] = r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6)
                        r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] = r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6)
                        r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] = r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6)
                    end
                    for i_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = 1:__inl_cheb_sweep_14_19_mg_vel_c6
                        r2[i_residual_set_c2_cheb_sweep_c14_mg_vel_c6] = f2[i_residual_set_c2_cheb_sweep_c14_mg_vel_c6] - r2[i_residual_set_c2_cheb_sweep_c14_mg_vel_c6]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = 1:__inl_cheb_sweep_14_17_mg_vel_c6
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = lv2[k_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_vel_c6]
                        r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_vel_c6] = 0.0
                    end
                    for i2_cheb_sweep_c14_mg_vel_c6 = 1:__inl_cheb_sweep_14_19_mg_vel_c6
                        e2[i2_cheb_sweep_c14_mg_vel_c6] = rho1_cheb_sweep_c14_mg_vel_c6 * rho_cheb_sweep_c14_mg_vel_c6 * e2[i2_cheb_sweep_c14_mg_vel_c6] + (((2.0rho1_cheb_sweep_c14_mg_vel_c6) / delta_cheb_sweep_c14_mg_vel_c6) * r2[i2_cheb_sweep_c14_mg_vel_c6]) / dg2[i2_cheb_sweep_c14_mg_vel_c6]
                        u2[i2_cheb_sweep_c14_mg_vel_c6] = u2[i2_cheb_sweep_c14_mg_vel_c6] + e2[i2_cheb_sweep_c14_mg_vel_c6]
                    end
                    rho_cheb_sweep_c14_mg_vel_c6 = rho1_cheb_sweep_c14_mg_vel_c6
                end
            end
            __inl_residual_set_15_11_mg_vel_c6 = 364
            __inl_residual_set_15_12_mg_vel_c6 = 7264
            __inl_residual_set_15_13_mg_vel_c6 = 3820
            for i_helm_apply_c1_residual_set_c15_mg_vel_c6 = 1:__inl_residual_set_15_13_mg_vel_c6
                r2[i_helm_apply_c1_residual_set_c15_mg_vel_c6] = a_v * m2[i_helm_apply_c1_residual_set_c15_mg_vel_c6] * u2[i_helm_apply_c1_residual_set_c15_mg_vel_c6]
            end
            for c_helm_apply_c1_residual_set_c15_mg_vel_c6 = 1:__inl_residual_set_15_12_mg_vel_c6
                n1_helm_apply_c1_residual_set_c15_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 1]
                n2_helm_apply_c1_residual_set_c15_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 2]
                n3_helm_apply_c1_residual_set_c15_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 3]
                ux_helm_apply_c1_residual_set_c15_mg_vel_c6 = gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c15_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c15_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c15_mg_vel_c6]
                uy_helm_apply_c1_residual_set_c15_mg_vel_c6 = gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c15_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c15_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c15_mg_vel_c6]
                w_helm_apply_c1_residual_set_c15_mg_vel_c6 = b_v * area2[c_helm_apply_c1_residual_set_c15_mg_vel_c6]
                r2[n1_helm_apply_c1_residual_set_c15_mg_vel_c6] = r2[n1_helm_apply_c1_residual_set_c15_mg_vel_c6] + w_helm_apply_c1_residual_set_c15_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c15_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c15_mg_vel_c6)
                r2[n2_helm_apply_c1_residual_set_c15_mg_vel_c6] = r2[n2_helm_apply_c1_residual_set_c15_mg_vel_c6] + w_helm_apply_c1_residual_set_c15_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c15_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c15_mg_vel_c6)
                r2[n3_helm_apply_c1_residual_set_c15_mg_vel_c6] = r2[n3_helm_apply_c1_residual_set_c15_mg_vel_c6] + w_helm_apply_c1_residual_set_c15_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c15_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c15_mg_vel_c6)
            end
            for i_residual_set_c15_mg_vel_c6 = 1:__inl_residual_set_15_13_mg_vel_c6
                r2[i_residual_set_c15_mg_vel_c6] = f2[i_residual_set_c15_mg_vel_c6] - r2[i_residual_set_c15_mg_vel_c6]
            end
            for k_zero_at_c2_residual_set_c15_mg_vel_c6 = 1:__inl_residual_set_15_11_mg_vel_c6
                v_zero_at_c2_residual_set_c15_mg_vel_c6 = lv2[k_zero_at_c2_residual_set_c15_mg_vel_c6]
                r2[v_zero_at_c2_residual_set_c15_mg_vel_c6] = 0.0
            end
            __inl_restrict_to_16_3_mg_vel_c6 = 3820
            __inl_restrict_to_16_4_mg_vel_c6 = 1002
            for j_restrict_to_c16_mg_vel_c6 = 1:__inl_restrict_to_16_4_mg_vel_c6
                f1[j_restrict_to_c16_mg_vel_c6] = 0.0
            end
            for i_restrict_to_c16_mg_vel_c6 = 1:__inl_restrict_to_16_3_mg_vel_c6
                p1_restrict_to_c16_mg_vel_c6 = par2[i_restrict_to_c16_mg_vel_c6, 1]
                p2_restrict_to_c16_mg_vel_c6 = par2[i_restrict_to_c16_mg_vel_c6, 2]
                h_restrict_to_c16_mg_vel_c6 = 0.5 * r2[i_restrict_to_c16_mg_vel_c6]
                f1[p1_restrict_to_c16_mg_vel_c6] = f1[p1_restrict_to_c16_mg_vel_c6] + h_restrict_to_c16_mg_vel_c6
                f1[p2_restrict_to_c16_mg_vel_c6] = f1[p2_restrict_to_c16_mg_vel_c6] + h_restrict_to_c16_mg_vel_c6
            end
            __inl_zero_at_17_3_mg_vel_c6 = 182
            for k_zero_at_c17_mg_vel_c6 = 1:__inl_zero_at_17_3_mg_vel_c6
                v_zero_at_c17_mg_vel_c6 = lv1[k_zero_at_c17_mg_vel_c6]
                f1[v_zero_at_c17_mg_vel_c6] = 0.0
            end
            __inl_fill_zero_18_2_mg_vel_c6 = 1002
            for i_fill_zero_c18_mg_vel_c6 = 1:__inl_fill_zero_18_2_mg_vel_c6
                u1[i_fill_zero_c18_mg_vel_c6] = 0.0
            end
            for sa3_mg_vel_c6 = 1:nu1
                __inl_cheb_sweep_19_3_mg_vel_c6 = lmax[2]
                __inl_cheb_sweep_19_17_mg_vel_c6 = 182
                __inl_cheb_sweep_19_18_mg_vel_c6 = 1816
                __inl_cheb_sweep_19_19_mg_vel_c6 = 1002
                lmin_cheb_sweep_c19_mg_vel_c6 = __inl_cheb_sweep_19_3_mg_vel_c6 / cratio
                theta_cheb_sweep_c19_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_19_3_mg_vel_c6 + lmin_cheb_sweep_c19_mg_vel_c6)
                delta_cheb_sweep_c19_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_19_3_mg_vel_c6 - lmin_cheb_sweep_c19_mg_vel_c6)
                sig_cheb_sweep_c19_mg_vel_c6 = theta_cheb_sweep_c19_mg_vel_c6 / delta_cheb_sweep_c19_mg_vel_c6
                rho_cheb_sweep_c19_mg_vel_c6 = 1.0 / sig_cheb_sweep_c19_mg_vel_c6
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = 1:__inl_cheb_sweep_19_19_mg_vel_c6
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = 1:__inl_cheb_sweep_19_18_mg_vel_c6
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6]
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6)
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6)
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6)
                end
                for i_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = 1:__inl_cheb_sweep_19_19_mg_vel_c6
                    r1[i_residual_set_c1_cheb_sweep_c19_mg_vel_c6] = f1[i_residual_set_c1_cheb_sweep_c19_mg_vel_c6] - r1[i_residual_set_c1_cheb_sweep_c19_mg_vel_c6]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = 1:__inl_cheb_sweep_19_17_mg_vel_c6
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_vel_c6]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_vel_c6] = 0.0
                end
                for i_cheb_sweep_c19_mg_vel_c6 = 1:__inl_cheb_sweep_19_19_mg_vel_c6
                    e1[i_cheb_sweep_c19_mg_vel_c6] = r1[i_cheb_sweep_c19_mg_vel_c6] / (dg1[i_cheb_sweep_c19_mg_vel_c6] * theta_cheb_sweep_c19_mg_vel_c6)
                    u1[i_cheb_sweep_c19_mg_vel_c6] = u1[i_cheb_sweep_c19_mg_vel_c6] + e1[i_cheb_sweep_c19_mg_vel_c6]
                end
                for j_cheb_sweep_c19_mg_vel_c6 = 2:cdeg
                    rho1_cheb_sweep_c19_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c19_mg_vel_c6 - rho_cheb_sweep_c19_mg_vel_c6)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = 1:__inl_cheb_sweep_19_19_mg_vel_c6
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = 1:__inl_cheb_sweep_19_18_mg_vel_c6
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6]
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6)
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6)
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6)
                    end
                    for i_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = 1:__inl_cheb_sweep_19_19_mg_vel_c6
                        r1[i_residual_set_c2_cheb_sweep_c19_mg_vel_c6] = f1[i_residual_set_c2_cheb_sweep_c19_mg_vel_c6] - r1[i_residual_set_c2_cheb_sweep_c19_mg_vel_c6]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = 1:__inl_cheb_sweep_19_17_mg_vel_c6
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_vel_c6]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_vel_c6] = 0.0
                    end
                    for i2_cheb_sweep_c19_mg_vel_c6 = 1:__inl_cheb_sweep_19_19_mg_vel_c6
                        e1[i2_cheb_sweep_c19_mg_vel_c6] = rho1_cheb_sweep_c19_mg_vel_c6 * rho_cheb_sweep_c19_mg_vel_c6 * e1[i2_cheb_sweep_c19_mg_vel_c6] + (((2.0rho1_cheb_sweep_c19_mg_vel_c6) / delta_cheb_sweep_c19_mg_vel_c6) * r1[i2_cheb_sweep_c19_mg_vel_c6]) / dg1[i2_cheb_sweep_c19_mg_vel_c6]
                        u1[i2_cheb_sweep_c19_mg_vel_c6] = u1[i2_cheb_sweep_c19_mg_vel_c6] + e1[i2_cheb_sweep_c19_mg_vel_c6]
                    end
                    rho_cheb_sweep_c19_mg_vel_c6 = rho1_cheb_sweep_c19_mg_vel_c6
                end
            end
            __inl_residual_set_20_11_mg_vel_c6 = 182
            __inl_residual_set_20_12_mg_vel_c6 = 1816
            __inl_residual_set_20_13_mg_vel_c6 = 1002
            for i_helm_apply_c1_residual_set_c20_mg_vel_c6 = 1:__inl_residual_set_20_13_mg_vel_c6
                r1[i_helm_apply_c1_residual_set_c20_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c20_mg_vel_c6] * u1[i_helm_apply_c1_residual_set_c20_mg_vel_c6]
            end
            for c_helm_apply_c1_residual_set_c20_mg_vel_c6 = 1:__inl_residual_set_20_12_mg_vel_c6
                n1_helm_apply_c1_residual_set_c20_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 1]
                n2_helm_apply_c1_residual_set_c20_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 2]
                n3_helm_apply_c1_residual_set_c20_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 3]
                ux_helm_apply_c1_residual_set_c20_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c20_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c20_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c20_mg_vel_c6]
                uy_helm_apply_c1_residual_set_c20_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c20_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c20_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c20_mg_vel_c6]
                w_helm_apply_c1_residual_set_c20_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c20_mg_vel_c6]
                r1[n1_helm_apply_c1_residual_set_c20_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c20_mg_vel_c6] + w_helm_apply_c1_residual_set_c20_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c20_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c20_mg_vel_c6)
                r1[n2_helm_apply_c1_residual_set_c20_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c20_mg_vel_c6] + w_helm_apply_c1_residual_set_c20_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c20_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c20_mg_vel_c6)
                r1[n3_helm_apply_c1_residual_set_c20_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c20_mg_vel_c6] + w_helm_apply_c1_residual_set_c20_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c20_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c20_mg_vel_c6)
            end
            for i_residual_set_c20_mg_vel_c6 = 1:__inl_residual_set_20_13_mg_vel_c6
                r1[i_residual_set_c20_mg_vel_c6] = f1[i_residual_set_c20_mg_vel_c6] - r1[i_residual_set_c20_mg_vel_c6]
            end
            for k_zero_at_c2_residual_set_c20_mg_vel_c6 = 1:__inl_residual_set_20_11_mg_vel_c6
                v_zero_at_c2_residual_set_c20_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c20_mg_vel_c6]
                r1[v_zero_at_c2_residual_set_c20_mg_vel_c6] = 0.0
            end
            __inl_restrict_to_21_3_mg_vel_c6 = 1002
            __inl_restrict_to_21_4_mg_vel_c6 = 274
            for j_restrict_to_c21_mg_vel_c6 = 1:__inl_restrict_to_21_4_mg_vel_c6
                f0[j_restrict_to_c21_mg_vel_c6] = 0.0
            end
            for i_restrict_to_c21_mg_vel_c6 = 1:__inl_restrict_to_21_3_mg_vel_c6
                p1_restrict_to_c21_mg_vel_c6 = par1[i_restrict_to_c21_mg_vel_c6, 1]
                p2_restrict_to_c21_mg_vel_c6 = par1[i_restrict_to_c21_mg_vel_c6, 2]
                h_restrict_to_c21_mg_vel_c6 = 0.5 * r1[i_restrict_to_c21_mg_vel_c6]
                f0[p1_restrict_to_c21_mg_vel_c6] = f0[p1_restrict_to_c21_mg_vel_c6] + h_restrict_to_c21_mg_vel_c6
                f0[p2_restrict_to_c21_mg_vel_c6] = f0[p2_restrict_to_c21_mg_vel_c6] + h_restrict_to_c21_mg_vel_c6
            end
            __inl_zero_at_22_3_mg_vel_c6 = 91
            for k_zero_at_c22_mg_vel_c6 = 1:__inl_zero_at_22_3_mg_vel_c6
                v_zero_at_c22_mg_vel_c6 = lv0[k_zero_at_c22_mg_vel_c6]
                f0[v_zero_at_c22_mg_vel_c6] = 0.0
            end
            __inl_fill_zero_23_2_mg_vel_c6 = 274
            for i_fill_zero_c23_mg_vel_c6 = 1:__inl_fill_zero_23_2_mg_vel_c6
                u0[i_fill_zero_c23_mg_vel_c6] = 0.0
            end
            for sb4_mg_vel_c6 = 1:ncs
                __inl_cheb_sweep_24_3_mg_vel_c6 = lmax[1]
                __inl_cheb_sweep_24_17_mg_vel_c6 = 91
                __inl_cheb_sweep_24_18_mg_vel_c6 = 454
                __inl_cheb_sweep_24_19_mg_vel_c6 = 274
                lmin_cheb_sweep_c24_mg_vel_c6 = __inl_cheb_sweep_24_3_mg_vel_c6 / cratio0
                theta_cheb_sweep_c24_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_24_3_mg_vel_c6 + lmin_cheb_sweep_c24_mg_vel_c6)
                delta_cheb_sweep_c24_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_24_3_mg_vel_c6 - lmin_cheb_sweep_c24_mg_vel_c6)
                sig_cheb_sweep_c24_mg_vel_c6 = theta_cheb_sweep_c24_mg_vel_c6 / delta_cheb_sweep_c24_mg_vel_c6
                rho_cheb_sweep_c24_mg_vel_c6 = 1.0 / sig_cheb_sweep_c24_mg_vel_c6
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = 1:__inl_cheb_sweep_24_19_mg_vel_c6
                    r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] = a_v * m0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] * u0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = 1:__inl_cheb_sweep_24_18_mg_vel_c6
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = b_v * area0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6]
                    r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] = r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6)
                    r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] = r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6)
                    r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] = r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6)
                end
                for i_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = 1:__inl_cheb_sweep_24_19_mg_vel_c6
                    r0[i_residual_set_c1_cheb_sweep_c24_mg_vel_c6] = f0[i_residual_set_c1_cheb_sweep_c24_mg_vel_c6] - r0[i_residual_set_c1_cheb_sweep_c24_mg_vel_c6]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = 1:__inl_cheb_sweep_24_17_mg_vel_c6
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = lv0[k_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_vel_c6]
                    r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_vel_c6] = 0.0
                end
                for i_cheb_sweep_c24_mg_vel_c6 = 1:__inl_cheb_sweep_24_19_mg_vel_c6
                    e0[i_cheb_sweep_c24_mg_vel_c6] = r0[i_cheb_sweep_c24_mg_vel_c6] / (dg0[i_cheb_sweep_c24_mg_vel_c6] * theta_cheb_sweep_c24_mg_vel_c6)
                    u0[i_cheb_sweep_c24_mg_vel_c6] = u0[i_cheb_sweep_c24_mg_vel_c6] + e0[i_cheb_sweep_c24_mg_vel_c6]
                end
                for j_cheb_sweep_c24_mg_vel_c6 = 2:cdeg0
                    rho1_cheb_sweep_c24_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c24_mg_vel_c6 - rho_cheb_sweep_c24_mg_vel_c6)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = 1:__inl_cheb_sweep_24_19_mg_vel_c6
                        r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] = a_v * m0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] * u0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = 1:__inl_cheb_sweep_24_18_mg_vel_c6
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = b_v * area0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6]
                        r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] = r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6)
                        r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] = r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6)
                        r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] = r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6)
                    end
                    for i_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = 1:__inl_cheb_sweep_24_19_mg_vel_c6
                        r0[i_residual_set_c2_cheb_sweep_c24_mg_vel_c6] = f0[i_residual_set_c2_cheb_sweep_c24_mg_vel_c6] - r0[i_residual_set_c2_cheb_sweep_c24_mg_vel_c6]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = 1:__inl_cheb_sweep_24_17_mg_vel_c6
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = lv0[k_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_vel_c6]
                        r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_vel_c6] = 0.0
                    end
                    for i2_cheb_sweep_c24_mg_vel_c6 = 1:__inl_cheb_sweep_24_19_mg_vel_c6
                        e0[i2_cheb_sweep_c24_mg_vel_c6] = rho1_cheb_sweep_c24_mg_vel_c6 * rho_cheb_sweep_c24_mg_vel_c6 * e0[i2_cheb_sweep_c24_mg_vel_c6] + (((2.0rho1_cheb_sweep_c24_mg_vel_c6) / delta_cheb_sweep_c24_mg_vel_c6) * r0[i2_cheb_sweep_c24_mg_vel_c6]) / dg0[i2_cheb_sweep_c24_mg_vel_c6]
                        u0[i2_cheb_sweep_c24_mg_vel_c6] = u0[i2_cheb_sweep_c24_mg_vel_c6] + e0[i2_cheb_sweep_c24_mg_vel_c6]
                    end
                    rho_cheb_sweep_c24_mg_vel_c6 = rho1_cheb_sweep_c24_mg_vel_c6
                end
            end
            __inl_prolong_set_25_3_mg_vel_c6 = 1002
            for i_prolong_set_c25_mg_vel_c6 = 1:__inl_prolong_set_25_3_mg_vel_c6
                p1_prolong_set_c25_mg_vel_c6 = par1[i_prolong_set_c25_mg_vel_c6, 1]
                p2_prolong_set_c25_mg_vel_c6 = par1[i_prolong_set_c25_mg_vel_c6, 2]
                e1[i_prolong_set_c25_mg_vel_c6] = 0.5 * (u0[p1_prolong_set_c25_mg_vel_c6] + u0[p2_prolong_set_c25_mg_vel_c6])
            end
            __inl_zero_at_26_3_mg_vel_c6 = 182
            for k_zero_at_c26_mg_vel_c6 = 1:__inl_zero_at_26_3_mg_vel_c6
                v_zero_at_c26_mg_vel_c6 = lv1[k_zero_at_c26_mg_vel_c6]
                e1[v_zero_at_c26_mg_vel_c6] = 0.0
            end
            __inl_add_to_27_3_mg_vel_c6 = 1002
            for i_add_to_c27_mg_vel_c6 = 1:__inl_add_to_27_3_mg_vel_c6
                u1[i_add_to_c27_mg_vel_c6] = u1[i_add_to_c27_mg_vel_c6] + e1[i_add_to_c27_mg_vel_c6]
            end
            for sc5_mg_vel_c6 = 1:nu2
                __inl_cheb_sweep_28_3_mg_vel_c6 = lmax[2]
                __inl_cheb_sweep_28_17_mg_vel_c6 = 182
                __inl_cheb_sweep_28_18_mg_vel_c6 = 1816
                __inl_cheb_sweep_28_19_mg_vel_c6 = 1002
                lmin_cheb_sweep_c28_mg_vel_c6 = __inl_cheb_sweep_28_3_mg_vel_c6 / cratio
                theta_cheb_sweep_c28_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_28_3_mg_vel_c6 + lmin_cheb_sweep_c28_mg_vel_c6)
                delta_cheb_sweep_c28_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_28_3_mg_vel_c6 - lmin_cheb_sweep_c28_mg_vel_c6)
                sig_cheb_sweep_c28_mg_vel_c6 = theta_cheb_sweep_c28_mg_vel_c6 / delta_cheb_sweep_c28_mg_vel_c6
                rho_cheb_sweep_c28_mg_vel_c6 = 1.0 / sig_cheb_sweep_c28_mg_vel_c6
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = 1:__inl_cheb_sweep_28_19_mg_vel_c6
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = 1:__inl_cheb_sweep_28_18_mg_vel_c6
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6]
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6)
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6)
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6)
                end
                for i_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = 1:__inl_cheb_sweep_28_19_mg_vel_c6
                    r1[i_residual_set_c1_cheb_sweep_c28_mg_vel_c6] = f1[i_residual_set_c1_cheb_sweep_c28_mg_vel_c6] - r1[i_residual_set_c1_cheb_sweep_c28_mg_vel_c6]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = 1:__inl_cheb_sweep_28_17_mg_vel_c6
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_vel_c6]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_vel_c6] = 0.0
                end
                for i_cheb_sweep_c28_mg_vel_c6 = 1:__inl_cheb_sweep_28_19_mg_vel_c6
                    e1[i_cheb_sweep_c28_mg_vel_c6] = r1[i_cheb_sweep_c28_mg_vel_c6] / (dg1[i_cheb_sweep_c28_mg_vel_c6] * theta_cheb_sweep_c28_mg_vel_c6)
                    u1[i_cheb_sweep_c28_mg_vel_c6] = u1[i_cheb_sweep_c28_mg_vel_c6] + e1[i_cheb_sweep_c28_mg_vel_c6]
                end
                for j_cheb_sweep_c28_mg_vel_c6 = 2:cdeg
                    rho1_cheb_sweep_c28_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c28_mg_vel_c6 - rho_cheb_sweep_c28_mg_vel_c6)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = 1:__inl_cheb_sweep_28_19_mg_vel_c6
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = 1:__inl_cheb_sweep_28_18_mg_vel_c6
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6]
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6)
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6)
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6)
                    end
                    for i_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = 1:__inl_cheb_sweep_28_19_mg_vel_c6
                        r1[i_residual_set_c2_cheb_sweep_c28_mg_vel_c6] = f1[i_residual_set_c2_cheb_sweep_c28_mg_vel_c6] - r1[i_residual_set_c2_cheb_sweep_c28_mg_vel_c6]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = 1:__inl_cheb_sweep_28_17_mg_vel_c6
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_vel_c6]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_vel_c6] = 0.0
                    end
                    for i2_cheb_sweep_c28_mg_vel_c6 = 1:__inl_cheb_sweep_28_19_mg_vel_c6
                        e1[i2_cheb_sweep_c28_mg_vel_c6] = rho1_cheb_sweep_c28_mg_vel_c6 * rho_cheb_sweep_c28_mg_vel_c6 * e1[i2_cheb_sweep_c28_mg_vel_c6] + (((2.0rho1_cheb_sweep_c28_mg_vel_c6) / delta_cheb_sweep_c28_mg_vel_c6) * r1[i2_cheb_sweep_c28_mg_vel_c6]) / dg1[i2_cheb_sweep_c28_mg_vel_c6]
                        u1[i2_cheb_sweep_c28_mg_vel_c6] = u1[i2_cheb_sweep_c28_mg_vel_c6] + e1[i2_cheb_sweep_c28_mg_vel_c6]
                    end
                    rho_cheb_sweep_c28_mg_vel_c6 = rho1_cheb_sweep_c28_mg_vel_c6
                end
            end
            __inl_prolong_set_29_3_mg_vel_c6 = 3820
            for i_prolong_set_c29_mg_vel_c6 = 1:__inl_prolong_set_29_3_mg_vel_c6
                p1_prolong_set_c29_mg_vel_c6 = par2[i_prolong_set_c29_mg_vel_c6, 1]
                p2_prolong_set_c29_mg_vel_c6 = par2[i_prolong_set_c29_mg_vel_c6, 2]
                e2[i_prolong_set_c29_mg_vel_c6] = 0.5 * (u1[p1_prolong_set_c29_mg_vel_c6] + u1[p2_prolong_set_c29_mg_vel_c6])
            end
            __inl_zero_at_30_3_mg_vel_c6 = 364
            for k_zero_at_c30_mg_vel_c6 = 1:__inl_zero_at_30_3_mg_vel_c6
                v_zero_at_c30_mg_vel_c6 = lv2[k_zero_at_c30_mg_vel_c6]
                e2[v_zero_at_c30_mg_vel_c6] = 0.0
            end
            __inl_add_to_31_3_mg_vel_c6 = 3820
            for i_add_to_c31_mg_vel_c6 = 1:__inl_add_to_31_3_mg_vel_c6
                u2[i_add_to_c31_mg_vel_c6] = u2[i_add_to_c31_mg_vel_c6] + e2[i_add_to_c31_mg_vel_c6]
            end
            for sc6_mg_vel_c6 = 1:nu2
                __inl_cheb_sweep_32_3_mg_vel_c6 = lmax[3]
                __inl_cheb_sweep_32_17_mg_vel_c6 = 364
                __inl_cheb_sweep_32_18_mg_vel_c6 = 7264
                __inl_cheb_sweep_32_19_mg_vel_c6 = 3820
                lmin_cheb_sweep_c32_mg_vel_c6 = __inl_cheb_sweep_32_3_mg_vel_c6 / cratio
                theta_cheb_sweep_c32_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_32_3_mg_vel_c6 + lmin_cheb_sweep_c32_mg_vel_c6)
                delta_cheb_sweep_c32_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_32_3_mg_vel_c6 - lmin_cheb_sweep_c32_mg_vel_c6)
                sig_cheb_sweep_c32_mg_vel_c6 = theta_cheb_sweep_c32_mg_vel_c6 / delta_cheb_sweep_c32_mg_vel_c6
                rho_cheb_sweep_c32_mg_vel_c6 = 1.0 / sig_cheb_sweep_c32_mg_vel_c6
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = 1:__inl_cheb_sweep_32_19_mg_vel_c6
                    r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] = a_v * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = 1:__inl_cheb_sweep_32_18_mg_vel_c6
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = b_v * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6]
                    r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] = r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6)
                    r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] = r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6)
                    r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] = r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6)
                end
                for i_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = 1:__inl_cheb_sweep_32_19_mg_vel_c6
                    r2[i_residual_set_c1_cheb_sweep_c32_mg_vel_c6] = f2[i_residual_set_c1_cheb_sweep_c32_mg_vel_c6] - r2[i_residual_set_c1_cheb_sweep_c32_mg_vel_c6]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = 1:__inl_cheb_sweep_32_17_mg_vel_c6
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = lv2[k_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_vel_c6]
                    r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_vel_c6] = 0.0
                end
                for i_cheb_sweep_c32_mg_vel_c6 = 1:__inl_cheb_sweep_32_19_mg_vel_c6
                    e2[i_cheb_sweep_c32_mg_vel_c6] = r2[i_cheb_sweep_c32_mg_vel_c6] / (dg2[i_cheb_sweep_c32_mg_vel_c6] * theta_cheb_sweep_c32_mg_vel_c6)
                    u2[i_cheb_sweep_c32_mg_vel_c6] = u2[i_cheb_sweep_c32_mg_vel_c6] + e2[i_cheb_sweep_c32_mg_vel_c6]
                end
                for j_cheb_sweep_c32_mg_vel_c6 = 2:cdeg
                    rho1_cheb_sweep_c32_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c32_mg_vel_c6 - rho_cheb_sweep_c32_mg_vel_c6)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = 1:__inl_cheb_sweep_32_19_mg_vel_c6
                        r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] = a_v * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = 1:__inl_cheb_sweep_32_18_mg_vel_c6
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = b_v * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6]
                        r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] = r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6)
                        r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] = r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6)
                        r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] = r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6)
                    end
                    for i_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = 1:__inl_cheb_sweep_32_19_mg_vel_c6
                        r2[i_residual_set_c2_cheb_sweep_c32_mg_vel_c6] = f2[i_residual_set_c2_cheb_sweep_c32_mg_vel_c6] - r2[i_residual_set_c2_cheb_sweep_c32_mg_vel_c6]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = 1:__inl_cheb_sweep_32_17_mg_vel_c6
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = lv2[k_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_vel_c6]
                        r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_vel_c6] = 0.0
                    end
                    for i2_cheb_sweep_c32_mg_vel_c6 = 1:__inl_cheb_sweep_32_19_mg_vel_c6
                        e2[i2_cheb_sweep_c32_mg_vel_c6] = rho1_cheb_sweep_c32_mg_vel_c6 * rho_cheb_sweep_c32_mg_vel_c6 * e2[i2_cheb_sweep_c32_mg_vel_c6] + (((2.0rho1_cheb_sweep_c32_mg_vel_c6) / delta_cheb_sweep_c32_mg_vel_c6) * r2[i2_cheb_sweep_c32_mg_vel_c6]) / dg2[i2_cheb_sweep_c32_mg_vel_c6]
                        u2[i2_cheb_sweep_c32_mg_vel_c6] = u2[i2_cheb_sweep_c32_mg_vel_c6] + e2[i2_cheb_sweep_c32_mg_vel_c6]
                    end
                    rho_cheb_sweep_c32_mg_vel_c6 = rho1_cheb_sweep_c32_mg_vel_c6
                end
            end
            __inl_prolong_set_33_3_mg_vel_c6 = 14904
            for i_prolong_set_c33_mg_vel_c6 = 1:__inl_prolong_set_33_3_mg_vel_c6
                p1_prolong_set_c33_mg_vel_c6 = par3[i_prolong_set_c33_mg_vel_c6, 1]
                p2_prolong_set_c33_mg_vel_c6 = par3[i_prolong_set_c33_mg_vel_c6, 2]
                e3[i_prolong_set_c33_mg_vel_c6] = 0.5 * (u2[p1_prolong_set_c33_mg_vel_c6] + u2[p2_prolong_set_c33_mg_vel_c6])
            end
            __inl_zero_at_34_3_mg_vel_c6 = 728
            for k_zero_at_c34_mg_vel_c6 = 1:__inl_zero_at_34_3_mg_vel_c6
                v_zero_at_c34_mg_vel_c6 = lv3[k_zero_at_c34_mg_vel_c6]
                e3[v_zero_at_c34_mg_vel_c6] = 0.0
            end
            __inl_add_to_35_3_mg_vel_c6 = 14904
            for i_add_to_c35_mg_vel_c6 = 1:__inl_add_to_35_3_mg_vel_c6
                sy[i_add_to_c35_mg_vel_c6] = sy[i_add_to_c35_mg_vel_c6] + e3[i_add_to_c35_mg_vel_c6]
            end
            for sc7_mg_vel_c6 = 1:nu2
                __inl_cheb_sweep_36_3_mg_vel_c6 = lmax[4]
                __inl_cheb_sweep_36_17_mg_vel_c6 = 728
                __inl_cheb_sweep_36_18_mg_vel_c6 = 29056
                __inl_cheb_sweep_36_19_mg_vel_c6 = 14904
                lmin_cheb_sweep_c36_mg_vel_c6 = __inl_cheb_sweep_36_3_mg_vel_c6 / cratio
                theta_cheb_sweep_c36_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_36_3_mg_vel_c6 + lmin_cheb_sweep_c36_mg_vel_c6)
                delta_cheb_sweep_c36_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_36_3_mg_vel_c6 - lmin_cheb_sweep_c36_mg_vel_c6)
                sig_cheb_sweep_c36_mg_vel_c6 = theta_cheb_sweep_c36_mg_vel_c6 / delta_cheb_sweep_c36_mg_vel_c6
                rho_cheb_sweep_c36_mg_vel_c6 = 1.0 / sig_cheb_sweep_c36_mg_vel_c6
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = 1:__inl_cheb_sweep_36_19_mg_vel_c6
                    r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] = a_v * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = 1:__inl_cheb_sweep_36_18_mg_vel_c6
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = b_v * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6]
                    r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] = r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6)
                    r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] = r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6)
                    r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] = r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6)
                end
                for i_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = 1:__inl_cheb_sweep_36_19_mg_vel_c6
                    r3[i_residual_set_c1_cheb_sweep_c36_mg_vel_c6] = fy[i_residual_set_c1_cheb_sweep_c36_mg_vel_c6] - r3[i_residual_set_c1_cheb_sweep_c36_mg_vel_c6]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = 1:__inl_cheb_sweep_36_17_mg_vel_c6
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = lv3[k_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_vel_c6]
                    r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_vel_c6] = 0.0
                end
                for i_cheb_sweep_c36_mg_vel_c6 = 1:__inl_cheb_sweep_36_19_mg_vel_c6
                    e3[i_cheb_sweep_c36_mg_vel_c6] = r3[i_cheb_sweep_c36_mg_vel_c6] / (dg3[i_cheb_sweep_c36_mg_vel_c6] * theta_cheb_sweep_c36_mg_vel_c6)
                    sy[i_cheb_sweep_c36_mg_vel_c6] = sy[i_cheb_sweep_c36_mg_vel_c6] + e3[i_cheb_sweep_c36_mg_vel_c6]
                end
                for j_cheb_sweep_c36_mg_vel_c6 = 2:cdeg
                    rho1_cheb_sweep_c36_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c36_mg_vel_c6 - rho_cheb_sweep_c36_mg_vel_c6)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = 1:__inl_cheb_sweep_36_19_mg_vel_c6
                        r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] = a_v * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = 1:__inl_cheb_sweep_36_18_mg_vel_c6
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = b_v * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6]
                        r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] = r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6)
                        r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] = r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6)
                        r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] = r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6)
                    end
                    for i_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = 1:__inl_cheb_sweep_36_19_mg_vel_c6
                        r3[i_residual_set_c2_cheb_sweep_c36_mg_vel_c6] = fy[i_residual_set_c2_cheb_sweep_c36_mg_vel_c6] - r3[i_residual_set_c2_cheb_sweep_c36_mg_vel_c6]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = 1:__inl_cheb_sweep_36_17_mg_vel_c6
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = lv3[k_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_vel_c6]
                        r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_vel_c6] = 0.0
                    end
                    for i2_cheb_sweep_c36_mg_vel_c6 = 1:__inl_cheb_sweep_36_19_mg_vel_c6
                        e3[i2_cheb_sweep_c36_mg_vel_c6] = rho1_cheb_sweep_c36_mg_vel_c6 * rho_cheb_sweep_c36_mg_vel_c6 * e3[i2_cheb_sweep_c36_mg_vel_c6] + (((2.0rho1_cheb_sweep_c36_mg_vel_c6) / delta_cheb_sweep_c36_mg_vel_c6) * r3[i2_cheb_sweep_c36_mg_vel_c6]) / dg3[i2_cheb_sweep_c36_mg_vel_c6]
                        sy[i2_cheb_sweep_c36_mg_vel_c6] = sy[i2_cheb_sweep_c36_mg_vel_c6] + e3[i2_cheb_sweep_c36_mg_vel_c6]
                    end
                    rho_cheb_sweep_c36_mg_vel_c6 = rho1_cheb_sweep_c36_mg_vel_c6
                end
            end
            __inl_residual_set_37_11_mg_vel_c6 = 728
            __inl_residual_set_37_12_mg_vel_c6 = 29056
            __inl_residual_set_37_13_mg_vel_c6 = 14904
            for i_helm_apply_c1_residual_set_c37_mg_vel_c6 = 1:__inl_residual_set_37_13_mg_vel_c6
                r3[i_helm_apply_c1_residual_set_c37_mg_vel_c6] = a_v * m3[i_helm_apply_c1_residual_set_c37_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c37_mg_vel_c6]
            end
            for c_helm_apply_c1_residual_set_c37_mg_vel_c6 = 1:__inl_residual_set_37_12_mg_vel_c6
                n1_helm_apply_c1_residual_set_c37_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 1]
                n2_helm_apply_c1_residual_set_c37_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 2]
                n3_helm_apply_c1_residual_set_c37_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 3]
                ux_helm_apply_c1_residual_set_c37_mg_vel_c6 = gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c37_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c37_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c37_mg_vel_c6]
                uy_helm_apply_c1_residual_set_c37_mg_vel_c6 = gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c37_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c37_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c37_mg_vel_c6]
                w_helm_apply_c1_residual_set_c37_mg_vel_c6 = b_v * area3[c_helm_apply_c1_residual_set_c37_mg_vel_c6]
                r3[n1_helm_apply_c1_residual_set_c37_mg_vel_c6] = r3[n1_helm_apply_c1_residual_set_c37_mg_vel_c6] + w_helm_apply_c1_residual_set_c37_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c37_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c37_mg_vel_c6)
                r3[n2_helm_apply_c1_residual_set_c37_mg_vel_c6] = r3[n2_helm_apply_c1_residual_set_c37_mg_vel_c6] + w_helm_apply_c1_residual_set_c37_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c37_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c37_mg_vel_c6)
                r3[n3_helm_apply_c1_residual_set_c37_mg_vel_c6] = r3[n3_helm_apply_c1_residual_set_c37_mg_vel_c6] + w_helm_apply_c1_residual_set_c37_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c37_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c37_mg_vel_c6)
            end
            for i_residual_set_c37_mg_vel_c6 = 1:__inl_residual_set_37_13_mg_vel_c6
                r3[i_residual_set_c37_mg_vel_c6] = fy[i_residual_set_c37_mg_vel_c6] - r3[i_residual_set_c37_mg_vel_c6]
            end
            for k_zero_at_c2_residual_set_c37_mg_vel_c6 = 1:__inl_residual_set_37_11_mg_vel_c6
                v_zero_at_c2_residual_set_c37_mg_vel_c6 = lv3[k_zero_at_c2_residual_set_c37_mg_vel_c6]
                r3[v_zero_at_c2_residual_set_c37_mg_vel_c6] = 0.0
            end
            __inl_sqnorm_set_38_2_mg_vel_c6 = 14904
            rnv[1] = 0.0
            for i_sqnorm_set_c38_mg_vel_c6 = 1:__inl_sqnorm_set_38_2_mg_vel_c6
                rnv[1] = rnv[1] + r3[i_sqnorm_set_c38_mg_vel_c6] * r3[i_sqnorm_set_c38_mg_vel_c6]
            end
            rn_mg_vel_c6 = rnv[1]
            nity[1] = nity[1] + 1.0
        end
    end
    __inl_div_apply_7_7 = 29056
    __inl_div_apply_7_8 = 14904
    for i_div_apply_c7 = 1:__inl_div_apply_7_8
        dv[i_div_apply_c7] = 0.0
    end
    for c_div_apply_c7 = 1:__inl_div_apply_7_7
        n1_div_apply_c7 = c2v3[c_div_apply_c7, 1]
        n2_div_apply_c7 = c2v3[c_div_apply_c7, 2]
        n3_div_apply_c7 = c2v3[c_div_apply_c7, 3]
        w_div_apply_c7 = area3[c_div_apply_c7] / 3.0
        d_div_apply_c7 = gx3[c_div_apply_c7, 1] * sx[n1_div_apply_c7] + gx3[c_div_apply_c7, 2] * sx[n2_div_apply_c7] + gx3[c_div_apply_c7, 3] * sx[n3_div_apply_c7] + gy3[c_div_apply_c7, 1] * sy[n1_div_apply_c7] + gy3[c_div_apply_c7, 2] * sy[n2_div_apply_c7] + gy3[c_div_apply_c7, 3] * sy[n3_div_apply_c7]
        dv[n1_div_apply_c7] = dv[n1_div_apply_c7] + w_div_apply_c7 * d_div_apply_c7
        dv[n2_div_apply_c7] = dv[n2_div_apply_c7] + w_div_apply_c7 * d_div_apply_c7
        dv[n3_div_apply_c7] = dv[n3_div_apply_c7] + w_div_apply_c7 * d_div_apply_c7
    end
    for i3 = 1:14904
        fp[i3] = (-bd0 / dt) * dv[i3]
        phi[i3] = 0.0
    end
    __inl_mg_prs_8_1 = 0.0
    __inl_mg_prs_8_2 = 1.0
    __inl_diag_set_1_5_mg_prs_c8 = 274
    for i_diag_set_c1_mg_prs_c8 = 1:__inl_diag_set_1_5_mg_prs_c8
        dg0[i_diag_set_c1_mg_prs_c8] = __inl_mg_prs_8_1 * m0[i_diag_set_c1_mg_prs_c8] + __inl_mg_prs_8_2 * kd0[i_diag_set_c1_mg_prs_c8]
    end
    __inl_diag_set_2_5_mg_prs_c8 = 1002
    for i_diag_set_c2_mg_prs_c8 = 1:__inl_diag_set_2_5_mg_prs_c8
        dg1[i_diag_set_c2_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_diag_set_c2_mg_prs_c8] + __inl_mg_prs_8_2 * kd1[i_diag_set_c2_mg_prs_c8]
    end
    __inl_diag_set_3_5_mg_prs_c8 = 3820
    for i_diag_set_c3_mg_prs_c8 = 1:__inl_diag_set_3_5_mg_prs_c8
        dg2[i_diag_set_c3_mg_prs_c8] = __inl_mg_prs_8_1 * m2[i_diag_set_c3_mg_prs_c8] + __inl_mg_prs_8_2 * kd2[i_diag_set_c3_mg_prs_c8]
    end
    __inl_diag_set_4_5_mg_prs_c8 = 14904
    for i_diag_set_c4_mg_prs_c8 = 1:__inl_diag_set_4_5_mg_prs_c8
        dg3[i_diag_set_c4_mg_prs_c8] = __inl_mg_prs_8_1 * m3[i_diag_set_c4_mg_prs_c8] + __inl_mg_prs_8_2 * kd3[i_diag_set_c4_mg_prs_c8]
    end
    __inl_zero_at_5_3_mg_prs_c8 = 24
    for k_zero_at_c5_mg_prs_c8 = 1:__inl_zero_at_5_3_mg_prs_c8
        v_zero_at_c5_mg_prs_c8 = lp3[k_zero_at_c5_mg_prs_c8]
        fp[v_zero_at_c5_mg_prs_c8] = 0.0
    end
    __inl_sqnorm_set_6_2_mg_prs_c8 = 14904
    rnv[1] = 0.0
    for i_sqnorm_set_c6_mg_prs_c8 = 1:__inl_sqnorm_set_6_2_mg_prs_c8
        rnv[1] = rnv[1] + fp[i_sqnorm_set_c6_mg_prs_c8] * fp[i_sqnorm_set_c6_mg_prs_c8]
    end
    tolsq_mg_prs_c8 = rtol * rtol * rnv[1] + atol * atol
    __inl_residual_set_7_11_mg_prs_c8 = 24
    __inl_residual_set_7_12_mg_prs_c8 = 29056
    __inl_residual_set_7_13_mg_prs_c8 = 14904
    for i_helm_apply_c1_residual_set_c7_mg_prs_c8 = 1:__inl_residual_set_7_13_mg_prs_c8
        r3[i_helm_apply_c1_residual_set_c7_mg_prs_c8] = __inl_mg_prs_8_1 * m3[i_helm_apply_c1_residual_set_c7_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c7_mg_prs_c8]
    end
    for c_helm_apply_c1_residual_set_c7_mg_prs_c8 = 1:__inl_residual_set_7_12_mg_prs_c8
        n1_helm_apply_c1_residual_set_c7_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 1]
        n2_helm_apply_c1_residual_set_c7_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 2]
        n3_helm_apply_c1_residual_set_c7_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 3]
        ux_helm_apply_c1_residual_set_c7_mg_prs_c8 = gx3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c7_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c7_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c7_mg_prs_c8]
        uy_helm_apply_c1_residual_set_c7_mg_prs_c8 = gy3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c7_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c7_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c7_mg_prs_c8]
        w_helm_apply_c1_residual_set_c7_mg_prs_c8 = __inl_mg_prs_8_2 * area3[c_helm_apply_c1_residual_set_c7_mg_prs_c8]
        r3[n1_helm_apply_c1_residual_set_c7_mg_prs_c8] = r3[n1_helm_apply_c1_residual_set_c7_mg_prs_c8] + w_helm_apply_c1_residual_set_c7_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c7_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c7_mg_prs_c8)
        r3[n2_helm_apply_c1_residual_set_c7_mg_prs_c8] = r3[n2_helm_apply_c1_residual_set_c7_mg_prs_c8] + w_helm_apply_c1_residual_set_c7_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c7_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c7_mg_prs_c8)
        r3[n3_helm_apply_c1_residual_set_c7_mg_prs_c8] = r3[n3_helm_apply_c1_residual_set_c7_mg_prs_c8] + w_helm_apply_c1_residual_set_c7_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c7_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c7_mg_prs_c8)
    end
    for i_residual_set_c7_mg_prs_c8 = 1:__inl_residual_set_7_13_mg_prs_c8
        r3[i_residual_set_c7_mg_prs_c8] = fp[i_residual_set_c7_mg_prs_c8] - r3[i_residual_set_c7_mg_prs_c8]
    end
    for k_zero_at_c2_residual_set_c7_mg_prs_c8 = 1:__inl_residual_set_7_11_mg_prs_c8
        v_zero_at_c2_residual_set_c7_mg_prs_c8 = lp3[k_zero_at_c2_residual_set_c7_mg_prs_c8]
        r3[v_zero_at_c2_residual_set_c7_mg_prs_c8] = 0.0
    end
    __inl_sqnorm_set_8_2_mg_prs_c8 = 14904
    rnv[1] = 0.0
    for i_sqnorm_set_c8_mg_prs_c8 = 1:__inl_sqnorm_set_8_2_mg_prs_c8
        rnv[1] = rnv[1] + r3[i_sqnorm_set_c8_mg_prs_c8] * r3[i_sqnorm_set_c8_mg_prs_c8]
    end
    rn_mg_prs_c8 = rnv[1]
    nitp[1] = 0.0
    for kk_mg_prs_c8 = 1:maxit
        if rn_mg_prs_c8 > tolsq_mg_prs_c8
            for sa1_mg_prs_c8 = 1:nu1
                __inl_cheb_sweep_9_3_mg_prs_c8 = lmax[4]
                __inl_cheb_sweep_9_17_mg_prs_c8 = 24
                __inl_cheb_sweep_9_18_mg_prs_c8 = 29056
                __inl_cheb_sweep_9_19_mg_prs_c8 = 14904
                lmin_cheb_sweep_c9_mg_prs_c8 = __inl_cheb_sweep_9_3_mg_prs_c8 / cratio
                theta_cheb_sweep_c9_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_9_3_mg_prs_c8 + lmin_cheb_sweep_c9_mg_prs_c8)
                delta_cheb_sweep_c9_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_9_3_mg_prs_c8 - lmin_cheb_sweep_c9_mg_prs_c8)
                sig_cheb_sweep_c9_mg_prs_c8 = theta_cheb_sweep_c9_mg_prs_c8 / delta_cheb_sweep_c9_mg_prs_c8
                rho_cheb_sweep_c9_mg_prs_c8 = 1.0 / sig_cheb_sweep_c9_mg_prs_c8
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = 1:__inl_cheb_sweep_9_19_mg_prs_c8
                    r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] = __inl_mg_prs_8_1 * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = 1:__inl_cheb_sweep_9_18_mg_prs_c8
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = __inl_mg_prs_8_2 * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8]
                    r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] = r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8)
                    r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] = r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8)
                    r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] = r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8)
                end
                for i_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = 1:__inl_cheb_sweep_9_19_mg_prs_c8
                    r3[i_residual_set_c1_cheb_sweep_c9_mg_prs_c8] = fp[i_residual_set_c1_cheb_sweep_c9_mg_prs_c8] - r3[i_residual_set_c1_cheb_sweep_c9_mg_prs_c8]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = 1:__inl_cheb_sweep_9_17_mg_prs_c8
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = lp3[k_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_prs_c8]
                    r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_prs_c8] = 0.0
                end
                for i_cheb_sweep_c9_mg_prs_c8 = 1:__inl_cheb_sweep_9_19_mg_prs_c8
                    e3[i_cheb_sweep_c9_mg_prs_c8] = r3[i_cheb_sweep_c9_mg_prs_c8] / (dg3[i_cheb_sweep_c9_mg_prs_c8] * theta_cheb_sweep_c9_mg_prs_c8)
                    phi[i_cheb_sweep_c9_mg_prs_c8] = phi[i_cheb_sweep_c9_mg_prs_c8] + e3[i_cheb_sweep_c9_mg_prs_c8]
                end
                for j_cheb_sweep_c9_mg_prs_c8 = 2:cdeg
                    rho1_cheb_sweep_c9_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c9_mg_prs_c8 - rho_cheb_sweep_c9_mg_prs_c8)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = 1:__inl_cheb_sweep_9_19_mg_prs_c8
                        r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] = __inl_mg_prs_8_1 * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = 1:__inl_cheb_sweep_9_18_mg_prs_c8
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = __inl_mg_prs_8_2 * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8]
                        r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] = r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8)
                        r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] = r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8)
                        r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] = r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8)
                    end
                    for i_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = 1:__inl_cheb_sweep_9_19_mg_prs_c8
                        r3[i_residual_set_c2_cheb_sweep_c9_mg_prs_c8] = fp[i_residual_set_c2_cheb_sweep_c9_mg_prs_c8] - r3[i_residual_set_c2_cheb_sweep_c9_mg_prs_c8]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = 1:__inl_cheb_sweep_9_17_mg_prs_c8
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = lp3[k_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_prs_c8]
                        r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_prs_c8] = 0.0
                    end
                    for i2_cheb_sweep_c9_mg_prs_c8 = 1:__inl_cheb_sweep_9_19_mg_prs_c8
                        e3[i2_cheb_sweep_c9_mg_prs_c8] = rho1_cheb_sweep_c9_mg_prs_c8 * rho_cheb_sweep_c9_mg_prs_c8 * e3[i2_cheb_sweep_c9_mg_prs_c8] + (((2.0rho1_cheb_sweep_c9_mg_prs_c8) / delta_cheb_sweep_c9_mg_prs_c8) * r3[i2_cheb_sweep_c9_mg_prs_c8]) / dg3[i2_cheb_sweep_c9_mg_prs_c8]
                        phi[i2_cheb_sweep_c9_mg_prs_c8] = phi[i2_cheb_sweep_c9_mg_prs_c8] + e3[i2_cheb_sweep_c9_mg_prs_c8]
                    end
                    rho_cheb_sweep_c9_mg_prs_c8 = rho1_cheb_sweep_c9_mg_prs_c8
                end
            end
            __inl_residual_set_10_11_mg_prs_c8 = 24
            __inl_residual_set_10_12_mg_prs_c8 = 29056
            __inl_residual_set_10_13_mg_prs_c8 = 14904
            for i_helm_apply_c1_residual_set_c10_mg_prs_c8 = 1:__inl_residual_set_10_13_mg_prs_c8
                r3[i_helm_apply_c1_residual_set_c10_mg_prs_c8] = __inl_mg_prs_8_1 * m3[i_helm_apply_c1_residual_set_c10_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c10_mg_prs_c8]
            end
            for c_helm_apply_c1_residual_set_c10_mg_prs_c8 = 1:__inl_residual_set_10_12_mg_prs_c8
                n1_helm_apply_c1_residual_set_c10_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 1]
                n2_helm_apply_c1_residual_set_c10_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 2]
                n3_helm_apply_c1_residual_set_c10_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 3]
                ux_helm_apply_c1_residual_set_c10_mg_prs_c8 = gx3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c10_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c10_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c10_mg_prs_c8]
                uy_helm_apply_c1_residual_set_c10_mg_prs_c8 = gy3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c10_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c10_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c10_mg_prs_c8]
                w_helm_apply_c1_residual_set_c10_mg_prs_c8 = __inl_mg_prs_8_2 * area3[c_helm_apply_c1_residual_set_c10_mg_prs_c8]
                r3[n1_helm_apply_c1_residual_set_c10_mg_prs_c8] = r3[n1_helm_apply_c1_residual_set_c10_mg_prs_c8] + w_helm_apply_c1_residual_set_c10_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c10_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c10_mg_prs_c8)
                r3[n2_helm_apply_c1_residual_set_c10_mg_prs_c8] = r3[n2_helm_apply_c1_residual_set_c10_mg_prs_c8] + w_helm_apply_c1_residual_set_c10_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c10_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c10_mg_prs_c8)
                r3[n3_helm_apply_c1_residual_set_c10_mg_prs_c8] = r3[n3_helm_apply_c1_residual_set_c10_mg_prs_c8] + w_helm_apply_c1_residual_set_c10_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c10_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c10_mg_prs_c8)
            end
            for i_residual_set_c10_mg_prs_c8 = 1:__inl_residual_set_10_13_mg_prs_c8
                r3[i_residual_set_c10_mg_prs_c8] = fp[i_residual_set_c10_mg_prs_c8] - r3[i_residual_set_c10_mg_prs_c8]
            end
            for k_zero_at_c2_residual_set_c10_mg_prs_c8 = 1:__inl_residual_set_10_11_mg_prs_c8
                v_zero_at_c2_residual_set_c10_mg_prs_c8 = lp3[k_zero_at_c2_residual_set_c10_mg_prs_c8]
                r3[v_zero_at_c2_residual_set_c10_mg_prs_c8] = 0.0
            end
            __inl_restrict_to_11_3_mg_prs_c8 = 14904
            __inl_restrict_to_11_4_mg_prs_c8 = 3820
            for j_restrict_to_c11_mg_prs_c8 = 1:__inl_restrict_to_11_4_mg_prs_c8
                f2[j_restrict_to_c11_mg_prs_c8] = 0.0
            end
            for i_restrict_to_c11_mg_prs_c8 = 1:__inl_restrict_to_11_3_mg_prs_c8
                p1_restrict_to_c11_mg_prs_c8 = par3[i_restrict_to_c11_mg_prs_c8, 1]
                p2_restrict_to_c11_mg_prs_c8 = par3[i_restrict_to_c11_mg_prs_c8, 2]
                h_restrict_to_c11_mg_prs_c8 = 0.5 * r3[i_restrict_to_c11_mg_prs_c8]
                f2[p1_restrict_to_c11_mg_prs_c8] = f2[p1_restrict_to_c11_mg_prs_c8] + h_restrict_to_c11_mg_prs_c8
                f2[p2_restrict_to_c11_mg_prs_c8] = f2[p2_restrict_to_c11_mg_prs_c8] + h_restrict_to_c11_mg_prs_c8
            end
            __inl_zero_at_12_3_mg_prs_c8 = 12
            for k_zero_at_c12_mg_prs_c8 = 1:__inl_zero_at_12_3_mg_prs_c8
                v_zero_at_c12_mg_prs_c8 = lp2[k_zero_at_c12_mg_prs_c8]
                f2[v_zero_at_c12_mg_prs_c8] = 0.0
            end
            __inl_fill_zero_13_2_mg_prs_c8 = 3820
            for i_fill_zero_c13_mg_prs_c8 = 1:__inl_fill_zero_13_2_mg_prs_c8
                u2[i_fill_zero_c13_mg_prs_c8] = 0.0
            end
            for sa2_mg_prs_c8 = 1:nu1
                __inl_cheb_sweep_14_3_mg_prs_c8 = lmax[3]
                __inl_cheb_sweep_14_17_mg_prs_c8 = 12
                __inl_cheb_sweep_14_18_mg_prs_c8 = 7264
                __inl_cheb_sweep_14_19_mg_prs_c8 = 3820
                lmin_cheb_sweep_c14_mg_prs_c8 = __inl_cheb_sweep_14_3_mg_prs_c8 / cratio
                theta_cheb_sweep_c14_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_14_3_mg_prs_c8 + lmin_cheb_sweep_c14_mg_prs_c8)
                delta_cheb_sweep_c14_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_14_3_mg_prs_c8 - lmin_cheb_sweep_c14_mg_prs_c8)
                sig_cheb_sweep_c14_mg_prs_c8 = theta_cheb_sweep_c14_mg_prs_c8 / delta_cheb_sweep_c14_mg_prs_c8
                rho_cheb_sweep_c14_mg_prs_c8 = 1.0 / sig_cheb_sweep_c14_mg_prs_c8
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = 1:__inl_cheb_sweep_14_19_mg_prs_c8
                    r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] = __inl_mg_prs_8_1 * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = 1:__inl_cheb_sweep_14_18_mg_prs_c8
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = __inl_mg_prs_8_2 * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8]
                    r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] = r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8)
                    r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] = r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8)
                    r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] = r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8)
                end
                for i_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = 1:__inl_cheb_sweep_14_19_mg_prs_c8
                    r2[i_residual_set_c1_cheb_sweep_c14_mg_prs_c8] = f2[i_residual_set_c1_cheb_sweep_c14_mg_prs_c8] - r2[i_residual_set_c1_cheb_sweep_c14_mg_prs_c8]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = 1:__inl_cheb_sweep_14_17_mg_prs_c8
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = lp2[k_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_prs_c8]
                    r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_prs_c8] = 0.0
                end
                for i_cheb_sweep_c14_mg_prs_c8 = 1:__inl_cheb_sweep_14_19_mg_prs_c8
                    e2[i_cheb_sweep_c14_mg_prs_c8] = r2[i_cheb_sweep_c14_mg_prs_c8] / (dg2[i_cheb_sweep_c14_mg_prs_c8] * theta_cheb_sweep_c14_mg_prs_c8)
                    u2[i_cheb_sweep_c14_mg_prs_c8] = u2[i_cheb_sweep_c14_mg_prs_c8] + e2[i_cheb_sweep_c14_mg_prs_c8]
                end
                for j_cheb_sweep_c14_mg_prs_c8 = 2:cdeg
                    rho1_cheb_sweep_c14_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c14_mg_prs_c8 - rho_cheb_sweep_c14_mg_prs_c8)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = 1:__inl_cheb_sweep_14_19_mg_prs_c8
                        r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] = __inl_mg_prs_8_1 * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = 1:__inl_cheb_sweep_14_18_mg_prs_c8
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = __inl_mg_prs_8_2 * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8]
                        r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] = r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8)
                        r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] = r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8)
                        r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] = r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8)
                    end
                    for i_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = 1:__inl_cheb_sweep_14_19_mg_prs_c8
                        r2[i_residual_set_c2_cheb_sweep_c14_mg_prs_c8] = f2[i_residual_set_c2_cheb_sweep_c14_mg_prs_c8] - r2[i_residual_set_c2_cheb_sweep_c14_mg_prs_c8]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = 1:__inl_cheb_sweep_14_17_mg_prs_c8
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = lp2[k_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_prs_c8]
                        r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_prs_c8] = 0.0
                    end
                    for i2_cheb_sweep_c14_mg_prs_c8 = 1:__inl_cheb_sweep_14_19_mg_prs_c8
                        e2[i2_cheb_sweep_c14_mg_prs_c8] = rho1_cheb_sweep_c14_mg_prs_c8 * rho_cheb_sweep_c14_mg_prs_c8 * e2[i2_cheb_sweep_c14_mg_prs_c8] + (((2.0rho1_cheb_sweep_c14_mg_prs_c8) / delta_cheb_sweep_c14_mg_prs_c8) * r2[i2_cheb_sweep_c14_mg_prs_c8]) / dg2[i2_cheb_sweep_c14_mg_prs_c8]
                        u2[i2_cheb_sweep_c14_mg_prs_c8] = u2[i2_cheb_sweep_c14_mg_prs_c8] + e2[i2_cheb_sweep_c14_mg_prs_c8]
                    end
                    rho_cheb_sweep_c14_mg_prs_c8 = rho1_cheb_sweep_c14_mg_prs_c8
                end
            end
            __inl_residual_set_15_11_mg_prs_c8 = 12
            __inl_residual_set_15_12_mg_prs_c8 = 7264
            __inl_residual_set_15_13_mg_prs_c8 = 3820
            for i_helm_apply_c1_residual_set_c15_mg_prs_c8 = 1:__inl_residual_set_15_13_mg_prs_c8
                r2[i_helm_apply_c1_residual_set_c15_mg_prs_c8] = __inl_mg_prs_8_1 * m2[i_helm_apply_c1_residual_set_c15_mg_prs_c8] * u2[i_helm_apply_c1_residual_set_c15_mg_prs_c8]
            end
            for c_helm_apply_c1_residual_set_c15_mg_prs_c8 = 1:__inl_residual_set_15_12_mg_prs_c8
                n1_helm_apply_c1_residual_set_c15_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 1]
                n2_helm_apply_c1_residual_set_c15_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 2]
                n3_helm_apply_c1_residual_set_c15_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 3]
                ux_helm_apply_c1_residual_set_c15_mg_prs_c8 = gx2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c15_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c15_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c15_mg_prs_c8]
                uy_helm_apply_c1_residual_set_c15_mg_prs_c8 = gy2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c15_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c15_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c15_mg_prs_c8]
                w_helm_apply_c1_residual_set_c15_mg_prs_c8 = __inl_mg_prs_8_2 * area2[c_helm_apply_c1_residual_set_c15_mg_prs_c8]
                r2[n1_helm_apply_c1_residual_set_c15_mg_prs_c8] = r2[n1_helm_apply_c1_residual_set_c15_mg_prs_c8] + w_helm_apply_c1_residual_set_c15_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c15_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c15_mg_prs_c8)
                r2[n2_helm_apply_c1_residual_set_c15_mg_prs_c8] = r2[n2_helm_apply_c1_residual_set_c15_mg_prs_c8] + w_helm_apply_c1_residual_set_c15_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c15_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c15_mg_prs_c8)
                r2[n3_helm_apply_c1_residual_set_c15_mg_prs_c8] = r2[n3_helm_apply_c1_residual_set_c15_mg_prs_c8] + w_helm_apply_c1_residual_set_c15_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c15_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c15_mg_prs_c8)
            end
            for i_residual_set_c15_mg_prs_c8 = 1:__inl_residual_set_15_13_mg_prs_c8
                r2[i_residual_set_c15_mg_prs_c8] = f2[i_residual_set_c15_mg_prs_c8] - r2[i_residual_set_c15_mg_prs_c8]
            end
            for k_zero_at_c2_residual_set_c15_mg_prs_c8 = 1:__inl_residual_set_15_11_mg_prs_c8
                v_zero_at_c2_residual_set_c15_mg_prs_c8 = lp2[k_zero_at_c2_residual_set_c15_mg_prs_c8]
                r2[v_zero_at_c2_residual_set_c15_mg_prs_c8] = 0.0
            end
            __inl_restrict_to_16_3_mg_prs_c8 = 3820
            __inl_restrict_to_16_4_mg_prs_c8 = 1002
            for j_restrict_to_c16_mg_prs_c8 = 1:__inl_restrict_to_16_4_mg_prs_c8
                f1[j_restrict_to_c16_mg_prs_c8] = 0.0
            end
            for i_restrict_to_c16_mg_prs_c8 = 1:__inl_restrict_to_16_3_mg_prs_c8
                p1_restrict_to_c16_mg_prs_c8 = par2[i_restrict_to_c16_mg_prs_c8, 1]
                p2_restrict_to_c16_mg_prs_c8 = par2[i_restrict_to_c16_mg_prs_c8, 2]
                h_restrict_to_c16_mg_prs_c8 = 0.5 * r2[i_restrict_to_c16_mg_prs_c8]
                f1[p1_restrict_to_c16_mg_prs_c8] = f1[p1_restrict_to_c16_mg_prs_c8] + h_restrict_to_c16_mg_prs_c8
                f1[p2_restrict_to_c16_mg_prs_c8] = f1[p2_restrict_to_c16_mg_prs_c8] + h_restrict_to_c16_mg_prs_c8
            end
            __inl_zero_at_17_3_mg_prs_c8 = 6
            for k_zero_at_c17_mg_prs_c8 = 1:__inl_zero_at_17_3_mg_prs_c8
                v_zero_at_c17_mg_prs_c8 = lp1[k_zero_at_c17_mg_prs_c8]
                f1[v_zero_at_c17_mg_prs_c8] = 0.0
            end
            __inl_fill_zero_18_2_mg_prs_c8 = 1002
            for i_fill_zero_c18_mg_prs_c8 = 1:__inl_fill_zero_18_2_mg_prs_c8
                u1[i_fill_zero_c18_mg_prs_c8] = 0.0
            end
            for sa3_mg_prs_c8 = 1:nu1
                __inl_cheb_sweep_19_3_mg_prs_c8 = lmax[2]
                __inl_cheb_sweep_19_17_mg_prs_c8 = 6
                __inl_cheb_sweep_19_18_mg_prs_c8 = 1816
                __inl_cheb_sweep_19_19_mg_prs_c8 = 1002
                lmin_cheb_sweep_c19_mg_prs_c8 = __inl_cheb_sweep_19_3_mg_prs_c8 / cratio
                theta_cheb_sweep_c19_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_19_3_mg_prs_c8 + lmin_cheb_sweep_c19_mg_prs_c8)
                delta_cheb_sweep_c19_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_19_3_mg_prs_c8 - lmin_cheb_sweep_c19_mg_prs_c8)
                sig_cheb_sweep_c19_mg_prs_c8 = theta_cheb_sweep_c19_mg_prs_c8 / delta_cheb_sweep_c19_mg_prs_c8
                rho_cheb_sweep_c19_mg_prs_c8 = 1.0 / sig_cheb_sweep_c19_mg_prs_c8
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = 1:__inl_cheb_sweep_19_19_mg_prs_c8
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = 1:__inl_cheb_sweep_19_18_mg_prs_c8
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8]
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8)
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8)
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8)
                end
                for i_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = 1:__inl_cheb_sweep_19_19_mg_prs_c8
                    r1[i_residual_set_c1_cheb_sweep_c19_mg_prs_c8] = f1[i_residual_set_c1_cheb_sweep_c19_mg_prs_c8] - r1[i_residual_set_c1_cheb_sweep_c19_mg_prs_c8]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = 1:__inl_cheb_sweep_19_17_mg_prs_c8
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_prs_c8]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_prs_c8] = 0.0
                end
                for i_cheb_sweep_c19_mg_prs_c8 = 1:__inl_cheb_sweep_19_19_mg_prs_c8
                    e1[i_cheb_sweep_c19_mg_prs_c8] = r1[i_cheb_sweep_c19_mg_prs_c8] / (dg1[i_cheb_sweep_c19_mg_prs_c8] * theta_cheb_sweep_c19_mg_prs_c8)
                    u1[i_cheb_sweep_c19_mg_prs_c8] = u1[i_cheb_sweep_c19_mg_prs_c8] + e1[i_cheb_sweep_c19_mg_prs_c8]
                end
                for j_cheb_sweep_c19_mg_prs_c8 = 2:cdeg
                    rho1_cheb_sweep_c19_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c19_mg_prs_c8 - rho_cheb_sweep_c19_mg_prs_c8)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = 1:__inl_cheb_sweep_19_19_mg_prs_c8
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = 1:__inl_cheb_sweep_19_18_mg_prs_c8
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8]
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8)
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8)
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8)
                    end
                    for i_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = 1:__inl_cheb_sweep_19_19_mg_prs_c8
                        r1[i_residual_set_c2_cheb_sweep_c19_mg_prs_c8] = f1[i_residual_set_c2_cheb_sweep_c19_mg_prs_c8] - r1[i_residual_set_c2_cheb_sweep_c19_mg_prs_c8]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = 1:__inl_cheb_sweep_19_17_mg_prs_c8
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_prs_c8]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_prs_c8] = 0.0
                    end
                    for i2_cheb_sweep_c19_mg_prs_c8 = 1:__inl_cheb_sweep_19_19_mg_prs_c8
                        e1[i2_cheb_sweep_c19_mg_prs_c8] = rho1_cheb_sweep_c19_mg_prs_c8 * rho_cheb_sweep_c19_mg_prs_c8 * e1[i2_cheb_sweep_c19_mg_prs_c8] + (((2.0rho1_cheb_sweep_c19_mg_prs_c8) / delta_cheb_sweep_c19_mg_prs_c8) * r1[i2_cheb_sweep_c19_mg_prs_c8]) / dg1[i2_cheb_sweep_c19_mg_prs_c8]
                        u1[i2_cheb_sweep_c19_mg_prs_c8] = u1[i2_cheb_sweep_c19_mg_prs_c8] + e1[i2_cheb_sweep_c19_mg_prs_c8]
                    end
                    rho_cheb_sweep_c19_mg_prs_c8 = rho1_cheb_sweep_c19_mg_prs_c8
                end
            end
            __inl_residual_set_20_11_mg_prs_c8 = 6
            __inl_residual_set_20_12_mg_prs_c8 = 1816
            __inl_residual_set_20_13_mg_prs_c8 = 1002
            for i_helm_apply_c1_residual_set_c20_mg_prs_c8 = 1:__inl_residual_set_20_13_mg_prs_c8
                r1[i_helm_apply_c1_residual_set_c20_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c20_mg_prs_c8] * u1[i_helm_apply_c1_residual_set_c20_mg_prs_c8]
            end
            for c_helm_apply_c1_residual_set_c20_mg_prs_c8 = 1:__inl_residual_set_20_12_mg_prs_c8
                n1_helm_apply_c1_residual_set_c20_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 1]
                n2_helm_apply_c1_residual_set_c20_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 2]
                n3_helm_apply_c1_residual_set_c20_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 3]
                ux_helm_apply_c1_residual_set_c20_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c20_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c20_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c20_mg_prs_c8]
                uy_helm_apply_c1_residual_set_c20_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c20_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c20_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c20_mg_prs_c8]
                w_helm_apply_c1_residual_set_c20_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c20_mg_prs_c8]
                r1[n1_helm_apply_c1_residual_set_c20_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c20_mg_prs_c8] + w_helm_apply_c1_residual_set_c20_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c20_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c20_mg_prs_c8)
                r1[n2_helm_apply_c1_residual_set_c20_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c20_mg_prs_c8] + w_helm_apply_c1_residual_set_c20_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c20_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c20_mg_prs_c8)
                r1[n3_helm_apply_c1_residual_set_c20_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c20_mg_prs_c8] + w_helm_apply_c1_residual_set_c20_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c20_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c20_mg_prs_c8)
            end
            for i_residual_set_c20_mg_prs_c8 = 1:__inl_residual_set_20_13_mg_prs_c8
                r1[i_residual_set_c20_mg_prs_c8] = f1[i_residual_set_c20_mg_prs_c8] - r1[i_residual_set_c20_mg_prs_c8]
            end
            for k_zero_at_c2_residual_set_c20_mg_prs_c8 = 1:__inl_residual_set_20_11_mg_prs_c8
                v_zero_at_c2_residual_set_c20_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c20_mg_prs_c8]
                r1[v_zero_at_c2_residual_set_c20_mg_prs_c8] = 0.0
            end
            __inl_restrict_to_21_3_mg_prs_c8 = 1002
            __inl_restrict_to_21_4_mg_prs_c8 = 274
            for j_restrict_to_c21_mg_prs_c8 = 1:__inl_restrict_to_21_4_mg_prs_c8
                f0[j_restrict_to_c21_mg_prs_c8] = 0.0
            end
            for i_restrict_to_c21_mg_prs_c8 = 1:__inl_restrict_to_21_3_mg_prs_c8
                p1_restrict_to_c21_mg_prs_c8 = par1[i_restrict_to_c21_mg_prs_c8, 1]
                p2_restrict_to_c21_mg_prs_c8 = par1[i_restrict_to_c21_mg_prs_c8, 2]
                h_restrict_to_c21_mg_prs_c8 = 0.5 * r1[i_restrict_to_c21_mg_prs_c8]
                f0[p1_restrict_to_c21_mg_prs_c8] = f0[p1_restrict_to_c21_mg_prs_c8] + h_restrict_to_c21_mg_prs_c8
                f0[p2_restrict_to_c21_mg_prs_c8] = f0[p2_restrict_to_c21_mg_prs_c8] + h_restrict_to_c21_mg_prs_c8
            end
            __inl_zero_at_22_3_mg_prs_c8 = 3
            for k_zero_at_c22_mg_prs_c8 = 1:__inl_zero_at_22_3_mg_prs_c8
                v_zero_at_c22_mg_prs_c8 = lp0[k_zero_at_c22_mg_prs_c8]
                f0[v_zero_at_c22_mg_prs_c8] = 0.0
            end
            __inl_fill_zero_23_2_mg_prs_c8 = 274
            for i_fill_zero_c23_mg_prs_c8 = 1:__inl_fill_zero_23_2_mg_prs_c8
                u0[i_fill_zero_c23_mg_prs_c8] = 0.0
            end
            for sb4_mg_prs_c8 = 1:ncs
                __inl_cheb_sweep_24_3_mg_prs_c8 = lmax[1]
                __inl_cheb_sweep_24_17_mg_prs_c8 = 3
                __inl_cheb_sweep_24_18_mg_prs_c8 = 454
                __inl_cheb_sweep_24_19_mg_prs_c8 = 274
                lmin_cheb_sweep_c24_mg_prs_c8 = __inl_cheb_sweep_24_3_mg_prs_c8 / cratio0
                theta_cheb_sweep_c24_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_24_3_mg_prs_c8 + lmin_cheb_sweep_c24_mg_prs_c8)
                delta_cheb_sweep_c24_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_24_3_mg_prs_c8 - lmin_cheb_sweep_c24_mg_prs_c8)
                sig_cheb_sweep_c24_mg_prs_c8 = theta_cheb_sweep_c24_mg_prs_c8 / delta_cheb_sweep_c24_mg_prs_c8
                rho_cheb_sweep_c24_mg_prs_c8 = 1.0 / sig_cheb_sweep_c24_mg_prs_c8
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = 1:__inl_cheb_sweep_24_19_mg_prs_c8
                    r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] = __inl_mg_prs_8_1 * m0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] * u0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = 1:__inl_cheb_sweep_24_18_mg_prs_c8
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = __inl_mg_prs_8_2 * area0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8]
                    r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] = r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8)
                    r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] = r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8)
                    r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] = r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8)
                end
                for i_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = 1:__inl_cheb_sweep_24_19_mg_prs_c8
                    r0[i_residual_set_c1_cheb_sweep_c24_mg_prs_c8] = f0[i_residual_set_c1_cheb_sweep_c24_mg_prs_c8] - r0[i_residual_set_c1_cheb_sweep_c24_mg_prs_c8]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = 1:__inl_cheb_sweep_24_17_mg_prs_c8
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = lp0[k_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_prs_c8]
                    r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_prs_c8] = 0.0
                end
                for i_cheb_sweep_c24_mg_prs_c8 = 1:__inl_cheb_sweep_24_19_mg_prs_c8
                    e0[i_cheb_sweep_c24_mg_prs_c8] = r0[i_cheb_sweep_c24_mg_prs_c8] / (dg0[i_cheb_sweep_c24_mg_prs_c8] * theta_cheb_sweep_c24_mg_prs_c8)
                    u0[i_cheb_sweep_c24_mg_prs_c8] = u0[i_cheb_sweep_c24_mg_prs_c8] + e0[i_cheb_sweep_c24_mg_prs_c8]
                end
                for j_cheb_sweep_c24_mg_prs_c8 = 2:cdeg0
                    rho1_cheb_sweep_c24_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c24_mg_prs_c8 - rho_cheb_sweep_c24_mg_prs_c8)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = 1:__inl_cheb_sweep_24_19_mg_prs_c8
                        r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] = __inl_mg_prs_8_1 * m0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] * u0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = 1:__inl_cheb_sweep_24_18_mg_prs_c8
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = __inl_mg_prs_8_2 * area0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8]
                        r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] = r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8)
                        r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] = r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8)
                        r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] = r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8)
                    end
                    for i_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = 1:__inl_cheb_sweep_24_19_mg_prs_c8
                        r0[i_residual_set_c2_cheb_sweep_c24_mg_prs_c8] = f0[i_residual_set_c2_cheb_sweep_c24_mg_prs_c8] - r0[i_residual_set_c2_cheb_sweep_c24_mg_prs_c8]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = 1:__inl_cheb_sweep_24_17_mg_prs_c8
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = lp0[k_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_prs_c8]
                        r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_prs_c8] = 0.0
                    end
                    for i2_cheb_sweep_c24_mg_prs_c8 = 1:__inl_cheb_sweep_24_19_mg_prs_c8
                        e0[i2_cheb_sweep_c24_mg_prs_c8] = rho1_cheb_sweep_c24_mg_prs_c8 * rho_cheb_sweep_c24_mg_prs_c8 * e0[i2_cheb_sweep_c24_mg_prs_c8] + (((2.0rho1_cheb_sweep_c24_mg_prs_c8) / delta_cheb_sweep_c24_mg_prs_c8) * r0[i2_cheb_sweep_c24_mg_prs_c8]) / dg0[i2_cheb_sweep_c24_mg_prs_c8]
                        u0[i2_cheb_sweep_c24_mg_prs_c8] = u0[i2_cheb_sweep_c24_mg_prs_c8] + e0[i2_cheb_sweep_c24_mg_prs_c8]
                    end
                    rho_cheb_sweep_c24_mg_prs_c8 = rho1_cheb_sweep_c24_mg_prs_c8
                end
            end
            __inl_prolong_set_25_3_mg_prs_c8 = 1002
            for i_prolong_set_c25_mg_prs_c8 = 1:__inl_prolong_set_25_3_mg_prs_c8
                p1_prolong_set_c25_mg_prs_c8 = par1[i_prolong_set_c25_mg_prs_c8, 1]
                p2_prolong_set_c25_mg_prs_c8 = par1[i_prolong_set_c25_mg_prs_c8, 2]
                e1[i_prolong_set_c25_mg_prs_c8] = 0.5 * (u0[p1_prolong_set_c25_mg_prs_c8] + u0[p2_prolong_set_c25_mg_prs_c8])
            end
            __inl_zero_at_26_3_mg_prs_c8 = 6
            for k_zero_at_c26_mg_prs_c8 = 1:__inl_zero_at_26_3_mg_prs_c8
                v_zero_at_c26_mg_prs_c8 = lp1[k_zero_at_c26_mg_prs_c8]
                e1[v_zero_at_c26_mg_prs_c8] = 0.0
            end
            __inl_add_to_27_3_mg_prs_c8 = 1002
            for i_add_to_c27_mg_prs_c8 = 1:__inl_add_to_27_3_mg_prs_c8
                u1[i_add_to_c27_mg_prs_c8] = u1[i_add_to_c27_mg_prs_c8] + e1[i_add_to_c27_mg_prs_c8]
            end
            for sc5_mg_prs_c8 = 1:nu2
                __inl_cheb_sweep_28_3_mg_prs_c8 = lmax[2]
                __inl_cheb_sweep_28_17_mg_prs_c8 = 6
                __inl_cheb_sweep_28_18_mg_prs_c8 = 1816
                __inl_cheb_sweep_28_19_mg_prs_c8 = 1002
                lmin_cheb_sweep_c28_mg_prs_c8 = __inl_cheb_sweep_28_3_mg_prs_c8 / cratio
                theta_cheb_sweep_c28_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_28_3_mg_prs_c8 + lmin_cheb_sweep_c28_mg_prs_c8)
                delta_cheb_sweep_c28_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_28_3_mg_prs_c8 - lmin_cheb_sweep_c28_mg_prs_c8)
                sig_cheb_sweep_c28_mg_prs_c8 = theta_cheb_sweep_c28_mg_prs_c8 / delta_cheb_sweep_c28_mg_prs_c8
                rho_cheb_sweep_c28_mg_prs_c8 = 1.0 / sig_cheb_sweep_c28_mg_prs_c8
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = 1:__inl_cheb_sweep_28_19_mg_prs_c8
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = 1:__inl_cheb_sweep_28_18_mg_prs_c8
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8]
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8)
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8)
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8)
                end
                for i_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = 1:__inl_cheb_sweep_28_19_mg_prs_c8
                    r1[i_residual_set_c1_cheb_sweep_c28_mg_prs_c8] = f1[i_residual_set_c1_cheb_sweep_c28_mg_prs_c8] - r1[i_residual_set_c1_cheb_sweep_c28_mg_prs_c8]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = 1:__inl_cheb_sweep_28_17_mg_prs_c8
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_prs_c8]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_prs_c8] = 0.0
                end
                for i_cheb_sweep_c28_mg_prs_c8 = 1:__inl_cheb_sweep_28_19_mg_prs_c8
                    e1[i_cheb_sweep_c28_mg_prs_c8] = r1[i_cheb_sweep_c28_mg_prs_c8] / (dg1[i_cheb_sweep_c28_mg_prs_c8] * theta_cheb_sweep_c28_mg_prs_c8)
                    u1[i_cheb_sweep_c28_mg_prs_c8] = u1[i_cheb_sweep_c28_mg_prs_c8] + e1[i_cheb_sweep_c28_mg_prs_c8]
                end
                for j_cheb_sweep_c28_mg_prs_c8 = 2:cdeg
                    rho1_cheb_sweep_c28_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c28_mg_prs_c8 - rho_cheb_sweep_c28_mg_prs_c8)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = 1:__inl_cheb_sweep_28_19_mg_prs_c8
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = 1:__inl_cheb_sweep_28_18_mg_prs_c8
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8]
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8)
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8)
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8)
                    end
                    for i_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = 1:__inl_cheb_sweep_28_19_mg_prs_c8
                        r1[i_residual_set_c2_cheb_sweep_c28_mg_prs_c8] = f1[i_residual_set_c2_cheb_sweep_c28_mg_prs_c8] - r1[i_residual_set_c2_cheb_sweep_c28_mg_prs_c8]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = 1:__inl_cheb_sweep_28_17_mg_prs_c8
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_prs_c8]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_prs_c8] = 0.0
                    end
                    for i2_cheb_sweep_c28_mg_prs_c8 = 1:__inl_cheb_sweep_28_19_mg_prs_c8
                        e1[i2_cheb_sweep_c28_mg_prs_c8] = rho1_cheb_sweep_c28_mg_prs_c8 * rho_cheb_sweep_c28_mg_prs_c8 * e1[i2_cheb_sweep_c28_mg_prs_c8] + (((2.0rho1_cheb_sweep_c28_mg_prs_c8) / delta_cheb_sweep_c28_mg_prs_c8) * r1[i2_cheb_sweep_c28_mg_prs_c8]) / dg1[i2_cheb_sweep_c28_mg_prs_c8]
                        u1[i2_cheb_sweep_c28_mg_prs_c8] = u1[i2_cheb_sweep_c28_mg_prs_c8] + e1[i2_cheb_sweep_c28_mg_prs_c8]
                    end
                    rho_cheb_sweep_c28_mg_prs_c8 = rho1_cheb_sweep_c28_mg_prs_c8
                end
            end
            __inl_prolong_set_29_3_mg_prs_c8 = 3820
            for i_prolong_set_c29_mg_prs_c8 = 1:__inl_prolong_set_29_3_mg_prs_c8
                p1_prolong_set_c29_mg_prs_c8 = par2[i_prolong_set_c29_mg_prs_c8, 1]
                p2_prolong_set_c29_mg_prs_c8 = par2[i_prolong_set_c29_mg_prs_c8, 2]
                e2[i_prolong_set_c29_mg_prs_c8] = 0.5 * (u1[p1_prolong_set_c29_mg_prs_c8] + u1[p2_prolong_set_c29_mg_prs_c8])
            end
            __inl_zero_at_30_3_mg_prs_c8 = 12
            for k_zero_at_c30_mg_prs_c8 = 1:__inl_zero_at_30_3_mg_prs_c8
                v_zero_at_c30_mg_prs_c8 = lp2[k_zero_at_c30_mg_prs_c8]
                e2[v_zero_at_c30_mg_prs_c8] = 0.0
            end
            __inl_add_to_31_3_mg_prs_c8 = 3820
            for i_add_to_c31_mg_prs_c8 = 1:__inl_add_to_31_3_mg_prs_c8
                u2[i_add_to_c31_mg_prs_c8] = u2[i_add_to_c31_mg_prs_c8] + e2[i_add_to_c31_mg_prs_c8]
            end
            for sc6_mg_prs_c8 = 1:nu2
                __inl_cheb_sweep_32_3_mg_prs_c8 = lmax[3]
                __inl_cheb_sweep_32_17_mg_prs_c8 = 12
                __inl_cheb_sweep_32_18_mg_prs_c8 = 7264
                __inl_cheb_sweep_32_19_mg_prs_c8 = 3820
                lmin_cheb_sweep_c32_mg_prs_c8 = __inl_cheb_sweep_32_3_mg_prs_c8 / cratio
                theta_cheb_sweep_c32_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_32_3_mg_prs_c8 + lmin_cheb_sweep_c32_mg_prs_c8)
                delta_cheb_sweep_c32_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_32_3_mg_prs_c8 - lmin_cheb_sweep_c32_mg_prs_c8)
                sig_cheb_sweep_c32_mg_prs_c8 = theta_cheb_sweep_c32_mg_prs_c8 / delta_cheb_sweep_c32_mg_prs_c8
                rho_cheb_sweep_c32_mg_prs_c8 = 1.0 / sig_cheb_sweep_c32_mg_prs_c8
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = 1:__inl_cheb_sweep_32_19_mg_prs_c8
                    r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] = __inl_mg_prs_8_1 * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = 1:__inl_cheb_sweep_32_18_mg_prs_c8
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = __inl_mg_prs_8_2 * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8]
                    r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] = r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8)
                    r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] = r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8)
                    r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] = r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8)
                end
                for i_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = 1:__inl_cheb_sweep_32_19_mg_prs_c8
                    r2[i_residual_set_c1_cheb_sweep_c32_mg_prs_c8] = f2[i_residual_set_c1_cheb_sweep_c32_mg_prs_c8] - r2[i_residual_set_c1_cheb_sweep_c32_mg_prs_c8]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = 1:__inl_cheb_sweep_32_17_mg_prs_c8
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = lp2[k_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_prs_c8]
                    r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_prs_c8] = 0.0
                end
                for i_cheb_sweep_c32_mg_prs_c8 = 1:__inl_cheb_sweep_32_19_mg_prs_c8
                    e2[i_cheb_sweep_c32_mg_prs_c8] = r2[i_cheb_sweep_c32_mg_prs_c8] / (dg2[i_cheb_sweep_c32_mg_prs_c8] * theta_cheb_sweep_c32_mg_prs_c8)
                    u2[i_cheb_sweep_c32_mg_prs_c8] = u2[i_cheb_sweep_c32_mg_prs_c8] + e2[i_cheb_sweep_c32_mg_prs_c8]
                end
                for j_cheb_sweep_c32_mg_prs_c8 = 2:cdeg
                    rho1_cheb_sweep_c32_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c32_mg_prs_c8 - rho_cheb_sweep_c32_mg_prs_c8)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = 1:__inl_cheb_sweep_32_19_mg_prs_c8
                        r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] = __inl_mg_prs_8_1 * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = 1:__inl_cheb_sweep_32_18_mg_prs_c8
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = __inl_mg_prs_8_2 * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8]
                        r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] = r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8)
                        r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] = r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8)
                        r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] = r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8)
                    end
                    for i_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = 1:__inl_cheb_sweep_32_19_mg_prs_c8
                        r2[i_residual_set_c2_cheb_sweep_c32_mg_prs_c8] = f2[i_residual_set_c2_cheb_sweep_c32_mg_prs_c8] - r2[i_residual_set_c2_cheb_sweep_c32_mg_prs_c8]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = 1:__inl_cheb_sweep_32_17_mg_prs_c8
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = lp2[k_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_prs_c8]
                        r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_prs_c8] = 0.0
                    end
                    for i2_cheb_sweep_c32_mg_prs_c8 = 1:__inl_cheb_sweep_32_19_mg_prs_c8
                        e2[i2_cheb_sweep_c32_mg_prs_c8] = rho1_cheb_sweep_c32_mg_prs_c8 * rho_cheb_sweep_c32_mg_prs_c8 * e2[i2_cheb_sweep_c32_mg_prs_c8] + (((2.0rho1_cheb_sweep_c32_mg_prs_c8) / delta_cheb_sweep_c32_mg_prs_c8) * r2[i2_cheb_sweep_c32_mg_prs_c8]) / dg2[i2_cheb_sweep_c32_mg_prs_c8]
                        u2[i2_cheb_sweep_c32_mg_prs_c8] = u2[i2_cheb_sweep_c32_mg_prs_c8] + e2[i2_cheb_sweep_c32_mg_prs_c8]
                    end
                    rho_cheb_sweep_c32_mg_prs_c8 = rho1_cheb_sweep_c32_mg_prs_c8
                end
            end
            __inl_prolong_set_33_3_mg_prs_c8 = 14904
            for i_prolong_set_c33_mg_prs_c8 = 1:__inl_prolong_set_33_3_mg_prs_c8
                p1_prolong_set_c33_mg_prs_c8 = par3[i_prolong_set_c33_mg_prs_c8, 1]
                p2_prolong_set_c33_mg_prs_c8 = par3[i_prolong_set_c33_mg_prs_c8, 2]
                e3[i_prolong_set_c33_mg_prs_c8] = 0.5 * (u2[p1_prolong_set_c33_mg_prs_c8] + u2[p2_prolong_set_c33_mg_prs_c8])
            end
            __inl_zero_at_34_3_mg_prs_c8 = 24
            for k_zero_at_c34_mg_prs_c8 = 1:__inl_zero_at_34_3_mg_prs_c8
                v_zero_at_c34_mg_prs_c8 = lp3[k_zero_at_c34_mg_prs_c8]
                e3[v_zero_at_c34_mg_prs_c8] = 0.0
            end
            __inl_add_to_35_3_mg_prs_c8 = 14904
            for i_add_to_c35_mg_prs_c8 = 1:__inl_add_to_35_3_mg_prs_c8
                phi[i_add_to_c35_mg_prs_c8] = phi[i_add_to_c35_mg_prs_c8] + e3[i_add_to_c35_mg_prs_c8]
            end
            for sc7_mg_prs_c8 = 1:nu2
                __inl_cheb_sweep_36_3_mg_prs_c8 = lmax[4]
                __inl_cheb_sweep_36_17_mg_prs_c8 = 24
                __inl_cheb_sweep_36_18_mg_prs_c8 = 29056
                __inl_cheb_sweep_36_19_mg_prs_c8 = 14904
                lmin_cheb_sweep_c36_mg_prs_c8 = __inl_cheb_sweep_36_3_mg_prs_c8 / cratio
                theta_cheb_sweep_c36_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_36_3_mg_prs_c8 + lmin_cheb_sweep_c36_mg_prs_c8)
                delta_cheb_sweep_c36_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_36_3_mg_prs_c8 - lmin_cheb_sweep_c36_mg_prs_c8)
                sig_cheb_sweep_c36_mg_prs_c8 = theta_cheb_sweep_c36_mg_prs_c8 / delta_cheb_sweep_c36_mg_prs_c8
                rho_cheb_sweep_c36_mg_prs_c8 = 1.0 / sig_cheb_sweep_c36_mg_prs_c8
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = 1:__inl_cheb_sweep_36_19_mg_prs_c8
                    r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] = __inl_mg_prs_8_1 * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = 1:__inl_cheb_sweep_36_18_mg_prs_c8
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = __inl_mg_prs_8_2 * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8]
                    r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] = r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8)
                    r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] = r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8)
                    r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] = r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8)
                end
                for i_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = 1:__inl_cheb_sweep_36_19_mg_prs_c8
                    r3[i_residual_set_c1_cheb_sweep_c36_mg_prs_c8] = fp[i_residual_set_c1_cheb_sweep_c36_mg_prs_c8] - r3[i_residual_set_c1_cheb_sweep_c36_mg_prs_c8]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = 1:__inl_cheb_sweep_36_17_mg_prs_c8
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = lp3[k_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_prs_c8]
                    r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_prs_c8] = 0.0
                end
                for i_cheb_sweep_c36_mg_prs_c8 = 1:__inl_cheb_sweep_36_19_mg_prs_c8
                    e3[i_cheb_sweep_c36_mg_prs_c8] = r3[i_cheb_sweep_c36_mg_prs_c8] / (dg3[i_cheb_sweep_c36_mg_prs_c8] * theta_cheb_sweep_c36_mg_prs_c8)
                    phi[i_cheb_sweep_c36_mg_prs_c8] = phi[i_cheb_sweep_c36_mg_prs_c8] + e3[i_cheb_sweep_c36_mg_prs_c8]
                end
                for j_cheb_sweep_c36_mg_prs_c8 = 2:cdeg
                    rho1_cheb_sweep_c36_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c36_mg_prs_c8 - rho_cheb_sweep_c36_mg_prs_c8)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = 1:__inl_cheb_sweep_36_19_mg_prs_c8
                        r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] = __inl_mg_prs_8_1 * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = 1:__inl_cheb_sweep_36_18_mg_prs_c8
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = __inl_mg_prs_8_2 * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8]
                        r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] = r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8)
                        r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] = r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8)
                        r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] = r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8)
                    end
                    for i_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = 1:__inl_cheb_sweep_36_19_mg_prs_c8
                        r3[i_residual_set_c2_cheb_sweep_c36_mg_prs_c8] = fp[i_residual_set_c2_cheb_sweep_c36_mg_prs_c8] - r3[i_residual_set_c2_cheb_sweep_c36_mg_prs_c8]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = 1:__inl_cheb_sweep_36_17_mg_prs_c8
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = lp3[k_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_prs_c8]
                        r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_prs_c8] = 0.0
                    end
                    for i2_cheb_sweep_c36_mg_prs_c8 = 1:__inl_cheb_sweep_36_19_mg_prs_c8
                        e3[i2_cheb_sweep_c36_mg_prs_c8] = rho1_cheb_sweep_c36_mg_prs_c8 * rho_cheb_sweep_c36_mg_prs_c8 * e3[i2_cheb_sweep_c36_mg_prs_c8] + (((2.0rho1_cheb_sweep_c36_mg_prs_c8) / delta_cheb_sweep_c36_mg_prs_c8) * r3[i2_cheb_sweep_c36_mg_prs_c8]) / dg3[i2_cheb_sweep_c36_mg_prs_c8]
                        phi[i2_cheb_sweep_c36_mg_prs_c8] = phi[i2_cheb_sweep_c36_mg_prs_c8] + e3[i2_cheb_sweep_c36_mg_prs_c8]
                    end
                    rho_cheb_sweep_c36_mg_prs_c8 = rho1_cheb_sweep_c36_mg_prs_c8
                end
            end
            __inl_residual_set_37_11_mg_prs_c8 = 24
            __inl_residual_set_37_12_mg_prs_c8 = 29056
            __inl_residual_set_37_13_mg_prs_c8 = 14904
            for i_helm_apply_c1_residual_set_c37_mg_prs_c8 = 1:__inl_residual_set_37_13_mg_prs_c8
                r3[i_helm_apply_c1_residual_set_c37_mg_prs_c8] = __inl_mg_prs_8_1 * m3[i_helm_apply_c1_residual_set_c37_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c37_mg_prs_c8]
            end
            for c_helm_apply_c1_residual_set_c37_mg_prs_c8 = 1:__inl_residual_set_37_12_mg_prs_c8
                n1_helm_apply_c1_residual_set_c37_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 1]
                n2_helm_apply_c1_residual_set_c37_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 2]
                n3_helm_apply_c1_residual_set_c37_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 3]
                ux_helm_apply_c1_residual_set_c37_mg_prs_c8 = gx3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c37_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c37_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c37_mg_prs_c8]
                uy_helm_apply_c1_residual_set_c37_mg_prs_c8 = gy3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c37_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c37_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c37_mg_prs_c8]
                w_helm_apply_c1_residual_set_c37_mg_prs_c8 = __inl_mg_prs_8_2 * area3[c_helm_apply_c1_residual_set_c37_mg_prs_c8]
                r3[n1_helm_apply_c1_residual_set_c37_mg_prs_c8] = r3[n1_helm_apply_c1_residual_set_c37_mg_prs_c8] + w_helm_apply_c1_residual_set_c37_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c37_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c37_mg_prs_c8)
                r3[n2_helm_apply_c1_residual_set_c37_mg_prs_c8] = r3[n2_helm_apply_c1_residual_set_c37_mg_prs_c8] + w_helm_apply_c1_residual_set_c37_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c37_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c37_mg_prs_c8)
                r3[n3_helm_apply_c1_residual_set_c37_mg_prs_c8] = r3[n3_helm_apply_c1_residual_set_c37_mg_prs_c8] + w_helm_apply_c1_residual_set_c37_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c37_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c37_mg_prs_c8)
            end
            for i_residual_set_c37_mg_prs_c8 = 1:__inl_residual_set_37_13_mg_prs_c8
                r3[i_residual_set_c37_mg_prs_c8] = fp[i_residual_set_c37_mg_prs_c8] - r3[i_residual_set_c37_mg_prs_c8]
            end
            for k_zero_at_c2_residual_set_c37_mg_prs_c8 = 1:__inl_residual_set_37_11_mg_prs_c8
                v_zero_at_c2_residual_set_c37_mg_prs_c8 = lp3[k_zero_at_c2_residual_set_c37_mg_prs_c8]
                r3[v_zero_at_c2_residual_set_c37_mg_prs_c8] = 0.0
            end
            __inl_sqnorm_set_38_2_mg_prs_c8 = 14904
            rnv[1] = 0.0
            for i_sqnorm_set_c38_mg_prs_c8 = 1:__inl_sqnorm_set_38_2_mg_prs_c8
                rnv[1] = rnv[1] + r3[i_sqnorm_set_c38_mg_prs_c8] * r3[i_sqnorm_set_c38_mg_prs_c8]
            end
            rn_mg_prs_c8 = rnv[1]
            nitp[1] = nitp[1] + 1.0
        end
    end
    __inl_grad_apply_9_6 = 29056
    __inl_grad_apply_9_7 = 14904
    for i_grad_apply_c9 = 1:__inl_grad_apply_9_7
        qx[i_grad_apply_c9] = 0.0
        qy[i_grad_apply_c9] = 0.0
    end
    for c_grad_apply_c9 = 1:__inl_grad_apply_9_6
        n1_grad_apply_c9 = c2v3[c_grad_apply_c9, 1]
        n2_grad_apply_c9 = c2v3[c_grad_apply_c9, 2]
        n3_grad_apply_c9 = c2v3[c_grad_apply_c9, 3]
        w_grad_apply_c9 = area3[c_grad_apply_c9] / 3.0
        px_grad_apply_c9 = gx3[c_grad_apply_c9, 1] * phi[n1_grad_apply_c9] + gx3[c_grad_apply_c9, 2] * phi[n2_grad_apply_c9] + gx3[c_grad_apply_c9, 3] * phi[n3_grad_apply_c9]
        py_grad_apply_c9 = gy3[c_grad_apply_c9, 1] * phi[n1_grad_apply_c9] + gy3[c_grad_apply_c9, 2] * phi[n2_grad_apply_c9] + gy3[c_grad_apply_c9, 3] * phi[n3_grad_apply_c9]
        qx[n1_grad_apply_c9] = qx[n1_grad_apply_c9] + w_grad_apply_c9 * px_grad_apply_c9
        qx[n2_grad_apply_c9] = qx[n2_grad_apply_c9] + w_grad_apply_c9 * px_grad_apply_c9
        qx[n3_grad_apply_c9] = qx[n3_grad_apply_c9] + w_grad_apply_c9 * px_grad_apply_c9
        qy[n1_grad_apply_c9] = qy[n1_grad_apply_c9] + w_grad_apply_c9 * py_grad_apply_c9
        qy[n2_grad_apply_c9] = qy[n2_grad_apply_c9] + w_grad_apply_c9 * py_grad_apply_c9
        qy[n3_grad_apply_c9] = qy[n3_grad_apply_c9] + w_grad_apply_c9 * py_grad_apply_c9
    end
    for i4 = 1:14904
        unx[i4] = sx[i4] - ((dt / bd0) * qx[i4]) / m3[i4]
        uny[i4] = sy[i4] - ((dt / bd0) * qy[i4]) / m3[i4]
        pn[i4] = (p[i4] + phi[i4]) - (chi * nu * dv[i4]) / m3[i4]
    end
    __inl_set_at_10_5 = 728
    for k_set_at_c10 = 1:__inl_set_at_10_5
        v_set_at_c10 = lv3[k_set_at_c10]
        unx[v_set_at_c10] = amp * vbx[k_set_at_c10]
    end
    __inl_set_at_11_5 = 728
    for k_set_at_c11 = 1:__inl_set_at_11_5
        v_set_at_c11 = lv3[k_set_at_c11]
        uny[v_set_at_c11] = amp * vby[k_set_at_c11]
    end
end
