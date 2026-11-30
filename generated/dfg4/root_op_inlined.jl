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
