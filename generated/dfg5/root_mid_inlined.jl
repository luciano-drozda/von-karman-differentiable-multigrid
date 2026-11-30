function root_mid(prm, c2v4, area4, gx4, gy4, sx, sy, dv, fp, phi)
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
    __inl_div_apply_1_7 = 116224
    __inl_div_apply_1_8 = 58864
    for i_div_apply_c1 = 1:__inl_div_apply_1_8
        dv[i_div_apply_c1] = 0.0
    end
    for c_div_apply_c1 = 1:__inl_div_apply_1_7
        n1_div_apply_c1 = c2v4[c_div_apply_c1, 1]
        n2_div_apply_c1 = c2v4[c_div_apply_c1, 2]
        n3_div_apply_c1 = c2v4[c_div_apply_c1, 3]
        w_div_apply_c1 = area4[c_div_apply_c1] / 3.0
        d_div_apply_c1 = gx4[c_div_apply_c1, 1] * sx[n1_div_apply_c1] + gx4[c_div_apply_c1, 2] * sx[n2_div_apply_c1] + gx4[c_div_apply_c1, 3] * sx[n3_div_apply_c1] + gy4[c_div_apply_c1, 1] * sy[n1_div_apply_c1] + gy4[c_div_apply_c1, 2] * sy[n2_div_apply_c1] + gy4[c_div_apply_c1, 3] * sy[n3_div_apply_c1]
        dv[n1_div_apply_c1] = dv[n1_div_apply_c1] + w_div_apply_c1 * d_div_apply_c1
        dv[n2_div_apply_c1] = dv[n2_div_apply_c1] + w_div_apply_c1 * d_div_apply_c1
        dv[n3_div_apply_c1] = dv[n3_div_apply_c1] + w_div_apply_c1 * d_div_apply_c1
    end
    for i3 = 1:58864
        fp[i3] = (-bd0 / dt) * dv[i3]
        phi[i3] = 0.0
    end
end
