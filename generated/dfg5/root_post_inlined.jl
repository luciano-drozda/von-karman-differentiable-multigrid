function root_post(prm, c2v4, area4, gx4, gy4, m4, lv4, vbx, vby, sx, sy, phi, dv, p, unx, uny, pn, qx, qy)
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
    __inl_grad_apply_1_6 = 116224
    __inl_grad_apply_1_7 = 58864
    for i_grad_apply_c1 = 1:__inl_grad_apply_1_7
        qx[i_grad_apply_c1] = 0.0
        qy[i_grad_apply_c1] = 0.0
    end
    for c_grad_apply_c1 = 1:__inl_grad_apply_1_6
        n1_grad_apply_c1 = c2v4[c_grad_apply_c1, 1]
        n2_grad_apply_c1 = c2v4[c_grad_apply_c1, 2]
        n3_grad_apply_c1 = c2v4[c_grad_apply_c1, 3]
        w_grad_apply_c1 = area4[c_grad_apply_c1] / 3.0
        px_grad_apply_c1 = gx4[c_grad_apply_c1, 1] * phi[n1_grad_apply_c1] + gx4[c_grad_apply_c1, 2] * phi[n2_grad_apply_c1] + gx4[c_grad_apply_c1, 3] * phi[n3_grad_apply_c1]
        py_grad_apply_c1 = gy4[c_grad_apply_c1, 1] * phi[n1_grad_apply_c1] + gy4[c_grad_apply_c1, 2] * phi[n2_grad_apply_c1] + gy4[c_grad_apply_c1, 3] * phi[n3_grad_apply_c1]
        qx[n1_grad_apply_c1] = qx[n1_grad_apply_c1] + w_grad_apply_c1 * px_grad_apply_c1
        qx[n2_grad_apply_c1] = qx[n2_grad_apply_c1] + w_grad_apply_c1 * px_grad_apply_c1
        qx[n3_grad_apply_c1] = qx[n3_grad_apply_c1] + w_grad_apply_c1 * px_grad_apply_c1
        qy[n1_grad_apply_c1] = qy[n1_grad_apply_c1] + w_grad_apply_c1 * py_grad_apply_c1
        qy[n2_grad_apply_c1] = qy[n2_grad_apply_c1] + w_grad_apply_c1 * py_grad_apply_c1
        qy[n3_grad_apply_c1] = qy[n3_grad_apply_c1] + w_grad_apply_c1 * py_grad_apply_c1
    end
    for i4 = 1:58864
        unx[i4] = sx[i4] - ((dt / bd0) * qx[i4]) / m4[i4]
        uny[i4] = sy[i4] - ((dt / bd0) * qy[i4]) / m4[i4]
        pn[i4] = (p[i4] + phi[i4]) - (chi * nu * dv[i4]) / m4[i4]
    end
    __inl_set_at_2_5 = 1456
    for k_set_at_c2 = 1:__inl_set_at_2_5
        v_set_at_c2 = lv4[k_set_at_c2]
        unx[v_set_at_c2] = amp * vbx[k_set_at_c2]
    end
    __inl_set_at_3_5 = 1456
    for k_set_at_c3 = 1:__inl_set_at_3_5
        v_set_at_c3 = lv4[k_set_at_c3]
        uny[v_set_at_c3] = amp * vby[k_set_at_c3]
    end
end
