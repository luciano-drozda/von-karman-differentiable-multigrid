function mg_solve(a, b, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, ainv0, nb0, nb1, nb2, nb3, c2v0, area0, gx0, gy0, m0, kd0, dg0, lst0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lst1, r1, e1, u1, f1, par1, c2v2, area2, gx2, gy2, m2, kd2, dg2, lst2, r2, e2, u2, f2, par2, c2v3, area3, gx3, gy3, m3, kd3, dg3, lst3, r3, e3, u3, f3, par3, rnv, niter)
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
    for k_zero_at_c5 = 1:nb3
        v_zero_at_c5 = lst3[k_zero_at_c5]
        f3[v_zero_at_c5] = 0.0
    end
    __inl_sqnorm_set_6_2 = 14904
    rnv[1] = 0.0
    for i_sqnorm_set_c6 = 1:__inl_sqnorm_set_6_2
        rnv[1] = rnv[1] + f3[i_sqnorm_set_c6] * f3[i_sqnorm_set_c6]
    end
    tolsq = rtol * rtol * rnv[1] + atol * atol
    __inl_residual_set_7_12 = 29056
    __inl_residual_set_7_13 = 14904
    for i_helm_apply_c1_residual_set_c7 = 1:__inl_residual_set_7_13
        r3[i_helm_apply_c1_residual_set_c7] = a * m3[i_helm_apply_c1_residual_set_c7] * u3[i_helm_apply_c1_residual_set_c7]
    end
    for c_helm_apply_c1_residual_set_c7 = 1:__inl_residual_set_7_12
        n1_helm_apply_c1_residual_set_c7 = c2v3[c_helm_apply_c1_residual_set_c7, 1]
        n2_helm_apply_c1_residual_set_c7 = c2v3[c_helm_apply_c1_residual_set_c7, 2]
        n3_helm_apply_c1_residual_set_c7 = c2v3[c_helm_apply_c1_residual_set_c7, 3]
        ux_helm_apply_c1_residual_set_c7 = gx3[c_helm_apply_c1_residual_set_c7, 1] * u3[n1_helm_apply_c1_residual_set_c7] + gx3[c_helm_apply_c1_residual_set_c7, 2] * u3[n2_helm_apply_c1_residual_set_c7] + gx3[c_helm_apply_c1_residual_set_c7, 3] * u3[n3_helm_apply_c1_residual_set_c7]
        uy_helm_apply_c1_residual_set_c7 = gy3[c_helm_apply_c1_residual_set_c7, 1] * u3[n1_helm_apply_c1_residual_set_c7] + gy3[c_helm_apply_c1_residual_set_c7, 2] * u3[n2_helm_apply_c1_residual_set_c7] + gy3[c_helm_apply_c1_residual_set_c7, 3] * u3[n3_helm_apply_c1_residual_set_c7]
        w_helm_apply_c1_residual_set_c7 = b * area3[c_helm_apply_c1_residual_set_c7]
        r3[n1_helm_apply_c1_residual_set_c7] = r3[n1_helm_apply_c1_residual_set_c7] + w_helm_apply_c1_residual_set_c7 * (gx3[c_helm_apply_c1_residual_set_c7, 1] * ux_helm_apply_c1_residual_set_c7 + gy3[c_helm_apply_c1_residual_set_c7, 1] * uy_helm_apply_c1_residual_set_c7)
        r3[n2_helm_apply_c1_residual_set_c7] = r3[n2_helm_apply_c1_residual_set_c7] + w_helm_apply_c1_residual_set_c7 * (gx3[c_helm_apply_c1_residual_set_c7, 2] * ux_helm_apply_c1_residual_set_c7 + gy3[c_helm_apply_c1_residual_set_c7, 2] * uy_helm_apply_c1_residual_set_c7)
        r3[n3_helm_apply_c1_residual_set_c7] = r3[n3_helm_apply_c1_residual_set_c7] + w_helm_apply_c1_residual_set_c7 * (gx3[c_helm_apply_c1_residual_set_c7, 3] * ux_helm_apply_c1_residual_set_c7 + gy3[c_helm_apply_c1_residual_set_c7, 3] * uy_helm_apply_c1_residual_set_c7)
    end
    for i_residual_set_c7 = 1:__inl_residual_set_7_13
        r3[i_residual_set_c7] = f3[i_residual_set_c7] - r3[i_residual_set_c7]
    end
    for k_zero_at_c2_residual_set_c7 = 1:nb3
        v_zero_at_c2_residual_set_c7 = lst3[k_zero_at_c2_residual_set_c7]
        r3[v_zero_at_c2_residual_set_c7] = 0.0
    end
    __inl_sqnorm_set_8_2 = 14904
    rnv[1] = 0.0
    for i_sqnorm_set_c8 = 1:__inl_sqnorm_set_8_2
        rnv[1] = rnv[1] + r3[i_sqnorm_set_c8] * r3[i_sqnorm_set_c8]
    end
    rn = rnv[1]
    niter[1] = 0.0
    for kk = 1:maxit
        if rn > tolsq
            for sa1 = 1:nu1
                __inl_cheb_sweep_9_3 = lmax[4]
                __inl_cheb_sweep_9_18 = 29056
                __inl_cheb_sweep_9_19 = 14904
                lmin_cheb_sweep_c9 = __inl_cheb_sweep_9_3 / cratio
                theta_cheb_sweep_c9 = 0.5 * (__inl_cheb_sweep_9_3 + lmin_cheb_sweep_c9)
                delta_cheb_sweep_c9 = 0.5 * (__inl_cheb_sweep_9_3 - lmin_cheb_sweep_c9)
                sig_cheb_sweep_c9 = theta_cheb_sweep_c9 / delta_cheb_sweep_c9
                rho_cheb_sweep_c9 = 1.0 / sig_cheb_sweep_c9
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c9 = 1:__inl_cheb_sweep_9_19
                    r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9] = a * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9] * u3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c9 = 1:__inl_cheb_sweep_9_18
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 1] * u3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 2] * u3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 3] * u3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 1] * u3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 2] * u3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 3] * u3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c9 = b * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9]
                    r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9] = r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c9 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9)
                    r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9] = r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c9 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9)
                    r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9] = r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c9 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9)
                end
                for i_residual_set_c1_cheb_sweep_c9 = 1:__inl_cheb_sweep_9_19
                    r3[i_residual_set_c1_cheb_sweep_c9] = f3[i_residual_set_c1_cheb_sweep_c9] - r3[i_residual_set_c1_cheb_sweep_c9]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c9 = 1:nb3
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c9 = lst3[k_zero_at_c2_residual_set_c1_cheb_sweep_c9]
                    r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c9] = 0.0
                end
                for i_cheb_sweep_c9 = 1:__inl_cheb_sweep_9_19
                    e3[i_cheb_sweep_c9] = r3[i_cheb_sweep_c9] / (dg3[i_cheb_sweep_c9] * theta_cheb_sweep_c9)
                    u3[i_cheb_sweep_c9] = u3[i_cheb_sweep_c9] + e3[i_cheb_sweep_c9]
                end
                for j_cheb_sweep_c9 = 2:cdeg
                    rho1_cheb_sweep_c9 = 1.0 / (2.0sig_cheb_sweep_c9 - rho_cheb_sweep_c9)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c9 = 1:__inl_cheb_sweep_9_19
                        r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9] = a * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9] * u3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c9 = 1:__inl_cheb_sweep_9_18
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 1] * u3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 2] * u3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 3] * u3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 1] * u3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 2] * u3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 3] * u3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c9 = b * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9]
                        r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9] = r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c9 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9)
                        r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9] = r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c9 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9)
                        r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9] = r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c9 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9)
                    end
                    for i_residual_set_c2_cheb_sweep_c9 = 1:__inl_cheb_sweep_9_19
                        r3[i_residual_set_c2_cheb_sweep_c9] = f3[i_residual_set_c2_cheb_sweep_c9] - r3[i_residual_set_c2_cheb_sweep_c9]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c9 = 1:nb3
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c9 = lst3[k_zero_at_c2_residual_set_c2_cheb_sweep_c9]
                        r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c9] = 0.0
                    end
                    for i2_cheb_sweep_c9 = 1:__inl_cheb_sweep_9_19
                        e3[i2_cheb_sweep_c9] = rho1_cheb_sweep_c9 * rho_cheb_sweep_c9 * e3[i2_cheb_sweep_c9] + (((2.0rho1_cheb_sweep_c9) / delta_cheb_sweep_c9) * r3[i2_cheb_sweep_c9]) / dg3[i2_cheb_sweep_c9]
                        u3[i2_cheb_sweep_c9] = u3[i2_cheb_sweep_c9] + e3[i2_cheb_sweep_c9]
                    end
                    rho_cheb_sweep_c9 = rho1_cheb_sweep_c9
                end
            end
            __inl_residual_set_10_12 = 29056
            __inl_residual_set_10_13 = 14904
            for i_helm_apply_c1_residual_set_c10 = 1:__inl_residual_set_10_13
                r3[i_helm_apply_c1_residual_set_c10] = a * m3[i_helm_apply_c1_residual_set_c10] * u3[i_helm_apply_c1_residual_set_c10]
            end
            for c_helm_apply_c1_residual_set_c10 = 1:__inl_residual_set_10_12
                n1_helm_apply_c1_residual_set_c10 = c2v3[c_helm_apply_c1_residual_set_c10, 1]
                n2_helm_apply_c1_residual_set_c10 = c2v3[c_helm_apply_c1_residual_set_c10, 2]
                n3_helm_apply_c1_residual_set_c10 = c2v3[c_helm_apply_c1_residual_set_c10, 3]
                ux_helm_apply_c1_residual_set_c10 = gx3[c_helm_apply_c1_residual_set_c10, 1] * u3[n1_helm_apply_c1_residual_set_c10] + gx3[c_helm_apply_c1_residual_set_c10, 2] * u3[n2_helm_apply_c1_residual_set_c10] + gx3[c_helm_apply_c1_residual_set_c10, 3] * u3[n3_helm_apply_c1_residual_set_c10]
                uy_helm_apply_c1_residual_set_c10 = gy3[c_helm_apply_c1_residual_set_c10, 1] * u3[n1_helm_apply_c1_residual_set_c10] + gy3[c_helm_apply_c1_residual_set_c10, 2] * u3[n2_helm_apply_c1_residual_set_c10] + gy3[c_helm_apply_c1_residual_set_c10, 3] * u3[n3_helm_apply_c1_residual_set_c10]
                w_helm_apply_c1_residual_set_c10 = b * area3[c_helm_apply_c1_residual_set_c10]
                r3[n1_helm_apply_c1_residual_set_c10] = r3[n1_helm_apply_c1_residual_set_c10] + w_helm_apply_c1_residual_set_c10 * (gx3[c_helm_apply_c1_residual_set_c10, 1] * ux_helm_apply_c1_residual_set_c10 + gy3[c_helm_apply_c1_residual_set_c10, 1] * uy_helm_apply_c1_residual_set_c10)
                r3[n2_helm_apply_c1_residual_set_c10] = r3[n2_helm_apply_c1_residual_set_c10] + w_helm_apply_c1_residual_set_c10 * (gx3[c_helm_apply_c1_residual_set_c10, 2] * ux_helm_apply_c1_residual_set_c10 + gy3[c_helm_apply_c1_residual_set_c10, 2] * uy_helm_apply_c1_residual_set_c10)
                r3[n3_helm_apply_c1_residual_set_c10] = r3[n3_helm_apply_c1_residual_set_c10] + w_helm_apply_c1_residual_set_c10 * (gx3[c_helm_apply_c1_residual_set_c10, 3] * ux_helm_apply_c1_residual_set_c10 + gy3[c_helm_apply_c1_residual_set_c10, 3] * uy_helm_apply_c1_residual_set_c10)
            end
            for i_residual_set_c10 = 1:__inl_residual_set_10_13
                r3[i_residual_set_c10] = f3[i_residual_set_c10] - r3[i_residual_set_c10]
            end
            for k_zero_at_c2_residual_set_c10 = 1:nb3
                v_zero_at_c2_residual_set_c10 = lst3[k_zero_at_c2_residual_set_c10]
                r3[v_zero_at_c2_residual_set_c10] = 0.0
            end
            __inl_restrict_to_11_3 = 14904
            __inl_restrict_to_11_4 = 3820
            for j_restrict_to_c11 = 1:__inl_restrict_to_11_4
                f2[j_restrict_to_c11] = 0.0
            end
            for i_restrict_to_c11 = 1:__inl_restrict_to_11_3
                p1_restrict_to_c11 = par3[i_restrict_to_c11, 1]
                p2_restrict_to_c11 = par3[i_restrict_to_c11, 2]
                h_restrict_to_c11 = 0.5 * r3[i_restrict_to_c11]
                f2[p1_restrict_to_c11] = f2[p1_restrict_to_c11] + h_restrict_to_c11
                f2[p2_restrict_to_c11] = f2[p2_restrict_to_c11] + h_restrict_to_c11
            end
            for k_zero_at_c12 = 1:nb2
                v_zero_at_c12 = lst2[k_zero_at_c12]
                f2[v_zero_at_c12] = 0.0
            end
            __inl_fill_zero_13_2 = 3820
            for i_fill_zero_c13 = 1:__inl_fill_zero_13_2
                u2[i_fill_zero_c13] = 0.0
            end
            for sa2 = 1:nu1
                __inl_cheb_sweep_14_3 = lmax[3]
                __inl_cheb_sweep_14_18 = 7264
                __inl_cheb_sweep_14_19 = 3820
                lmin_cheb_sweep_c14 = __inl_cheb_sweep_14_3 / cratio
                theta_cheb_sweep_c14 = 0.5 * (__inl_cheb_sweep_14_3 + lmin_cheb_sweep_c14)
                delta_cheb_sweep_c14 = 0.5 * (__inl_cheb_sweep_14_3 - lmin_cheb_sweep_c14)
                sig_cheb_sweep_c14 = theta_cheb_sweep_c14 / delta_cheb_sweep_c14
                rho_cheb_sweep_c14 = 1.0 / sig_cheb_sweep_c14
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c14 = 1:__inl_cheb_sweep_14_19
                    r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14] = a * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c14 = 1:__inl_cheb_sweep_14_18
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c14 = b * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14]
                    r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14] = r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c14 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14)
                    r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14] = r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c14 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14)
                    r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14] = r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c14 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14)
                end
                for i_residual_set_c1_cheb_sweep_c14 = 1:__inl_cheb_sweep_14_19
                    r2[i_residual_set_c1_cheb_sweep_c14] = f2[i_residual_set_c1_cheb_sweep_c14] - r2[i_residual_set_c1_cheb_sweep_c14]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c14 = 1:nb2
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c14 = lst2[k_zero_at_c2_residual_set_c1_cheb_sweep_c14]
                    r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c14] = 0.0
                end
                for i_cheb_sweep_c14 = 1:__inl_cheb_sweep_14_19
                    e2[i_cheb_sweep_c14] = r2[i_cheb_sweep_c14] / (dg2[i_cheb_sweep_c14] * theta_cheb_sweep_c14)
                    u2[i_cheb_sweep_c14] = u2[i_cheb_sweep_c14] + e2[i_cheb_sweep_c14]
                end
                for j_cheb_sweep_c14 = 2:cdeg
                    rho1_cheb_sweep_c14 = 1.0 / (2.0sig_cheb_sweep_c14 - rho_cheb_sweep_c14)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c14 = 1:__inl_cheb_sweep_14_19
                        r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14] = a * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c14 = 1:__inl_cheb_sweep_14_18
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c14 = b * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14]
                        r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14] = r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c14 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14)
                        r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14] = r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c14 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14)
                        r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14] = r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c14 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14)
                    end
                    for i_residual_set_c2_cheb_sweep_c14 = 1:__inl_cheb_sweep_14_19
                        r2[i_residual_set_c2_cheb_sweep_c14] = f2[i_residual_set_c2_cheb_sweep_c14] - r2[i_residual_set_c2_cheb_sweep_c14]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c14 = 1:nb2
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c14 = lst2[k_zero_at_c2_residual_set_c2_cheb_sweep_c14]
                        r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c14] = 0.0
                    end
                    for i2_cheb_sweep_c14 = 1:__inl_cheb_sweep_14_19
                        e2[i2_cheb_sweep_c14] = rho1_cheb_sweep_c14 * rho_cheb_sweep_c14 * e2[i2_cheb_sweep_c14] + (((2.0rho1_cheb_sweep_c14) / delta_cheb_sweep_c14) * r2[i2_cheb_sweep_c14]) / dg2[i2_cheb_sweep_c14]
                        u2[i2_cheb_sweep_c14] = u2[i2_cheb_sweep_c14] + e2[i2_cheb_sweep_c14]
                    end
                    rho_cheb_sweep_c14 = rho1_cheb_sweep_c14
                end
            end
            __inl_residual_set_15_12 = 7264
            __inl_residual_set_15_13 = 3820
            for i_helm_apply_c1_residual_set_c15 = 1:__inl_residual_set_15_13
                r2[i_helm_apply_c1_residual_set_c15] = a * m2[i_helm_apply_c1_residual_set_c15] * u2[i_helm_apply_c1_residual_set_c15]
            end
            for c_helm_apply_c1_residual_set_c15 = 1:__inl_residual_set_15_12
                n1_helm_apply_c1_residual_set_c15 = c2v2[c_helm_apply_c1_residual_set_c15, 1]
                n2_helm_apply_c1_residual_set_c15 = c2v2[c_helm_apply_c1_residual_set_c15, 2]
                n3_helm_apply_c1_residual_set_c15 = c2v2[c_helm_apply_c1_residual_set_c15, 3]
                ux_helm_apply_c1_residual_set_c15 = gx2[c_helm_apply_c1_residual_set_c15, 1] * u2[n1_helm_apply_c1_residual_set_c15] + gx2[c_helm_apply_c1_residual_set_c15, 2] * u2[n2_helm_apply_c1_residual_set_c15] + gx2[c_helm_apply_c1_residual_set_c15, 3] * u2[n3_helm_apply_c1_residual_set_c15]
                uy_helm_apply_c1_residual_set_c15 = gy2[c_helm_apply_c1_residual_set_c15, 1] * u2[n1_helm_apply_c1_residual_set_c15] + gy2[c_helm_apply_c1_residual_set_c15, 2] * u2[n2_helm_apply_c1_residual_set_c15] + gy2[c_helm_apply_c1_residual_set_c15, 3] * u2[n3_helm_apply_c1_residual_set_c15]
                w_helm_apply_c1_residual_set_c15 = b * area2[c_helm_apply_c1_residual_set_c15]
                r2[n1_helm_apply_c1_residual_set_c15] = r2[n1_helm_apply_c1_residual_set_c15] + w_helm_apply_c1_residual_set_c15 * (gx2[c_helm_apply_c1_residual_set_c15, 1] * ux_helm_apply_c1_residual_set_c15 + gy2[c_helm_apply_c1_residual_set_c15, 1] * uy_helm_apply_c1_residual_set_c15)
                r2[n2_helm_apply_c1_residual_set_c15] = r2[n2_helm_apply_c1_residual_set_c15] + w_helm_apply_c1_residual_set_c15 * (gx2[c_helm_apply_c1_residual_set_c15, 2] * ux_helm_apply_c1_residual_set_c15 + gy2[c_helm_apply_c1_residual_set_c15, 2] * uy_helm_apply_c1_residual_set_c15)
                r2[n3_helm_apply_c1_residual_set_c15] = r2[n3_helm_apply_c1_residual_set_c15] + w_helm_apply_c1_residual_set_c15 * (gx2[c_helm_apply_c1_residual_set_c15, 3] * ux_helm_apply_c1_residual_set_c15 + gy2[c_helm_apply_c1_residual_set_c15, 3] * uy_helm_apply_c1_residual_set_c15)
            end
            for i_residual_set_c15 = 1:__inl_residual_set_15_13
                r2[i_residual_set_c15] = f2[i_residual_set_c15] - r2[i_residual_set_c15]
            end
            for k_zero_at_c2_residual_set_c15 = 1:nb2
                v_zero_at_c2_residual_set_c15 = lst2[k_zero_at_c2_residual_set_c15]
                r2[v_zero_at_c2_residual_set_c15] = 0.0
            end
            __inl_restrict_to_16_3 = 3820
            __inl_restrict_to_16_4 = 1002
            for j_restrict_to_c16 = 1:__inl_restrict_to_16_4
                f1[j_restrict_to_c16] = 0.0
            end
            for i_restrict_to_c16 = 1:__inl_restrict_to_16_3
                p1_restrict_to_c16 = par2[i_restrict_to_c16, 1]
                p2_restrict_to_c16 = par2[i_restrict_to_c16, 2]
                h_restrict_to_c16 = 0.5 * r2[i_restrict_to_c16]
                f1[p1_restrict_to_c16] = f1[p1_restrict_to_c16] + h_restrict_to_c16
                f1[p2_restrict_to_c16] = f1[p2_restrict_to_c16] + h_restrict_to_c16
            end
            for k_zero_at_c17 = 1:nb1
                v_zero_at_c17 = lst1[k_zero_at_c17]
                f1[v_zero_at_c17] = 0.0
            end
            __inl_fill_zero_18_2 = 1002
            for i_fill_zero_c18 = 1:__inl_fill_zero_18_2
                u1[i_fill_zero_c18] = 0.0
            end
            for sa3 = 1:nu1
                __inl_cheb_sweep_19_3 = lmax[2]
                __inl_cheb_sweep_19_18 = 1816
                __inl_cheb_sweep_19_19 = 1002
                lmin_cheb_sweep_c19 = __inl_cheb_sweep_19_3 / cratio
                theta_cheb_sweep_c19 = 0.5 * (__inl_cheb_sweep_19_3 + lmin_cheb_sweep_c19)
                delta_cheb_sweep_c19 = 0.5 * (__inl_cheb_sweep_19_3 - lmin_cheb_sweep_c19)
                sig_cheb_sweep_c19 = theta_cheb_sweep_c19 / delta_cheb_sweep_c19
                rho_cheb_sweep_c19 = 1.0 / sig_cheb_sweep_c19
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c19 = 1:__inl_cheb_sweep_19_19
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19] = a * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c19 = 1:__inl_cheb_sweep_19_18
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c19 = b * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19]
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c19 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19)
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c19 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19)
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c19 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19)
                end
                for i_residual_set_c1_cheb_sweep_c19 = 1:__inl_cheb_sweep_19_19
                    r1[i_residual_set_c1_cheb_sweep_c19] = f1[i_residual_set_c1_cheb_sweep_c19] - r1[i_residual_set_c1_cheb_sweep_c19]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c19 = 1:nb1
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c19 = lst1[k_zero_at_c2_residual_set_c1_cheb_sweep_c19]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c19] = 0.0
                end
                for i_cheb_sweep_c19 = 1:__inl_cheb_sweep_19_19
                    e1[i_cheb_sweep_c19] = r1[i_cheb_sweep_c19] / (dg1[i_cheb_sweep_c19] * theta_cheb_sweep_c19)
                    u1[i_cheb_sweep_c19] = u1[i_cheb_sweep_c19] + e1[i_cheb_sweep_c19]
                end
                for j_cheb_sweep_c19 = 2:cdeg
                    rho1_cheb_sweep_c19 = 1.0 / (2.0sig_cheb_sweep_c19 - rho_cheb_sweep_c19)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c19 = 1:__inl_cheb_sweep_19_19
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19] = a * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c19 = 1:__inl_cheb_sweep_19_18
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c19 = b * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19]
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c19 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19)
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c19 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19)
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c19 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19)
                    end
                    for i_residual_set_c2_cheb_sweep_c19 = 1:__inl_cheb_sweep_19_19
                        r1[i_residual_set_c2_cheb_sweep_c19] = f1[i_residual_set_c2_cheb_sweep_c19] - r1[i_residual_set_c2_cheb_sweep_c19]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c19 = 1:nb1
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c19 = lst1[k_zero_at_c2_residual_set_c2_cheb_sweep_c19]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c19] = 0.0
                    end
                    for i2_cheb_sweep_c19 = 1:__inl_cheb_sweep_19_19
                        e1[i2_cheb_sweep_c19] = rho1_cheb_sweep_c19 * rho_cheb_sweep_c19 * e1[i2_cheb_sweep_c19] + (((2.0rho1_cheb_sweep_c19) / delta_cheb_sweep_c19) * r1[i2_cheb_sweep_c19]) / dg1[i2_cheb_sweep_c19]
                        u1[i2_cheb_sweep_c19] = u1[i2_cheb_sweep_c19] + e1[i2_cheb_sweep_c19]
                    end
                    rho_cheb_sweep_c19 = rho1_cheb_sweep_c19
                end
            end
            __inl_residual_set_20_12 = 1816
            __inl_residual_set_20_13 = 1002
            for i_helm_apply_c1_residual_set_c20 = 1:__inl_residual_set_20_13
                r1[i_helm_apply_c1_residual_set_c20] = a * m1[i_helm_apply_c1_residual_set_c20] * u1[i_helm_apply_c1_residual_set_c20]
            end
            for c_helm_apply_c1_residual_set_c20 = 1:__inl_residual_set_20_12
                n1_helm_apply_c1_residual_set_c20 = c2v1[c_helm_apply_c1_residual_set_c20, 1]
                n2_helm_apply_c1_residual_set_c20 = c2v1[c_helm_apply_c1_residual_set_c20, 2]
                n3_helm_apply_c1_residual_set_c20 = c2v1[c_helm_apply_c1_residual_set_c20, 3]
                ux_helm_apply_c1_residual_set_c20 = gx1[c_helm_apply_c1_residual_set_c20, 1] * u1[n1_helm_apply_c1_residual_set_c20] + gx1[c_helm_apply_c1_residual_set_c20, 2] * u1[n2_helm_apply_c1_residual_set_c20] + gx1[c_helm_apply_c1_residual_set_c20, 3] * u1[n3_helm_apply_c1_residual_set_c20]
                uy_helm_apply_c1_residual_set_c20 = gy1[c_helm_apply_c1_residual_set_c20, 1] * u1[n1_helm_apply_c1_residual_set_c20] + gy1[c_helm_apply_c1_residual_set_c20, 2] * u1[n2_helm_apply_c1_residual_set_c20] + gy1[c_helm_apply_c1_residual_set_c20, 3] * u1[n3_helm_apply_c1_residual_set_c20]
                w_helm_apply_c1_residual_set_c20 = b * area1[c_helm_apply_c1_residual_set_c20]
                r1[n1_helm_apply_c1_residual_set_c20] = r1[n1_helm_apply_c1_residual_set_c20] + w_helm_apply_c1_residual_set_c20 * (gx1[c_helm_apply_c1_residual_set_c20, 1] * ux_helm_apply_c1_residual_set_c20 + gy1[c_helm_apply_c1_residual_set_c20, 1] * uy_helm_apply_c1_residual_set_c20)
                r1[n2_helm_apply_c1_residual_set_c20] = r1[n2_helm_apply_c1_residual_set_c20] + w_helm_apply_c1_residual_set_c20 * (gx1[c_helm_apply_c1_residual_set_c20, 2] * ux_helm_apply_c1_residual_set_c20 + gy1[c_helm_apply_c1_residual_set_c20, 2] * uy_helm_apply_c1_residual_set_c20)
                r1[n3_helm_apply_c1_residual_set_c20] = r1[n3_helm_apply_c1_residual_set_c20] + w_helm_apply_c1_residual_set_c20 * (gx1[c_helm_apply_c1_residual_set_c20, 3] * ux_helm_apply_c1_residual_set_c20 + gy1[c_helm_apply_c1_residual_set_c20, 3] * uy_helm_apply_c1_residual_set_c20)
            end
            for i_residual_set_c20 = 1:__inl_residual_set_20_13
                r1[i_residual_set_c20] = f1[i_residual_set_c20] - r1[i_residual_set_c20]
            end
            for k_zero_at_c2_residual_set_c20 = 1:nb1
                v_zero_at_c2_residual_set_c20 = lst1[k_zero_at_c2_residual_set_c20]
                r1[v_zero_at_c2_residual_set_c20] = 0.0
            end
            __inl_restrict_to_21_3 = 1002
            __inl_restrict_to_21_4 = 274
            for j_restrict_to_c21 = 1:__inl_restrict_to_21_4
                f0[j_restrict_to_c21] = 0.0
            end
            for i_restrict_to_c21 = 1:__inl_restrict_to_21_3
                p1_restrict_to_c21 = par1[i_restrict_to_c21, 1]
                p2_restrict_to_c21 = par1[i_restrict_to_c21, 2]
                h_restrict_to_c21 = 0.5 * r1[i_restrict_to_c21]
                f0[p1_restrict_to_c21] = f0[p1_restrict_to_c21] + h_restrict_to_c21
                f0[p2_restrict_to_c21] = f0[p2_restrict_to_c21] + h_restrict_to_c21
            end
            for k_zero_at_c22 = 1:nb0
                v_zero_at_c22 = lst0[k_zero_at_c22]
                f0[v_zero_at_c22] = 0.0
            end
            __inl_fill_zero_23_2 = 274
            for i_fill_zero_c23 = 1:__inl_fill_zero_23_2
                u0[i_fill_zero_c23] = 0.0
            end
            __inl_dense_solve_24_4 = 274
            for i_dense_solve_c24 = 1:__inl_dense_solve_24_4
                s_dense_solve_c24 = 0.0
                for j_dense_solve_c24 = 1:__inl_dense_solve_24_4
                    s_dense_solve_c24 = s_dense_solve_c24 + ainv0[i_dense_solve_c24, j_dense_solve_c24] * f0[j_dense_solve_c24]
                end
                u0[i_dense_solve_c24] = s_dense_solve_c24
            end
            __inl_prolong_set_25_3 = 1002
            for i_prolong_set_c25 = 1:__inl_prolong_set_25_3
                p1_prolong_set_c25 = par1[i_prolong_set_c25, 1]
                p2_prolong_set_c25 = par1[i_prolong_set_c25, 2]
                e1[i_prolong_set_c25] = 0.5 * (u0[p1_prolong_set_c25] + u0[p2_prolong_set_c25])
            end
            for k_zero_at_c26 = 1:nb1
                v_zero_at_c26 = lst1[k_zero_at_c26]
                e1[v_zero_at_c26] = 0.0
            end
            __inl_add_to_27_3 = 1002
            for i_add_to_c27 = 1:__inl_add_to_27_3
                u1[i_add_to_c27] = u1[i_add_to_c27] + e1[i_add_to_c27]
            end
            for sc4 = 1:nu2
                __inl_cheb_sweep_28_3 = lmax[2]
                __inl_cheb_sweep_28_18 = 1816
                __inl_cheb_sweep_28_19 = 1002
                lmin_cheb_sweep_c28 = __inl_cheb_sweep_28_3 / cratio
                theta_cheb_sweep_c28 = 0.5 * (__inl_cheb_sweep_28_3 + lmin_cheb_sweep_c28)
                delta_cheb_sweep_c28 = 0.5 * (__inl_cheb_sweep_28_3 - lmin_cheb_sweep_c28)
                sig_cheb_sweep_c28 = theta_cheb_sweep_c28 / delta_cheb_sweep_c28
                rho_cheb_sweep_c28 = 1.0 / sig_cheb_sweep_c28
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c28 = 1:__inl_cheb_sweep_28_19
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28] = a * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c28 = 1:__inl_cheb_sweep_28_18
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c28 = b * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28]
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c28 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28)
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c28 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28)
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c28 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28)
                end
                for i_residual_set_c1_cheb_sweep_c28 = 1:__inl_cheb_sweep_28_19
                    r1[i_residual_set_c1_cheb_sweep_c28] = f1[i_residual_set_c1_cheb_sweep_c28] - r1[i_residual_set_c1_cheb_sweep_c28]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c28 = 1:nb1
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c28 = lst1[k_zero_at_c2_residual_set_c1_cheb_sweep_c28]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c28] = 0.0
                end
                for i_cheb_sweep_c28 = 1:__inl_cheb_sweep_28_19
                    e1[i_cheb_sweep_c28] = r1[i_cheb_sweep_c28] / (dg1[i_cheb_sweep_c28] * theta_cheb_sweep_c28)
                    u1[i_cheb_sweep_c28] = u1[i_cheb_sweep_c28] + e1[i_cheb_sweep_c28]
                end
                for j_cheb_sweep_c28 = 2:cdeg
                    rho1_cheb_sweep_c28 = 1.0 / (2.0sig_cheb_sweep_c28 - rho_cheb_sweep_c28)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c28 = 1:__inl_cheb_sweep_28_19
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28] = a * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c28 = 1:__inl_cheb_sweep_28_18
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c28 = b * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28]
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c28 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28)
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c28 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28)
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c28 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28)
                    end
                    for i_residual_set_c2_cheb_sweep_c28 = 1:__inl_cheb_sweep_28_19
                        r1[i_residual_set_c2_cheb_sweep_c28] = f1[i_residual_set_c2_cheb_sweep_c28] - r1[i_residual_set_c2_cheb_sweep_c28]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c28 = 1:nb1
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c28 = lst1[k_zero_at_c2_residual_set_c2_cheb_sweep_c28]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c28] = 0.0
                    end
                    for i2_cheb_sweep_c28 = 1:__inl_cheb_sweep_28_19
                        e1[i2_cheb_sweep_c28] = rho1_cheb_sweep_c28 * rho_cheb_sweep_c28 * e1[i2_cheb_sweep_c28] + (((2.0rho1_cheb_sweep_c28) / delta_cheb_sweep_c28) * r1[i2_cheb_sweep_c28]) / dg1[i2_cheb_sweep_c28]
                        u1[i2_cheb_sweep_c28] = u1[i2_cheb_sweep_c28] + e1[i2_cheb_sweep_c28]
                    end
                    rho_cheb_sweep_c28 = rho1_cheb_sweep_c28
                end
            end
            __inl_prolong_set_29_3 = 3820
            for i_prolong_set_c29 = 1:__inl_prolong_set_29_3
                p1_prolong_set_c29 = par2[i_prolong_set_c29, 1]
                p2_prolong_set_c29 = par2[i_prolong_set_c29, 2]
                e2[i_prolong_set_c29] = 0.5 * (u1[p1_prolong_set_c29] + u1[p2_prolong_set_c29])
            end
            for k_zero_at_c30 = 1:nb2
                v_zero_at_c30 = lst2[k_zero_at_c30]
                e2[v_zero_at_c30] = 0.0
            end
            __inl_add_to_31_3 = 3820
            for i_add_to_c31 = 1:__inl_add_to_31_3
                u2[i_add_to_c31] = u2[i_add_to_c31] + e2[i_add_to_c31]
            end
            for sc5 = 1:nu2
                __inl_cheb_sweep_32_3 = lmax[3]
                __inl_cheb_sweep_32_18 = 7264
                __inl_cheb_sweep_32_19 = 3820
                lmin_cheb_sweep_c32 = __inl_cheb_sweep_32_3 / cratio
                theta_cheb_sweep_c32 = 0.5 * (__inl_cheb_sweep_32_3 + lmin_cheb_sweep_c32)
                delta_cheb_sweep_c32 = 0.5 * (__inl_cheb_sweep_32_3 - lmin_cheb_sweep_c32)
                sig_cheb_sweep_c32 = theta_cheb_sweep_c32 / delta_cheb_sweep_c32
                rho_cheb_sweep_c32 = 1.0 / sig_cheb_sweep_c32
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c32 = 1:__inl_cheb_sweep_32_19
                    r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32] = a * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c32 = 1:__inl_cheb_sweep_32_18
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c32 = b * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32]
                    r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32] = r2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c32 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32)
                    r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32] = r2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c32 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32)
                    r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32] = r2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c32 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32)
                end
                for i_residual_set_c1_cheb_sweep_c32 = 1:__inl_cheb_sweep_32_19
                    r2[i_residual_set_c1_cheb_sweep_c32] = f2[i_residual_set_c1_cheb_sweep_c32] - r2[i_residual_set_c1_cheb_sweep_c32]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c32 = 1:nb2
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c32 = lst2[k_zero_at_c2_residual_set_c1_cheb_sweep_c32]
                    r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c32] = 0.0
                end
                for i_cheb_sweep_c32 = 1:__inl_cheb_sweep_32_19
                    e2[i_cheb_sweep_c32] = r2[i_cheb_sweep_c32] / (dg2[i_cheb_sweep_c32] * theta_cheb_sweep_c32)
                    u2[i_cheb_sweep_c32] = u2[i_cheb_sweep_c32] + e2[i_cheb_sweep_c32]
                end
                for j_cheb_sweep_c32 = 2:cdeg
                    rho1_cheb_sweep_c32 = 1.0 / (2.0sig_cheb_sweep_c32 - rho_cheb_sweep_c32)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c32 = 1:__inl_cheb_sweep_32_19
                        r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32] = a * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c32 = 1:__inl_cheb_sweep_32_18
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c32 = b * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32]
                        r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32] = r2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c32 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32)
                        r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32] = r2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c32 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32)
                        r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32] = r2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c32 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32)
                    end
                    for i_residual_set_c2_cheb_sweep_c32 = 1:__inl_cheb_sweep_32_19
                        r2[i_residual_set_c2_cheb_sweep_c32] = f2[i_residual_set_c2_cheb_sweep_c32] - r2[i_residual_set_c2_cheb_sweep_c32]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c32 = 1:nb2
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c32 = lst2[k_zero_at_c2_residual_set_c2_cheb_sweep_c32]
                        r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c32] = 0.0
                    end
                    for i2_cheb_sweep_c32 = 1:__inl_cheb_sweep_32_19
                        e2[i2_cheb_sweep_c32] = rho1_cheb_sweep_c32 * rho_cheb_sweep_c32 * e2[i2_cheb_sweep_c32] + (((2.0rho1_cheb_sweep_c32) / delta_cheb_sweep_c32) * r2[i2_cheb_sweep_c32]) / dg2[i2_cheb_sweep_c32]
                        u2[i2_cheb_sweep_c32] = u2[i2_cheb_sweep_c32] + e2[i2_cheb_sweep_c32]
                    end
                    rho_cheb_sweep_c32 = rho1_cheb_sweep_c32
                end
            end
            __inl_prolong_set_33_3 = 14904
            for i_prolong_set_c33 = 1:__inl_prolong_set_33_3
                p1_prolong_set_c33 = par3[i_prolong_set_c33, 1]
                p2_prolong_set_c33 = par3[i_prolong_set_c33, 2]
                e3[i_prolong_set_c33] = 0.5 * (u2[p1_prolong_set_c33] + u2[p2_prolong_set_c33])
            end
            for k_zero_at_c34 = 1:nb3
                v_zero_at_c34 = lst3[k_zero_at_c34]
                e3[v_zero_at_c34] = 0.0
            end
            __inl_add_to_35_3 = 14904
            for i_add_to_c35 = 1:__inl_add_to_35_3
                u3[i_add_to_c35] = u3[i_add_to_c35] + e3[i_add_to_c35]
            end
            for sc6 = 1:nu2
                __inl_cheb_sweep_36_3 = lmax[4]
                __inl_cheb_sweep_36_18 = 29056
                __inl_cheb_sweep_36_19 = 14904
                lmin_cheb_sweep_c36 = __inl_cheb_sweep_36_3 / cratio
                theta_cheb_sweep_c36 = 0.5 * (__inl_cheb_sweep_36_3 + lmin_cheb_sweep_c36)
                delta_cheb_sweep_c36 = 0.5 * (__inl_cheb_sweep_36_3 - lmin_cheb_sweep_c36)
                sig_cheb_sweep_c36 = theta_cheb_sweep_c36 / delta_cheb_sweep_c36
                rho_cheb_sweep_c36 = 1.0 / sig_cheb_sweep_c36
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c36 = 1:__inl_cheb_sweep_36_19
                    r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36] = a * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36] * u3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c36 = 1:__inl_cheb_sweep_36_18
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 1] * u3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 2] * u3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 3] * u3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 1] * u3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 2] * u3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 3] * u3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c36 = b * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36]
                    r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36] = r3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c36 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36)
                    r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36] = r3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c36 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36)
                    r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36] = r3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c36 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36)
                end
                for i_residual_set_c1_cheb_sweep_c36 = 1:__inl_cheb_sweep_36_19
                    r3[i_residual_set_c1_cheb_sweep_c36] = f3[i_residual_set_c1_cheb_sweep_c36] - r3[i_residual_set_c1_cheb_sweep_c36]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c36 = 1:nb3
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c36 = lst3[k_zero_at_c2_residual_set_c1_cheb_sweep_c36]
                    r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c36] = 0.0
                end
                for i_cheb_sweep_c36 = 1:__inl_cheb_sweep_36_19
                    e3[i_cheb_sweep_c36] = r3[i_cheb_sweep_c36] / (dg3[i_cheb_sweep_c36] * theta_cheb_sweep_c36)
                    u3[i_cheb_sweep_c36] = u3[i_cheb_sweep_c36] + e3[i_cheb_sweep_c36]
                end
                for j_cheb_sweep_c36 = 2:cdeg
                    rho1_cheb_sweep_c36 = 1.0 / (2.0sig_cheb_sweep_c36 - rho_cheb_sweep_c36)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c36 = 1:__inl_cheb_sweep_36_19
                        r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36] = a * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36] * u3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c36 = 1:__inl_cheb_sweep_36_18
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 1] * u3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 2] * u3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 3] * u3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 1] * u3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 2] * u3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 3] * u3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c36 = b * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36]
                        r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36] = r3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c36 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36)
                        r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36] = r3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c36 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36)
                        r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36] = r3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c36 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36)
                    end
                    for i_residual_set_c2_cheb_sweep_c36 = 1:__inl_cheb_sweep_36_19
                        r3[i_residual_set_c2_cheb_sweep_c36] = f3[i_residual_set_c2_cheb_sweep_c36] - r3[i_residual_set_c2_cheb_sweep_c36]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c36 = 1:nb3
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c36 = lst3[k_zero_at_c2_residual_set_c2_cheb_sweep_c36]
                        r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c36] = 0.0
                    end
                    for i2_cheb_sweep_c36 = 1:__inl_cheb_sweep_36_19
                        e3[i2_cheb_sweep_c36] = rho1_cheb_sweep_c36 * rho_cheb_sweep_c36 * e3[i2_cheb_sweep_c36] + (((2.0rho1_cheb_sweep_c36) / delta_cheb_sweep_c36) * r3[i2_cheb_sweep_c36]) / dg3[i2_cheb_sweep_c36]
                        u3[i2_cheb_sweep_c36] = u3[i2_cheb_sweep_c36] + e3[i2_cheb_sweep_c36]
                    end
                    rho_cheb_sweep_c36 = rho1_cheb_sweep_c36
                end
            end
            __inl_residual_set_37_12 = 29056
            __inl_residual_set_37_13 = 14904
            for i_helm_apply_c1_residual_set_c37 = 1:__inl_residual_set_37_13
                r3[i_helm_apply_c1_residual_set_c37] = a * m3[i_helm_apply_c1_residual_set_c37] * u3[i_helm_apply_c1_residual_set_c37]
            end
            for c_helm_apply_c1_residual_set_c37 = 1:__inl_residual_set_37_12
                n1_helm_apply_c1_residual_set_c37 = c2v3[c_helm_apply_c1_residual_set_c37, 1]
                n2_helm_apply_c1_residual_set_c37 = c2v3[c_helm_apply_c1_residual_set_c37, 2]
                n3_helm_apply_c1_residual_set_c37 = c2v3[c_helm_apply_c1_residual_set_c37, 3]
                ux_helm_apply_c1_residual_set_c37 = gx3[c_helm_apply_c1_residual_set_c37, 1] * u3[n1_helm_apply_c1_residual_set_c37] + gx3[c_helm_apply_c1_residual_set_c37, 2] * u3[n2_helm_apply_c1_residual_set_c37] + gx3[c_helm_apply_c1_residual_set_c37, 3] * u3[n3_helm_apply_c1_residual_set_c37]
                uy_helm_apply_c1_residual_set_c37 = gy3[c_helm_apply_c1_residual_set_c37, 1] * u3[n1_helm_apply_c1_residual_set_c37] + gy3[c_helm_apply_c1_residual_set_c37, 2] * u3[n2_helm_apply_c1_residual_set_c37] + gy3[c_helm_apply_c1_residual_set_c37, 3] * u3[n3_helm_apply_c1_residual_set_c37]
                w_helm_apply_c1_residual_set_c37 = b * area3[c_helm_apply_c1_residual_set_c37]
                r3[n1_helm_apply_c1_residual_set_c37] = r3[n1_helm_apply_c1_residual_set_c37] + w_helm_apply_c1_residual_set_c37 * (gx3[c_helm_apply_c1_residual_set_c37, 1] * ux_helm_apply_c1_residual_set_c37 + gy3[c_helm_apply_c1_residual_set_c37, 1] * uy_helm_apply_c1_residual_set_c37)
                r3[n2_helm_apply_c1_residual_set_c37] = r3[n2_helm_apply_c1_residual_set_c37] + w_helm_apply_c1_residual_set_c37 * (gx3[c_helm_apply_c1_residual_set_c37, 2] * ux_helm_apply_c1_residual_set_c37 + gy3[c_helm_apply_c1_residual_set_c37, 2] * uy_helm_apply_c1_residual_set_c37)
                r3[n3_helm_apply_c1_residual_set_c37] = r3[n3_helm_apply_c1_residual_set_c37] + w_helm_apply_c1_residual_set_c37 * (gx3[c_helm_apply_c1_residual_set_c37, 3] * ux_helm_apply_c1_residual_set_c37 + gy3[c_helm_apply_c1_residual_set_c37, 3] * uy_helm_apply_c1_residual_set_c37)
            end
            for i_residual_set_c37 = 1:__inl_residual_set_37_13
                r3[i_residual_set_c37] = f3[i_residual_set_c37] - r3[i_residual_set_c37]
            end
            for k_zero_at_c2_residual_set_c37 = 1:nb3
                v_zero_at_c2_residual_set_c37 = lst3[k_zero_at_c2_residual_set_c37]
                r3[v_zero_at_c2_residual_set_c37] = 0.0
            end
            __inl_sqnorm_set_38_2 = 14904
            rnv[1] = 0.0
            for i_sqnorm_set_c38 = 1:__inl_sqnorm_set_38_2
                rnv[1] = rnv[1] + r3[i_sqnorm_set_c38] * r3[i_sqnorm_set_c38]
            end
            rn = rnv[1]
            niter[1] = niter[1] + 1.0
        end
    end
end
