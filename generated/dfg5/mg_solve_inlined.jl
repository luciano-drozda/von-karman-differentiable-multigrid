function mg_solve(a, b, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, ainv0, nb0, nb1, nb2, nb3, nb4, c2v0, area0, gx0, gy0, m0, kd0, dg0, lst0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lst1, r1, e1, u1, f1, par1, c2v2, area2, gx2, gy2, m2, kd2, dg2, lst2, r2, e2, u2, f2, par2, c2v3, area3, gx3, gy3, m3, kd3, dg3, lst3, r3, e3, u3, f3, par3, c2v4, area4, gx4, gy4, m4, kd4, dg4, lst4, r4, e4, u4, f4, par4, rnv, niter)
    __inl_diag_set_1_5 = 274
    for i_diag_set_c1 = 1:__inl_diag_set_1_5
        dg0[i_diag_set_c1] = a * m0[i_diag_set_c1] + b * kd0[i_diag_set_c1]
    end
    __inl_diag_set_2_5 = 1002
    for i_diag_set_c2 = 1:__inl_diag_set_2_5
        dg1[i_diag_set_c2] = a * m1[i_diag_set_c2] + b * kd1[i_diag_set_c2]
    end
    __inl_diag_set_3_5 = 3820
    for i_diag_set_c3 = 1:__inl_diag_set_3_5
        dg2[i_diag_set_c3] = a * m2[i_diag_set_c3] + b * kd2[i_diag_set_c3]
    end
    __inl_diag_set_4_5 = 14904
    for i_diag_set_c4 = 1:__inl_diag_set_4_5
        dg3[i_diag_set_c4] = a * m3[i_diag_set_c4] + b * kd3[i_diag_set_c4]
    end
    __inl_diag_set_5_5 = 58864
    for i_diag_set_c5 = 1:__inl_diag_set_5_5
        dg4[i_diag_set_c5] = a * m4[i_diag_set_c5] + b * kd4[i_diag_set_c5]
    end
    for k_zero_at_c6 = 1:nb4
        v_zero_at_c6 = lst4[k_zero_at_c6]
        f4[v_zero_at_c6] = 0.0
    end
    __inl_sqnorm_set_7_2 = 58864
    rnv[1] = 0.0
    for i_sqnorm_set_c7 = 1:__inl_sqnorm_set_7_2
        rnv[1] = rnv[1] + f4[i_sqnorm_set_c7] * f4[i_sqnorm_set_c7]
    end
    tolsq = rtol * rtol * rnv[1] + atol * atol
    __inl_residual_set_8_12 = 116224
    __inl_residual_set_8_13 = 58864
    for i_helm_apply_c1_residual_set_c8 = 1:__inl_residual_set_8_13
        r4[i_helm_apply_c1_residual_set_c8] = a * m4[i_helm_apply_c1_residual_set_c8] * u4[i_helm_apply_c1_residual_set_c8]
    end
    for c_helm_apply_c1_residual_set_c8 = 1:__inl_residual_set_8_12
        n1_helm_apply_c1_residual_set_c8 = c2v4[c_helm_apply_c1_residual_set_c8, 1]
        n2_helm_apply_c1_residual_set_c8 = c2v4[c_helm_apply_c1_residual_set_c8, 2]
        n3_helm_apply_c1_residual_set_c8 = c2v4[c_helm_apply_c1_residual_set_c8, 3]
        ux_helm_apply_c1_residual_set_c8 = gx4[c_helm_apply_c1_residual_set_c8, 1] * u4[n1_helm_apply_c1_residual_set_c8] + gx4[c_helm_apply_c1_residual_set_c8, 2] * u4[n2_helm_apply_c1_residual_set_c8] + gx4[c_helm_apply_c1_residual_set_c8, 3] * u4[n3_helm_apply_c1_residual_set_c8]
        uy_helm_apply_c1_residual_set_c8 = gy4[c_helm_apply_c1_residual_set_c8, 1] * u4[n1_helm_apply_c1_residual_set_c8] + gy4[c_helm_apply_c1_residual_set_c8, 2] * u4[n2_helm_apply_c1_residual_set_c8] + gy4[c_helm_apply_c1_residual_set_c8, 3] * u4[n3_helm_apply_c1_residual_set_c8]
        w_helm_apply_c1_residual_set_c8 = b * area4[c_helm_apply_c1_residual_set_c8]
        r4[n1_helm_apply_c1_residual_set_c8] = r4[n1_helm_apply_c1_residual_set_c8] + w_helm_apply_c1_residual_set_c8 * (gx4[c_helm_apply_c1_residual_set_c8, 1] * ux_helm_apply_c1_residual_set_c8 + gy4[c_helm_apply_c1_residual_set_c8, 1] * uy_helm_apply_c1_residual_set_c8)
        r4[n2_helm_apply_c1_residual_set_c8] = r4[n2_helm_apply_c1_residual_set_c8] + w_helm_apply_c1_residual_set_c8 * (gx4[c_helm_apply_c1_residual_set_c8, 2] * ux_helm_apply_c1_residual_set_c8 + gy4[c_helm_apply_c1_residual_set_c8, 2] * uy_helm_apply_c1_residual_set_c8)
        r4[n3_helm_apply_c1_residual_set_c8] = r4[n3_helm_apply_c1_residual_set_c8] + w_helm_apply_c1_residual_set_c8 * (gx4[c_helm_apply_c1_residual_set_c8, 3] * ux_helm_apply_c1_residual_set_c8 + gy4[c_helm_apply_c1_residual_set_c8, 3] * uy_helm_apply_c1_residual_set_c8)
    end
    for i_residual_set_c8 = 1:__inl_residual_set_8_13
        r4[i_residual_set_c8] = f4[i_residual_set_c8] - r4[i_residual_set_c8]
    end
    for k_zero_at_c2_residual_set_c8 = 1:nb4
        v_zero_at_c2_residual_set_c8 = lst4[k_zero_at_c2_residual_set_c8]
        r4[v_zero_at_c2_residual_set_c8] = 0.0
    end
    __inl_sqnorm_set_9_2 = 58864
    rnv[1] = 0.0
    for i_sqnorm_set_c9 = 1:__inl_sqnorm_set_9_2
        rnv[1] = rnv[1] + r4[i_sqnorm_set_c9] * r4[i_sqnorm_set_c9]
    end
    rn = rnv[1]
    niter[1] = 0.0
    for kk = 1:maxit
        if rn > tolsq
            for sa1 = 1:nu1
                __inl_cheb_sweep_10_3 = lmax[5]
                __inl_cheb_sweep_10_18 = 116224
                __inl_cheb_sweep_10_19 = 58864
                lmin_cheb_sweep_c10 = __inl_cheb_sweep_10_3 / cratio
                theta_cheb_sweep_c10 = 0.5 * (__inl_cheb_sweep_10_3 + lmin_cheb_sweep_c10)
                delta_cheb_sweep_c10 = 0.5 * (__inl_cheb_sweep_10_3 - lmin_cheb_sweep_c10)
                sig_cheb_sweep_c10 = theta_cheb_sweep_c10 / delta_cheb_sweep_c10
                rho_cheb_sweep_c10 = 1.0 / sig_cheb_sweep_c10
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c10 = 1:__inl_cheb_sweep_10_19
                    r4[i_helm_apply_c1_residual_set_c1_cheb_sweep_c10] = a * m4[i_helm_apply_c1_residual_set_c1_cheb_sweep_c10] * u4[i_helm_apply_c1_residual_set_c1_cheb_sweep_c10]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c10 = 1:__inl_cheb_sweep_10_18
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c10 = c2v4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c10 = c2v4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c10 = c2v4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c10 = gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 1] * u4[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c10] + gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 2] * u4[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c10] + gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 3] * u4[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c10]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c10 = gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 1] * u4[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c10] + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 2] * u4[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c10] + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 3] * u4[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c10]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c10 = b * area4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10]
                    r4[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c10] = r4[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c10] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c10 * (gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c10 + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c10)
                    r4[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c10] = r4[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c10] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c10 * (gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c10 + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c10)
                    r4[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c10] = r4[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c10] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c10 * (gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c10 + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c10)
                end
                for i_residual_set_c1_cheb_sweep_c10 = 1:__inl_cheb_sweep_10_19
                    r4[i_residual_set_c1_cheb_sweep_c10] = f4[i_residual_set_c1_cheb_sweep_c10] - r4[i_residual_set_c1_cheb_sweep_c10]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c10 = 1:nb4
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c10 = lst4[k_zero_at_c2_residual_set_c1_cheb_sweep_c10]
                    r4[v_zero_at_c2_residual_set_c1_cheb_sweep_c10] = 0.0
                end
                for i_cheb_sweep_c10 = 1:__inl_cheb_sweep_10_19
                    e4[i_cheb_sweep_c10] = r4[i_cheb_sweep_c10] / (dg4[i_cheb_sweep_c10] * theta_cheb_sweep_c10)
                    u4[i_cheb_sweep_c10] = u4[i_cheb_sweep_c10] + e4[i_cheb_sweep_c10]
                end
                for j_cheb_sweep_c10 = 2:cdeg
                    rho1_cheb_sweep_c10 = 1.0 / (2.0sig_cheb_sweep_c10 - rho_cheb_sweep_c10)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c10 = 1:__inl_cheb_sweep_10_19
                        r4[i_helm_apply_c1_residual_set_c2_cheb_sweep_c10] = a * m4[i_helm_apply_c1_residual_set_c2_cheb_sweep_c10] * u4[i_helm_apply_c1_residual_set_c2_cheb_sweep_c10]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c10 = 1:__inl_cheb_sweep_10_18
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c10 = c2v4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c10 = c2v4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c10 = c2v4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c10 = gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 1] * u4[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c10] + gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 2] * u4[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c10] + gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 3] * u4[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c10]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c10 = gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 1] * u4[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c10] + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 2] * u4[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c10] + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 3] * u4[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c10]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c10 = b * area4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10]
                        r4[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c10] = r4[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c10] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c10 * (gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c10 + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c10)
                        r4[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c10] = r4[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c10] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c10 * (gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c10 + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c10)
                        r4[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c10] = r4[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c10] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c10 * (gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c10 + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c10)
                    end
                    for i_residual_set_c2_cheb_sweep_c10 = 1:__inl_cheb_sweep_10_19
                        r4[i_residual_set_c2_cheb_sweep_c10] = f4[i_residual_set_c2_cheb_sweep_c10] - r4[i_residual_set_c2_cheb_sweep_c10]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c10 = 1:nb4
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c10 = lst4[k_zero_at_c2_residual_set_c2_cheb_sweep_c10]
                        r4[v_zero_at_c2_residual_set_c2_cheb_sweep_c10] = 0.0
                    end
                    for i2_cheb_sweep_c10 = 1:__inl_cheb_sweep_10_19
                        e4[i2_cheb_sweep_c10] = rho1_cheb_sweep_c10 * rho_cheb_sweep_c10 * e4[i2_cheb_sweep_c10] + (((2.0rho1_cheb_sweep_c10) / delta_cheb_sweep_c10) * r4[i2_cheb_sweep_c10]) / dg4[i2_cheb_sweep_c10]
                        u4[i2_cheb_sweep_c10] = u4[i2_cheb_sweep_c10] + e4[i2_cheb_sweep_c10]
                    end
                    rho_cheb_sweep_c10 = rho1_cheb_sweep_c10
                end
            end
            __inl_residual_set_11_12 = 116224
            __inl_residual_set_11_13 = 58864
            for i_helm_apply_c1_residual_set_c11 = 1:__inl_residual_set_11_13
                r4[i_helm_apply_c1_residual_set_c11] = a * m4[i_helm_apply_c1_residual_set_c11] * u4[i_helm_apply_c1_residual_set_c11]
            end
            for c_helm_apply_c1_residual_set_c11 = 1:__inl_residual_set_11_12
                n1_helm_apply_c1_residual_set_c11 = c2v4[c_helm_apply_c1_residual_set_c11, 1]
                n2_helm_apply_c1_residual_set_c11 = c2v4[c_helm_apply_c1_residual_set_c11, 2]
                n3_helm_apply_c1_residual_set_c11 = c2v4[c_helm_apply_c1_residual_set_c11, 3]
                ux_helm_apply_c1_residual_set_c11 = gx4[c_helm_apply_c1_residual_set_c11, 1] * u4[n1_helm_apply_c1_residual_set_c11] + gx4[c_helm_apply_c1_residual_set_c11, 2] * u4[n2_helm_apply_c1_residual_set_c11] + gx4[c_helm_apply_c1_residual_set_c11, 3] * u4[n3_helm_apply_c1_residual_set_c11]
                uy_helm_apply_c1_residual_set_c11 = gy4[c_helm_apply_c1_residual_set_c11, 1] * u4[n1_helm_apply_c1_residual_set_c11] + gy4[c_helm_apply_c1_residual_set_c11, 2] * u4[n2_helm_apply_c1_residual_set_c11] + gy4[c_helm_apply_c1_residual_set_c11, 3] * u4[n3_helm_apply_c1_residual_set_c11]
                w_helm_apply_c1_residual_set_c11 = b * area4[c_helm_apply_c1_residual_set_c11]
                r4[n1_helm_apply_c1_residual_set_c11] = r4[n1_helm_apply_c1_residual_set_c11] + w_helm_apply_c1_residual_set_c11 * (gx4[c_helm_apply_c1_residual_set_c11, 1] * ux_helm_apply_c1_residual_set_c11 + gy4[c_helm_apply_c1_residual_set_c11, 1] * uy_helm_apply_c1_residual_set_c11)
                r4[n2_helm_apply_c1_residual_set_c11] = r4[n2_helm_apply_c1_residual_set_c11] + w_helm_apply_c1_residual_set_c11 * (gx4[c_helm_apply_c1_residual_set_c11, 2] * ux_helm_apply_c1_residual_set_c11 + gy4[c_helm_apply_c1_residual_set_c11, 2] * uy_helm_apply_c1_residual_set_c11)
                r4[n3_helm_apply_c1_residual_set_c11] = r4[n3_helm_apply_c1_residual_set_c11] + w_helm_apply_c1_residual_set_c11 * (gx4[c_helm_apply_c1_residual_set_c11, 3] * ux_helm_apply_c1_residual_set_c11 + gy4[c_helm_apply_c1_residual_set_c11, 3] * uy_helm_apply_c1_residual_set_c11)
            end
            for i_residual_set_c11 = 1:__inl_residual_set_11_13
                r4[i_residual_set_c11] = f4[i_residual_set_c11] - r4[i_residual_set_c11]
            end
            for k_zero_at_c2_residual_set_c11 = 1:nb4
                v_zero_at_c2_residual_set_c11 = lst4[k_zero_at_c2_residual_set_c11]
                r4[v_zero_at_c2_residual_set_c11] = 0.0
            end
            __inl_restrict_to_12_3 = 58864
            __inl_restrict_to_12_4 = 14904
            for j_restrict_to_c12 = 1:__inl_restrict_to_12_4
                f3[j_restrict_to_c12] = 0.0
            end
            for i_restrict_to_c12 = 1:__inl_restrict_to_12_3
                p1_restrict_to_c12 = par4[i_restrict_to_c12, 1]
                p2_restrict_to_c12 = par4[i_restrict_to_c12, 2]
                h_restrict_to_c12 = 0.5 * r4[i_restrict_to_c12]
                f3[p1_restrict_to_c12] = f3[p1_restrict_to_c12] + h_restrict_to_c12
                f3[p2_restrict_to_c12] = f3[p2_restrict_to_c12] + h_restrict_to_c12
            end
            for k_zero_at_c13 = 1:nb3
                v_zero_at_c13 = lst3[k_zero_at_c13]
                f3[v_zero_at_c13] = 0.0
            end
            __inl_fill_zero_14_2 = 14904
            for i_fill_zero_c14 = 1:__inl_fill_zero_14_2
                u3[i_fill_zero_c14] = 0.0
            end
            for sa2 = 1:nu1
                __inl_cheb_sweep_15_3 = lmax[4]
                __inl_cheb_sweep_15_18 = 29056
                __inl_cheb_sweep_15_19 = 14904
                lmin_cheb_sweep_c15 = __inl_cheb_sweep_15_3 / cratio
                theta_cheb_sweep_c15 = 0.5 * (__inl_cheb_sweep_15_3 + lmin_cheb_sweep_c15)
                delta_cheb_sweep_c15 = 0.5 * (__inl_cheb_sweep_15_3 - lmin_cheb_sweep_c15)
                sig_cheb_sweep_c15 = theta_cheb_sweep_c15 / delta_cheb_sweep_c15
                rho_cheb_sweep_c15 = 1.0 / sig_cheb_sweep_c15
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c15 = 1:__inl_cheb_sweep_15_19
                    r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c15] = a * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c15] * u3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c15]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c15 = 1:__inl_cheb_sweep_15_18
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c15 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c15 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c15 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c15 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 1] * u3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c15] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 2] * u3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c15] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 3] * u3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c15]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c15 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 1] * u3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c15] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 2] * u3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c15] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 3] * u3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c15]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c15 = b * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15]
                    r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c15] = r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c15] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c15 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c15 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c15)
                    r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c15] = r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c15] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c15 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c15 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c15)
                    r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c15] = r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c15] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c15 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c15 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c15)
                end
                for i_residual_set_c1_cheb_sweep_c15 = 1:__inl_cheb_sweep_15_19
                    r3[i_residual_set_c1_cheb_sweep_c15] = f3[i_residual_set_c1_cheb_sweep_c15] - r3[i_residual_set_c1_cheb_sweep_c15]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c15 = 1:nb3
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c15 = lst3[k_zero_at_c2_residual_set_c1_cheb_sweep_c15]
                    r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c15] = 0.0
                end
                for i_cheb_sweep_c15 = 1:__inl_cheb_sweep_15_19
                    e3[i_cheb_sweep_c15] = r3[i_cheb_sweep_c15] / (dg3[i_cheb_sweep_c15] * theta_cheb_sweep_c15)
                    u3[i_cheb_sweep_c15] = u3[i_cheb_sweep_c15] + e3[i_cheb_sweep_c15]
                end
                for j_cheb_sweep_c15 = 2:cdeg
                    rho1_cheb_sweep_c15 = 1.0 / (2.0sig_cheb_sweep_c15 - rho_cheb_sweep_c15)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c15 = 1:__inl_cheb_sweep_15_19
                        r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c15] = a * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c15] * u3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c15]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c15 = 1:__inl_cheb_sweep_15_18
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c15 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c15 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c15 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c15 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 1] * u3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c15] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 2] * u3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c15] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 3] * u3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c15]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c15 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 1] * u3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c15] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 2] * u3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c15] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 3] * u3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c15]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c15 = b * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15]
                        r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c15] = r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c15] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c15 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c15 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c15)
                        r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c15] = r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c15] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c15 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c15 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c15)
                        r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c15] = r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c15] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c15 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c15 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c15)
                    end
                    for i_residual_set_c2_cheb_sweep_c15 = 1:__inl_cheb_sweep_15_19
                        r3[i_residual_set_c2_cheb_sweep_c15] = f3[i_residual_set_c2_cheb_sweep_c15] - r3[i_residual_set_c2_cheb_sweep_c15]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c15 = 1:nb3
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c15 = lst3[k_zero_at_c2_residual_set_c2_cheb_sweep_c15]
                        r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c15] = 0.0
                    end
                    for i2_cheb_sweep_c15 = 1:__inl_cheb_sweep_15_19
                        e3[i2_cheb_sweep_c15] = rho1_cheb_sweep_c15 * rho_cheb_sweep_c15 * e3[i2_cheb_sweep_c15] + (((2.0rho1_cheb_sweep_c15) / delta_cheb_sweep_c15) * r3[i2_cheb_sweep_c15]) / dg3[i2_cheb_sweep_c15]
                        u3[i2_cheb_sweep_c15] = u3[i2_cheb_sweep_c15] + e3[i2_cheb_sweep_c15]
                    end
                    rho_cheb_sweep_c15 = rho1_cheb_sweep_c15
                end
            end
            __inl_residual_set_16_12 = 29056
            __inl_residual_set_16_13 = 14904
            for i_helm_apply_c1_residual_set_c16 = 1:__inl_residual_set_16_13
                r3[i_helm_apply_c1_residual_set_c16] = a * m3[i_helm_apply_c1_residual_set_c16] * u3[i_helm_apply_c1_residual_set_c16]
            end
            for c_helm_apply_c1_residual_set_c16 = 1:__inl_residual_set_16_12
                n1_helm_apply_c1_residual_set_c16 = c2v3[c_helm_apply_c1_residual_set_c16, 1]
                n2_helm_apply_c1_residual_set_c16 = c2v3[c_helm_apply_c1_residual_set_c16, 2]
                n3_helm_apply_c1_residual_set_c16 = c2v3[c_helm_apply_c1_residual_set_c16, 3]
                ux_helm_apply_c1_residual_set_c16 = gx3[c_helm_apply_c1_residual_set_c16, 1] * u3[n1_helm_apply_c1_residual_set_c16] + gx3[c_helm_apply_c1_residual_set_c16, 2] * u3[n2_helm_apply_c1_residual_set_c16] + gx3[c_helm_apply_c1_residual_set_c16, 3] * u3[n3_helm_apply_c1_residual_set_c16]
                uy_helm_apply_c1_residual_set_c16 = gy3[c_helm_apply_c1_residual_set_c16, 1] * u3[n1_helm_apply_c1_residual_set_c16] + gy3[c_helm_apply_c1_residual_set_c16, 2] * u3[n2_helm_apply_c1_residual_set_c16] + gy3[c_helm_apply_c1_residual_set_c16, 3] * u3[n3_helm_apply_c1_residual_set_c16]
                w_helm_apply_c1_residual_set_c16 = b * area3[c_helm_apply_c1_residual_set_c16]
                r3[n1_helm_apply_c1_residual_set_c16] = r3[n1_helm_apply_c1_residual_set_c16] + w_helm_apply_c1_residual_set_c16 * (gx3[c_helm_apply_c1_residual_set_c16, 1] * ux_helm_apply_c1_residual_set_c16 + gy3[c_helm_apply_c1_residual_set_c16, 1] * uy_helm_apply_c1_residual_set_c16)
                r3[n2_helm_apply_c1_residual_set_c16] = r3[n2_helm_apply_c1_residual_set_c16] + w_helm_apply_c1_residual_set_c16 * (gx3[c_helm_apply_c1_residual_set_c16, 2] * ux_helm_apply_c1_residual_set_c16 + gy3[c_helm_apply_c1_residual_set_c16, 2] * uy_helm_apply_c1_residual_set_c16)
                r3[n3_helm_apply_c1_residual_set_c16] = r3[n3_helm_apply_c1_residual_set_c16] + w_helm_apply_c1_residual_set_c16 * (gx3[c_helm_apply_c1_residual_set_c16, 3] * ux_helm_apply_c1_residual_set_c16 + gy3[c_helm_apply_c1_residual_set_c16, 3] * uy_helm_apply_c1_residual_set_c16)
            end
            for i_residual_set_c16 = 1:__inl_residual_set_16_13
                r3[i_residual_set_c16] = f3[i_residual_set_c16] - r3[i_residual_set_c16]
            end
            for k_zero_at_c2_residual_set_c16 = 1:nb3
                v_zero_at_c2_residual_set_c16 = lst3[k_zero_at_c2_residual_set_c16]
                r3[v_zero_at_c2_residual_set_c16] = 0.0
            end
            __inl_restrict_to_17_3 = 14904
            __inl_restrict_to_17_4 = 3820
            for j_restrict_to_c17 = 1:__inl_restrict_to_17_4
                f2[j_restrict_to_c17] = 0.0
            end
            for i_restrict_to_c17 = 1:__inl_restrict_to_17_3
                p1_restrict_to_c17 = par3[i_restrict_to_c17, 1]
                p2_restrict_to_c17 = par3[i_restrict_to_c17, 2]
                h_restrict_to_c17 = 0.5 * r3[i_restrict_to_c17]
                f2[p1_restrict_to_c17] = f2[p1_restrict_to_c17] + h_restrict_to_c17
                f2[p2_restrict_to_c17] = f2[p2_restrict_to_c17] + h_restrict_to_c17
            end
            for k_zero_at_c18 = 1:nb2
                v_zero_at_c18 = lst2[k_zero_at_c18]
                f2[v_zero_at_c18] = 0.0
            end
            __inl_fill_zero_19_2 = 3820
            for i_fill_zero_c19 = 1:__inl_fill_zero_19_2
                u2[i_fill_zero_c19] = 0.0
            end
            for sa3 = 1:nu1
                __inl_cheb_sweep_20_3 = lmax[3]
                __inl_cheb_sweep_20_18 = 7264
                __inl_cheb_sweep_20_19 = 3820
                lmin_cheb_sweep_c20 = __inl_cheb_sweep_20_3 / cratio
                theta_cheb_sweep_c20 = 0.5 * (__inl_cheb_sweep_20_3 + lmin_cheb_sweep_c20)
                delta_cheb_sweep_c20 = 0.5 * (__inl_cheb_sweep_20_3 - lmin_cheb_sweep_c20)
                sig_cheb_sweep_c20 = theta_cheb_sweep_c20 / delta_cheb_sweep_c20
                rho_cheb_sweep_c20 = 1.0 / sig_cheb_sweep_c20
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c20 = 1:__inl_cheb_sweep_20_19
                    r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c20] = a * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c20] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c20]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c20 = 1:__inl_cheb_sweep_20_18
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c20 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c20 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c20 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c20 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c20] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c20] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c20]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c20 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c20] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c20] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c20]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c20 = b * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20]
                    r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c20] = r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c20] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c20 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c20 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c20)
                    r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c20] = r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c20] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c20 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c20 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c20)
                    r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c20] = r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c20] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c20 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c20 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c20)
                end
                for i_residual_set_c1_cheb_sweep_c20 = 1:__inl_cheb_sweep_20_19
                    r2[i_residual_set_c1_cheb_sweep_c20] = f2[i_residual_set_c1_cheb_sweep_c20] - r2[i_residual_set_c1_cheb_sweep_c20]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c20 = 1:nb2
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c20 = lst2[k_zero_at_c2_residual_set_c1_cheb_sweep_c20]
                    r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c20] = 0.0
                end
                for i_cheb_sweep_c20 = 1:__inl_cheb_sweep_20_19
                    e2[i_cheb_sweep_c20] = r2[i_cheb_sweep_c20] / (dg2[i_cheb_sweep_c20] * theta_cheb_sweep_c20)
                    u2[i_cheb_sweep_c20] = u2[i_cheb_sweep_c20] + e2[i_cheb_sweep_c20]
                end
                for j_cheb_sweep_c20 = 2:cdeg
                    rho1_cheb_sweep_c20 = 1.0 / (2.0sig_cheb_sweep_c20 - rho_cheb_sweep_c20)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c20 = 1:__inl_cheb_sweep_20_19
                        r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c20] = a * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c20] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c20]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c20 = 1:__inl_cheb_sweep_20_18
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c20 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c20 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c20 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c20 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c20] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c20] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c20]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c20 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c20] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c20] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c20]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c20 = b * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20]
                        r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c20] = r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c20] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c20 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c20 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c20)
                        r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c20] = r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c20] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c20 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c20 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c20)
                        r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c20] = r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c20] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c20 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c20 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c20)
                    end
                    for i_residual_set_c2_cheb_sweep_c20 = 1:__inl_cheb_sweep_20_19
                        r2[i_residual_set_c2_cheb_sweep_c20] = f2[i_residual_set_c2_cheb_sweep_c20] - r2[i_residual_set_c2_cheb_sweep_c20]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c20 = 1:nb2
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c20 = lst2[k_zero_at_c2_residual_set_c2_cheb_sweep_c20]
                        r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c20] = 0.0
                    end
                    for i2_cheb_sweep_c20 = 1:__inl_cheb_sweep_20_19
                        e2[i2_cheb_sweep_c20] = rho1_cheb_sweep_c20 * rho_cheb_sweep_c20 * e2[i2_cheb_sweep_c20] + (((2.0rho1_cheb_sweep_c20) / delta_cheb_sweep_c20) * r2[i2_cheb_sweep_c20]) / dg2[i2_cheb_sweep_c20]
                        u2[i2_cheb_sweep_c20] = u2[i2_cheb_sweep_c20] + e2[i2_cheb_sweep_c20]
                    end
                    rho_cheb_sweep_c20 = rho1_cheb_sweep_c20
                end
            end
            __inl_residual_set_21_12 = 7264
            __inl_residual_set_21_13 = 3820
            for i_helm_apply_c1_residual_set_c21 = 1:__inl_residual_set_21_13
                r2[i_helm_apply_c1_residual_set_c21] = a * m2[i_helm_apply_c1_residual_set_c21] * u2[i_helm_apply_c1_residual_set_c21]
            end
            for c_helm_apply_c1_residual_set_c21 = 1:__inl_residual_set_21_12
                n1_helm_apply_c1_residual_set_c21 = c2v2[c_helm_apply_c1_residual_set_c21, 1]
                n2_helm_apply_c1_residual_set_c21 = c2v2[c_helm_apply_c1_residual_set_c21, 2]
                n3_helm_apply_c1_residual_set_c21 = c2v2[c_helm_apply_c1_residual_set_c21, 3]
                ux_helm_apply_c1_residual_set_c21 = gx2[c_helm_apply_c1_residual_set_c21, 1] * u2[n1_helm_apply_c1_residual_set_c21] + gx2[c_helm_apply_c1_residual_set_c21, 2] * u2[n2_helm_apply_c1_residual_set_c21] + gx2[c_helm_apply_c1_residual_set_c21, 3] * u2[n3_helm_apply_c1_residual_set_c21]
                uy_helm_apply_c1_residual_set_c21 = gy2[c_helm_apply_c1_residual_set_c21, 1] * u2[n1_helm_apply_c1_residual_set_c21] + gy2[c_helm_apply_c1_residual_set_c21, 2] * u2[n2_helm_apply_c1_residual_set_c21] + gy2[c_helm_apply_c1_residual_set_c21, 3] * u2[n3_helm_apply_c1_residual_set_c21]
                w_helm_apply_c1_residual_set_c21 = b * area2[c_helm_apply_c1_residual_set_c21]
                r2[n1_helm_apply_c1_residual_set_c21] = r2[n1_helm_apply_c1_residual_set_c21] + w_helm_apply_c1_residual_set_c21 * (gx2[c_helm_apply_c1_residual_set_c21, 1] * ux_helm_apply_c1_residual_set_c21 + gy2[c_helm_apply_c1_residual_set_c21, 1] * uy_helm_apply_c1_residual_set_c21)
                r2[n2_helm_apply_c1_residual_set_c21] = r2[n2_helm_apply_c1_residual_set_c21] + w_helm_apply_c1_residual_set_c21 * (gx2[c_helm_apply_c1_residual_set_c21, 2] * ux_helm_apply_c1_residual_set_c21 + gy2[c_helm_apply_c1_residual_set_c21, 2] * uy_helm_apply_c1_residual_set_c21)
                r2[n3_helm_apply_c1_residual_set_c21] = r2[n3_helm_apply_c1_residual_set_c21] + w_helm_apply_c1_residual_set_c21 * (gx2[c_helm_apply_c1_residual_set_c21, 3] * ux_helm_apply_c1_residual_set_c21 + gy2[c_helm_apply_c1_residual_set_c21, 3] * uy_helm_apply_c1_residual_set_c21)
            end
            for i_residual_set_c21 = 1:__inl_residual_set_21_13
                r2[i_residual_set_c21] = f2[i_residual_set_c21] - r2[i_residual_set_c21]
            end
            for k_zero_at_c2_residual_set_c21 = 1:nb2
                v_zero_at_c2_residual_set_c21 = lst2[k_zero_at_c2_residual_set_c21]
                r2[v_zero_at_c2_residual_set_c21] = 0.0
            end
            __inl_restrict_to_22_3 = 3820
            __inl_restrict_to_22_4 = 1002
            for j_restrict_to_c22 = 1:__inl_restrict_to_22_4
                f1[j_restrict_to_c22] = 0.0
            end
            for i_restrict_to_c22 = 1:__inl_restrict_to_22_3
                p1_restrict_to_c22 = par2[i_restrict_to_c22, 1]
                p2_restrict_to_c22 = par2[i_restrict_to_c22, 2]
                h_restrict_to_c22 = 0.5 * r2[i_restrict_to_c22]
                f1[p1_restrict_to_c22] = f1[p1_restrict_to_c22] + h_restrict_to_c22
                f1[p2_restrict_to_c22] = f1[p2_restrict_to_c22] + h_restrict_to_c22
            end
            for k_zero_at_c23 = 1:nb1
                v_zero_at_c23 = lst1[k_zero_at_c23]
                f1[v_zero_at_c23] = 0.0
            end
            __inl_fill_zero_24_2 = 1002
            for i_fill_zero_c24 = 1:__inl_fill_zero_24_2
                u1[i_fill_zero_c24] = 0.0
            end
            for sa4 = 1:nu1
                __inl_cheb_sweep_25_3 = lmax[2]
                __inl_cheb_sweep_25_18 = 1816
                __inl_cheb_sweep_25_19 = 1002
                lmin_cheb_sweep_c25 = __inl_cheb_sweep_25_3 / cratio
                theta_cheb_sweep_c25 = 0.5 * (__inl_cheb_sweep_25_3 + lmin_cheb_sweep_c25)
                delta_cheb_sweep_c25 = 0.5 * (__inl_cheb_sweep_25_3 - lmin_cheb_sweep_c25)
                sig_cheb_sweep_c25 = theta_cheb_sweep_c25 / delta_cheb_sweep_c25
                rho_cheb_sweep_c25 = 1.0 / sig_cheb_sweep_c25
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c25 = 1:__inl_cheb_sweep_25_19
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c25] = a * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c25] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c25]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c25 = 1:__inl_cheb_sweep_25_18
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c25 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c25 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c25 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c25 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c25] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c25] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c25]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c25 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c25] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c25] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c25]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c25 = b * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25]
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c25] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c25] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c25 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c25 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c25)
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c25] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c25] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c25 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c25 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c25)
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c25] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c25] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c25 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c25 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c25)
                end
                for i_residual_set_c1_cheb_sweep_c25 = 1:__inl_cheb_sweep_25_19
                    r1[i_residual_set_c1_cheb_sweep_c25] = f1[i_residual_set_c1_cheb_sweep_c25] - r1[i_residual_set_c1_cheb_sweep_c25]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c25 = 1:nb1
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c25 = lst1[k_zero_at_c2_residual_set_c1_cheb_sweep_c25]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c25] = 0.0
                end
                for i_cheb_sweep_c25 = 1:__inl_cheb_sweep_25_19
                    e1[i_cheb_sweep_c25] = r1[i_cheb_sweep_c25] / (dg1[i_cheb_sweep_c25] * theta_cheb_sweep_c25)
                    u1[i_cheb_sweep_c25] = u1[i_cheb_sweep_c25] + e1[i_cheb_sweep_c25]
                end
                for j_cheb_sweep_c25 = 2:cdeg
                    rho1_cheb_sweep_c25 = 1.0 / (2.0sig_cheb_sweep_c25 - rho_cheb_sweep_c25)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c25 = 1:__inl_cheb_sweep_25_19
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c25] = a * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c25] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c25]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c25 = 1:__inl_cheb_sweep_25_18
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c25 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c25 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c25 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c25 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c25] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c25] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c25]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c25 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c25] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c25] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c25]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c25 = b * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25]
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c25] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c25] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c25 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c25 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c25)
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c25] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c25] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c25 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c25 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c25)
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c25] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c25] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c25 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c25 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c25)
                    end
                    for i_residual_set_c2_cheb_sweep_c25 = 1:__inl_cheb_sweep_25_19
                        r1[i_residual_set_c2_cheb_sweep_c25] = f1[i_residual_set_c2_cheb_sweep_c25] - r1[i_residual_set_c2_cheb_sweep_c25]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c25 = 1:nb1
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c25 = lst1[k_zero_at_c2_residual_set_c2_cheb_sweep_c25]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c25] = 0.0
                    end
                    for i2_cheb_sweep_c25 = 1:__inl_cheb_sweep_25_19
                        e1[i2_cheb_sweep_c25] = rho1_cheb_sweep_c25 * rho_cheb_sweep_c25 * e1[i2_cheb_sweep_c25] + (((2.0rho1_cheb_sweep_c25) / delta_cheb_sweep_c25) * r1[i2_cheb_sweep_c25]) / dg1[i2_cheb_sweep_c25]
                        u1[i2_cheb_sweep_c25] = u1[i2_cheb_sweep_c25] + e1[i2_cheb_sweep_c25]
                    end
                    rho_cheb_sweep_c25 = rho1_cheb_sweep_c25
                end
            end
            __inl_residual_set_26_12 = 1816
            __inl_residual_set_26_13 = 1002
            for i_helm_apply_c1_residual_set_c26 = 1:__inl_residual_set_26_13
                r1[i_helm_apply_c1_residual_set_c26] = a * m1[i_helm_apply_c1_residual_set_c26] * u1[i_helm_apply_c1_residual_set_c26]
            end
            for c_helm_apply_c1_residual_set_c26 = 1:__inl_residual_set_26_12
                n1_helm_apply_c1_residual_set_c26 = c2v1[c_helm_apply_c1_residual_set_c26, 1]
                n2_helm_apply_c1_residual_set_c26 = c2v1[c_helm_apply_c1_residual_set_c26, 2]
                n3_helm_apply_c1_residual_set_c26 = c2v1[c_helm_apply_c1_residual_set_c26, 3]
                ux_helm_apply_c1_residual_set_c26 = gx1[c_helm_apply_c1_residual_set_c26, 1] * u1[n1_helm_apply_c1_residual_set_c26] + gx1[c_helm_apply_c1_residual_set_c26, 2] * u1[n2_helm_apply_c1_residual_set_c26] + gx1[c_helm_apply_c1_residual_set_c26, 3] * u1[n3_helm_apply_c1_residual_set_c26]
                uy_helm_apply_c1_residual_set_c26 = gy1[c_helm_apply_c1_residual_set_c26, 1] * u1[n1_helm_apply_c1_residual_set_c26] + gy1[c_helm_apply_c1_residual_set_c26, 2] * u1[n2_helm_apply_c1_residual_set_c26] + gy1[c_helm_apply_c1_residual_set_c26, 3] * u1[n3_helm_apply_c1_residual_set_c26]
                w_helm_apply_c1_residual_set_c26 = b * area1[c_helm_apply_c1_residual_set_c26]
                r1[n1_helm_apply_c1_residual_set_c26] = r1[n1_helm_apply_c1_residual_set_c26] + w_helm_apply_c1_residual_set_c26 * (gx1[c_helm_apply_c1_residual_set_c26, 1] * ux_helm_apply_c1_residual_set_c26 + gy1[c_helm_apply_c1_residual_set_c26, 1] * uy_helm_apply_c1_residual_set_c26)
                r1[n2_helm_apply_c1_residual_set_c26] = r1[n2_helm_apply_c1_residual_set_c26] + w_helm_apply_c1_residual_set_c26 * (gx1[c_helm_apply_c1_residual_set_c26, 2] * ux_helm_apply_c1_residual_set_c26 + gy1[c_helm_apply_c1_residual_set_c26, 2] * uy_helm_apply_c1_residual_set_c26)
                r1[n3_helm_apply_c1_residual_set_c26] = r1[n3_helm_apply_c1_residual_set_c26] + w_helm_apply_c1_residual_set_c26 * (gx1[c_helm_apply_c1_residual_set_c26, 3] * ux_helm_apply_c1_residual_set_c26 + gy1[c_helm_apply_c1_residual_set_c26, 3] * uy_helm_apply_c1_residual_set_c26)
            end
            for i_residual_set_c26 = 1:__inl_residual_set_26_13
                r1[i_residual_set_c26] = f1[i_residual_set_c26] - r1[i_residual_set_c26]
            end
            for k_zero_at_c2_residual_set_c26 = 1:nb1
                v_zero_at_c2_residual_set_c26 = lst1[k_zero_at_c2_residual_set_c26]
                r1[v_zero_at_c2_residual_set_c26] = 0.0
            end
            __inl_restrict_to_27_3 = 1002
            __inl_restrict_to_27_4 = 274
            for j_restrict_to_c27 = 1:__inl_restrict_to_27_4
                f0[j_restrict_to_c27] = 0.0
            end
            for i_restrict_to_c27 = 1:__inl_restrict_to_27_3
                p1_restrict_to_c27 = par1[i_restrict_to_c27, 1]
                p2_restrict_to_c27 = par1[i_restrict_to_c27, 2]
                h_restrict_to_c27 = 0.5 * r1[i_restrict_to_c27]
                f0[p1_restrict_to_c27] = f0[p1_restrict_to_c27] + h_restrict_to_c27
                f0[p2_restrict_to_c27] = f0[p2_restrict_to_c27] + h_restrict_to_c27
            end
            for k_zero_at_c28 = 1:nb0
                v_zero_at_c28 = lst0[k_zero_at_c28]
                f0[v_zero_at_c28] = 0.0
            end
            __inl_fill_zero_29_2 = 274
            for i_fill_zero_c29 = 1:__inl_fill_zero_29_2
                u0[i_fill_zero_c29] = 0.0
            end
            __inl_dense_solve_30_4 = 274
            for i_dense_solve_c30 = 1:__inl_dense_solve_30_4
                s_dense_solve_c30 = 0.0
                for j_dense_solve_c30 = 1:__inl_dense_solve_30_4
                    s_dense_solve_c30 = s_dense_solve_c30 + ainv0[i_dense_solve_c30, j_dense_solve_c30] * f0[j_dense_solve_c30]
                end
                u0[i_dense_solve_c30] = s_dense_solve_c30
            end
            __inl_prolong_set_31_3 = 1002
            for i_prolong_set_c31 = 1:__inl_prolong_set_31_3
                p1_prolong_set_c31 = par1[i_prolong_set_c31, 1]
                p2_prolong_set_c31 = par1[i_prolong_set_c31, 2]
                e1[i_prolong_set_c31] = 0.5 * (u0[p1_prolong_set_c31] + u0[p2_prolong_set_c31])
            end
            for k_zero_at_c32 = 1:nb1
                v_zero_at_c32 = lst1[k_zero_at_c32]
                e1[v_zero_at_c32] = 0.0
            end
            __inl_add_to_33_3 = 1002
            for i_add_to_c33 = 1:__inl_add_to_33_3
                u1[i_add_to_c33] = u1[i_add_to_c33] + e1[i_add_to_c33]
            end
            for sc5 = 1:nu2
                __inl_cheb_sweep_34_3 = lmax[2]
                __inl_cheb_sweep_34_18 = 1816
                __inl_cheb_sweep_34_19 = 1002
                lmin_cheb_sweep_c34 = __inl_cheb_sweep_34_3 / cratio
                theta_cheb_sweep_c34 = 0.5 * (__inl_cheb_sweep_34_3 + lmin_cheb_sweep_c34)
                delta_cheb_sweep_c34 = 0.5 * (__inl_cheb_sweep_34_3 - lmin_cheb_sweep_c34)
                sig_cheb_sweep_c34 = theta_cheb_sweep_c34 / delta_cheb_sweep_c34
                rho_cheb_sweep_c34 = 1.0 / sig_cheb_sweep_c34
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c34 = 1:__inl_cheb_sweep_34_19
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c34] = a * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c34] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c34]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c34 = 1:__inl_cheb_sweep_34_18
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c34 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c34 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c34 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c34 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c34] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c34] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c34]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c34 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c34] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c34] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c34]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c34 = b * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34]
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c34] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c34] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c34 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c34 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c34)
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c34] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c34] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c34 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c34 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c34)
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c34] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c34] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c34 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c34 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c34)
                end
                for i_residual_set_c1_cheb_sweep_c34 = 1:__inl_cheb_sweep_34_19
                    r1[i_residual_set_c1_cheb_sweep_c34] = f1[i_residual_set_c1_cheb_sweep_c34] - r1[i_residual_set_c1_cheb_sweep_c34]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c34 = 1:nb1
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c34 = lst1[k_zero_at_c2_residual_set_c1_cheb_sweep_c34]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c34] = 0.0
                end
                for i_cheb_sweep_c34 = 1:__inl_cheb_sweep_34_19
                    e1[i_cheb_sweep_c34] = r1[i_cheb_sweep_c34] / (dg1[i_cheb_sweep_c34] * theta_cheb_sweep_c34)
                    u1[i_cheb_sweep_c34] = u1[i_cheb_sweep_c34] + e1[i_cheb_sweep_c34]
                end
                for j_cheb_sweep_c34 = 2:cdeg
                    rho1_cheb_sweep_c34 = 1.0 / (2.0sig_cheb_sweep_c34 - rho_cheb_sweep_c34)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c34 = 1:__inl_cheb_sweep_34_19
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c34] = a * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c34] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c34]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c34 = 1:__inl_cheb_sweep_34_18
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c34 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c34 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c34 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c34 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c34] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c34] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c34]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c34 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c34] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c34] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c34]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c34 = b * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34]
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c34] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c34] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c34 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c34 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c34)
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c34] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c34] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c34 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c34 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c34)
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c34] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c34] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c34 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c34 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c34)
                    end
                    for i_residual_set_c2_cheb_sweep_c34 = 1:__inl_cheb_sweep_34_19
                        r1[i_residual_set_c2_cheb_sweep_c34] = f1[i_residual_set_c2_cheb_sweep_c34] - r1[i_residual_set_c2_cheb_sweep_c34]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c34 = 1:nb1
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c34 = lst1[k_zero_at_c2_residual_set_c2_cheb_sweep_c34]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c34] = 0.0
                    end
                    for i2_cheb_sweep_c34 = 1:__inl_cheb_sweep_34_19
                        e1[i2_cheb_sweep_c34] = rho1_cheb_sweep_c34 * rho_cheb_sweep_c34 * e1[i2_cheb_sweep_c34] + (((2.0rho1_cheb_sweep_c34) / delta_cheb_sweep_c34) * r1[i2_cheb_sweep_c34]) / dg1[i2_cheb_sweep_c34]
                        u1[i2_cheb_sweep_c34] = u1[i2_cheb_sweep_c34] + e1[i2_cheb_sweep_c34]
                    end
                    rho_cheb_sweep_c34 = rho1_cheb_sweep_c34
                end
            end
            __inl_prolong_set_35_3 = 3820
            for i_prolong_set_c35 = 1:__inl_prolong_set_35_3
                p1_prolong_set_c35 = par2[i_prolong_set_c35, 1]
                p2_prolong_set_c35 = par2[i_prolong_set_c35, 2]
                e2[i_prolong_set_c35] = 0.5 * (u1[p1_prolong_set_c35] + u1[p2_prolong_set_c35])
            end
            for k_zero_at_c36 = 1:nb2
                v_zero_at_c36 = lst2[k_zero_at_c36]
                e2[v_zero_at_c36] = 0.0
            end
            __inl_add_to_37_3 = 3820
            for i_add_to_c37 = 1:__inl_add_to_37_3
                u2[i_add_to_c37] = u2[i_add_to_c37] + e2[i_add_to_c37]
            end
            for sc6 = 1:nu2
                __inl_cheb_sweep_38_3 = lmax[3]
                __inl_cheb_sweep_38_18 = 7264
                __inl_cheb_sweep_38_19 = 3820
                lmin_cheb_sweep_c38 = __inl_cheb_sweep_38_3 / cratio
                theta_cheb_sweep_c38 = 0.5 * (__inl_cheb_sweep_38_3 + lmin_cheb_sweep_c38)
                delta_cheb_sweep_c38 = 0.5 * (__inl_cheb_sweep_38_3 - lmin_cheb_sweep_c38)
                sig_cheb_sweep_c38 = theta_cheb_sweep_c38 / delta_cheb_sweep_c38
                rho_cheb_sweep_c38 = 1.0 / sig_cheb_sweep_c38
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c38 = 1:__inl_cheb_sweep_38_19
                    r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c38] = a * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c38] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c38]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c38 = 1:__inl_cheb_sweep_38_18
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c38 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c38 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c38 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c38 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c38] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c38] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c38]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c38 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c38] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c38] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c38]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c38 = b * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38]
                    r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c38] = r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c38] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c38 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c38 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c38)
                    r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c38] = r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c38] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c38 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c38 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c38)
                    r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c38] = r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c38] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c38 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c38 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c38)
                end
                for i_residual_set_c1_cheb_sweep_c38 = 1:__inl_cheb_sweep_38_19
                    r2[i_residual_set_c1_cheb_sweep_c38] = f2[i_residual_set_c1_cheb_sweep_c38] - r2[i_residual_set_c1_cheb_sweep_c38]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c38 = 1:nb2
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c38 = lst2[k_zero_at_c2_residual_set_c1_cheb_sweep_c38]
                    r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c38] = 0.0
                end
                for i_cheb_sweep_c38 = 1:__inl_cheb_sweep_38_19
                    e2[i_cheb_sweep_c38] = r2[i_cheb_sweep_c38] / (dg2[i_cheb_sweep_c38] * theta_cheb_sweep_c38)
                    u2[i_cheb_sweep_c38] = u2[i_cheb_sweep_c38] + e2[i_cheb_sweep_c38]
                end
                for j_cheb_sweep_c38 = 2:cdeg
                    rho1_cheb_sweep_c38 = 1.0 / (2.0sig_cheb_sweep_c38 - rho_cheb_sweep_c38)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c38 = 1:__inl_cheb_sweep_38_19
                        r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c38] = a * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c38] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c38]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c38 = 1:__inl_cheb_sweep_38_18
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c38 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c38 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c38 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c38 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c38] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c38] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c38]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c38 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c38] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c38] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c38]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c38 = b * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38]
                        r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c38] = r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c38] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c38 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c38 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c38)
                        r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c38] = r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c38] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c38 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c38 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c38)
                        r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c38] = r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c38] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c38 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c38 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c38)
                    end
                    for i_residual_set_c2_cheb_sweep_c38 = 1:__inl_cheb_sweep_38_19
                        r2[i_residual_set_c2_cheb_sweep_c38] = f2[i_residual_set_c2_cheb_sweep_c38] - r2[i_residual_set_c2_cheb_sweep_c38]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c38 = 1:nb2
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c38 = lst2[k_zero_at_c2_residual_set_c2_cheb_sweep_c38]
                        r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c38] = 0.0
                    end
                    for i2_cheb_sweep_c38 = 1:__inl_cheb_sweep_38_19
                        e2[i2_cheb_sweep_c38] = rho1_cheb_sweep_c38 * rho_cheb_sweep_c38 * e2[i2_cheb_sweep_c38] + (((2.0rho1_cheb_sweep_c38) / delta_cheb_sweep_c38) * r2[i2_cheb_sweep_c38]) / dg2[i2_cheb_sweep_c38]
                        u2[i2_cheb_sweep_c38] = u2[i2_cheb_sweep_c38] + e2[i2_cheb_sweep_c38]
                    end
                    rho_cheb_sweep_c38 = rho1_cheb_sweep_c38
                end
            end
            __inl_prolong_set_39_3 = 14904
            for i_prolong_set_c39 = 1:__inl_prolong_set_39_3
                p1_prolong_set_c39 = par3[i_prolong_set_c39, 1]
                p2_prolong_set_c39 = par3[i_prolong_set_c39, 2]
                e3[i_prolong_set_c39] = 0.5 * (u2[p1_prolong_set_c39] + u2[p2_prolong_set_c39])
            end
            for k_zero_at_c40 = 1:nb3
                v_zero_at_c40 = lst3[k_zero_at_c40]
                e3[v_zero_at_c40] = 0.0
            end
            __inl_add_to_41_3 = 14904
            for i_add_to_c41 = 1:__inl_add_to_41_3
                u3[i_add_to_c41] = u3[i_add_to_c41] + e3[i_add_to_c41]
            end
            for sc7 = 1:nu2
                __inl_cheb_sweep_42_3 = lmax[4]
                __inl_cheb_sweep_42_18 = 29056
                __inl_cheb_sweep_42_19 = 14904
                lmin_cheb_sweep_c42 = __inl_cheb_sweep_42_3 / cratio
                theta_cheb_sweep_c42 = 0.5 * (__inl_cheb_sweep_42_3 + lmin_cheb_sweep_c42)
                delta_cheb_sweep_c42 = 0.5 * (__inl_cheb_sweep_42_3 - lmin_cheb_sweep_c42)
                sig_cheb_sweep_c42 = theta_cheb_sweep_c42 / delta_cheb_sweep_c42
                rho_cheb_sweep_c42 = 1.0 / sig_cheb_sweep_c42
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c42 = 1:__inl_cheb_sweep_42_19
                    r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c42] = a * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c42] * u3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c42]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c42 = 1:__inl_cheb_sweep_42_18
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c42 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c42 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c42 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c42 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 1] * u3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c42] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 2] * u3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c42] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 3] * u3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c42]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c42 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 1] * u3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c42] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 2] * u3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c42] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 3] * u3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c42]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c42 = b * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42]
                    r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c42] = r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c42] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c42 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c42 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c42)
                    r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c42] = r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c42] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c42 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c42 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c42)
                    r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c42] = r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c42] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c42 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c42 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c42)
                end
                for i_residual_set_c1_cheb_sweep_c42 = 1:__inl_cheb_sweep_42_19
                    r3[i_residual_set_c1_cheb_sweep_c42] = f3[i_residual_set_c1_cheb_sweep_c42] - r3[i_residual_set_c1_cheb_sweep_c42]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c42 = 1:nb3
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c42 = lst3[k_zero_at_c2_residual_set_c1_cheb_sweep_c42]
                    r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c42] = 0.0
                end
                for i_cheb_sweep_c42 = 1:__inl_cheb_sweep_42_19
                    e3[i_cheb_sweep_c42] = r3[i_cheb_sweep_c42] / (dg3[i_cheb_sweep_c42] * theta_cheb_sweep_c42)
                    u3[i_cheb_sweep_c42] = u3[i_cheb_sweep_c42] + e3[i_cheb_sweep_c42]
                end
                for j_cheb_sweep_c42 = 2:cdeg
                    rho1_cheb_sweep_c42 = 1.0 / (2.0sig_cheb_sweep_c42 - rho_cheb_sweep_c42)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c42 = 1:__inl_cheb_sweep_42_19
                        r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c42] = a * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c42] * u3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c42]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c42 = 1:__inl_cheb_sweep_42_18
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c42 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c42 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c42 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c42 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 1] * u3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c42] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 2] * u3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c42] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 3] * u3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c42]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c42 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 1] * u3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c42] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 2] * u3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c42] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 3] * u3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c42]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c42 = b * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42]
                        r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c42] = r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c42] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c42 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c42 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c42)
                        r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c42] = r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c42] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c42 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c42 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c42)
                        r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c42] = r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c42] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c42 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c42 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c42)
                    end
                    for i_residual_set_c2_cheb_sweep_c42 = 1:__inl_cheb_sweep_42_19
                        r3[i_residual_set_c2_cheb_sweep_c42] = f3[i_residual_set_c2_cheb_sweep_c42] - r3[i_residual_set_c2_cheb_sweep_c42]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c42 = 1:nb3
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c42 = lst3[k_zero_at_c2_residual_set_c2_cheb_sweep_c42]
                        r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c42] = 0.0
                    end
                    for i2_cheb_sweep_c42 = 1:__inl_cheb_sweep_42_19
                        e3[i2_cheb_sweep_c42] = rho1_cheb_sweep_c42 * rho_cheb_sweep_c42 * e3[i2_cheb_sweep_c42] + (((2.0rho1_cheb_sweep_c42) / delta_cheb_sweep_c42) * r3[i2_cheb_sweep_c42]) / dg3[i2_cheb_sweep_c42]
                        u3[i2_cheb_sweep_c42] = u3[i2_cheb_sweep_c42] + e3[i2_cheb_sweep_c42]
                    end
                    rho_cheb_sweep_c42 = rho1_cheb_sweep_c42
                end
            end
            __inl_prolong_set_43_3 = 58864
            for i_prolong_set_c43 = 1:__inl_prolong_set_43_3
                p1_prolong_set_c43 = par4[i_prolong_set_c43, 1]
                p2_prolong_set_c43 = par4[i_prolong_set_c43, 2]
                e4[i_prolong_set_c43] = 0.5 * (u3[p1_prolong_set_c43] + u3[p2_prolong_set_c43])
            end
            for k_zero_at_c44 = 1:nb4
                v_zero_at_c44 = lst4[k_zero_at_c44]
                e4[v_zero_at_c44] = 0.0
            end
            __inl_add_to_45_3 = 58864
            for i_add_to_c45 = 1:__inl_add_to_45_3
                u4[i_add_to_c45] = u4[i_add_to_c45] + e4[i_add_to_c45]
            end
            for sc8 = 1:nu2
                __inl_cheb_sweep_46_3 = lmax[5]
                __inl_cheb_sweep_46_18 = 116224
                __inl_cheb_sweep_46_19 = 58864
                lmin_cheb_sweep_c46 = __inl_cheb_sweep_46_3 / cratio
                theta_cheb_sweep_c46 = 0.5 * (__inl_cheb_sweep_46_3 + lmin_cheb_sweep_c46)
                delta_cheb_sweep_c46 = 0.5 * (__inl_cheb_sweep_46_3 - lmin_cheb_sweep_c46)
                sig_cheb_sweep_c46 = theta_cheb_sweep_c46 / delta_cheb_sweep_c46
                rho_cheb_sweep_c46 = 1.0 / sig_cheb_sweep_c46
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c46 = 1:__inl_cheb_sweep_46_19
                    r4[i_helm_apply_c1_residual_set_c1_cheb_sweep_c46] = a * m4[i_helm_apply_c1_residual_set_c1_cheb_sweep_c46] * u4[i_helm_apply_c1_residual_set_c1_cheb_sweep_c46]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c46 = 1:__inl_cheb_sweep_46_18
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c46 = c2v4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c46 = c2v4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c46 = c2v4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c46 = gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 1] * u4[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c46] + gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 2] * u4[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c46] + gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 3] * u4[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c46]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c46 = gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 1] * u4[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c46] + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 2] * u4[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c46] + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 3] * u4[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c46]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c46 = b * area4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46]
                    r4[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c46] = r4[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c46] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c46 * (gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c46 + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c46)
                    r4[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c46] = r4[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c46] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c46 * (gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c46 + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c46)
                    r4[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c46] = r4[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c46] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c46 * (gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c46 + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c46)
                end
                for i_residual_set_c1_cheb_sweep_c46 = 1:__inl_cheb_sweep_46_19
                    r4[i_residual_set_c1_cheb_sweep_c46] = f4[i_residual_set_c1_cheb_sweep_c46] - r4[i_residual_set_c1_cheb_sweep_c46]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c46 = 1:nb4
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c46 = lst4[k_zero_at_c2_residual_set_c1_cheb_sweep_c46]
                    r4[v_zero_at_c2_residual_set_c1_cheb_sweep_c46] = 0.0
                end
                for i_cheb_sweep_c46 = 1:__inl_cheb_sweep_46_19
                    e4[i_cheb_sweep_c46] = r4[i_cheb_sweep_c46] / (dg4[i_cheb_sweep_c46] * theta_cheb_sweep_c46)
                    u4[i_cheb_sweep_c46] = u4[i_cheb_sweep_c46] + e4[i_cheb_sweep_c46]
                end
                for j_cheb_sweep_c46 = 2:cdeg
                    rho1_cheb_sweep_c46 = 1.0 / (2.0sig_cheb_sweep_c46 - rho_cheb_sweep_c46)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c46 = 1:__inl_cheb_sweep_46_19
                        r4[i_helm_apply_c1_residual_set_c2_cheb_sweep_c46] = a * m4[i_helm_apply_c1_residual_set_c2_cheb_sweep_c46] * u4[i_helm_apply_c1_residual_set_c2_cheb_sweep_c46]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c46 = 1:__inl_cheb_sweep_46_18
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c46 = c2v4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c46 = c2v4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c46 = c2v4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c46 = gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 1] * u4[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c46] + gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 2] * u4[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c46] + gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 3] * u4[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c46]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c46 = gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 1] * u4[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c46] + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 2] * u4[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c46] + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 3] * u4[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c46]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c46 = b * area4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46]
                        r4[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c46] = r4[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c46] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c46 * (gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c46 + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c46)
                        r4[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c46] = r4[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c46] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c46 * (gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c46 + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c46)
                        r4[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c46] = r4[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c46] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c46 * (gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c46 + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c46)
                    end
                    for i_residual_set_c2_cheb_sweep_c46 = 1:__inl_cheb_sweep_46_19
                        r4[i_residual_set_c2_cheb_sweep_c46] = f4[i_residual_set_c2_cheb_sweep_c46] - r4[i_residual_set_c2_cheb_sweep_c46]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c46 = 1:nb4
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c46 = lst4[k_zero_at_c2_residual_set_c2_cheb_sweep_c46]
                        r4[v_zero_at_c2_residual_set_c2_cheb_sweep_c46] = 0.0
                    end
                    for i2_cheb_sweep_c46 = 1:__inl_cheb_sweep_46_19
                        e4[i2_cheb_sweep_c46] = rho1_cheb_sweep_c46 * rho_cheb_sweep_c46 * e4[i2_cheb_sweep_c46] + (((2.0rho1_cheb_sweep_c46) / delta_cheb_sweep_c46) * r4[i2_cheb_sweep_c46]) / dg4[i2_cheb_sweep_c46]
                        u4[i2_cheb_sweep_c46] = u4[i2_cheb_sweep_c46] + e4[i2_cheb_sweep_c46]
                    end
                    rho_cheb_sweep_c46 = rho1_cheb_sweep_c46
                end
            end
            __inl_residual_set_47_12 = 116224
            __inl_residual_set_47_13 = 58864
            for i_helm_apply_c1_residual_set_c47 = 1:__inl_residual_set_47_13
                r4[i_helm_apply_c1_residual_set_c47] = a * m4[i_helm_apply_c1_residual_set_c47] * u4[i_helm_apply_c1_residual_set_c47]
            end
            for c_helm_apply_c1_residual_set_c47 = 1:__inl_residual_set_47_12
                n1_helm_apply_c1_residual_set_c47 = c2v4[c_helm_apply_c1_residual_set_c47, 1]
                n2_helm_apply_c1_residual_set_c47 = c2v4[c_helm_apply_c1_residual_set_c47, 2]
                n3_helm_apply_c1_residual_set_c47 = c2v4[c_helm_apply_c1_residual_set_c47, 3]
                ux_helm_apply_c1_residual_set_c47 = gx4[c_helm_apply_c1_residual_set_c47, 1] * u4[n1_helm_apply_c1_residual_set_c47] + gx4[c_helm_apply_c1_residual_set_c47, 2] * u4[n2_helm_apply_c1_residual_set_c47] + gx4[c_helm_apply_c1_residual_set_c47, 3] * u4[n3_helm_apply_c1_residual_set_c47]
                uy_helm_apply_c1_residual_set_c47 = gy4[c_helm_apply_c1_residual_set_c47, 1] * u4[n1_helm_apply_c1_residual_set_c47] + gy4[c_helm_apply_c1_residual_set_c47, 2] * u4[n2_helm_apply_c1_residual_set_c47] + gy4[c_helm_apply_c1_residual_set_c47, 3] * u4[n3_helm_apply_c1_residual_set_c47]
                w_helm_apply_c1_residual_set_c47 = b * area4[c_helm_apply_c1_residual_set_c47]
                r4[n1_helm_apply_c1_residual_set_c47] = r4[n1_helm_apply_c1_residual_set_c47] + w_helm_apply_c1_residual_set_c47 * (gx4[c_helm_apply_c1_residual_set_c47, 1] * ux_helm_apply_c1_residual_set_c47 + gy4[c_helm_apply_c1_residual_set_c47, 1] * uy_helm_apply_c1_residual_set_c47)
                r4[n2_helm_apply_c1_residual_set_c47] = r4[n2_helm_apply_c1_residual_set_c47] + w_helm_apply_c1_residual_set_c47 * (gx4[c_helm_apply_c1_residual_set_c47, 2] * ux_helm_apply_c1_residual_set_c47 + gy4[c_helm_apply_c1_residual_set_c47, 2] * uy_helm_apply_c1_residual_set_c47)
                r4[n3_helm_apply_c1_residual_set_c47] = r4[n3_helm_apply_c1_residual_set_c47] + w_helm_apply_c1_residual_set_c47 * (gx4[c_helm_apply_c1_residual_set_c47, 3] * ux_helm_apply_c1_residual_set_c47 + gy4[c_helm_apply_c1_residual_set_c47, 3] * uy_helm_apply_c1_residual_set_c47)
            end
            for i_residual_set_c47 = 1:__inl_residual_set_47_13
                r4[i_residual_set_c47] = f4[i_residual_set_c47] - r4[i_residual_set_c47]
            end
            for k_zero_at_c2_residual_set_c47 = 1:nb4
                v_zero_at_c2_residual_set_c47 = lst4[k_zero_at_c2_residual_set_c47]
                r4[v_zero_at_c2_residual_set_c47] = 0.0
            end
            __inl_sqnorm_set_48_2 = 58864
            rnv[1] = 0.0
            for i_sqnorm_set_c48 = 1:__inl_sqnorm_set_48_2
                rnv[1] = rnv[1] + r4[i_sqnorm_set_c48] * r4[i_sqnorm_set_c48]
            end
            rn = rnv[1]
            niter[1] = niter[1] + 1.0
        end
    end
end
