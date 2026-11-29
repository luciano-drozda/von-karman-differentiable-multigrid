function initstacks_root_step_b()
    a_conv_apply_c1_stack = Vector{Float64}()
    wcx_conv_apply_c1_stack = Vector{Float64}()
    wcy_conv_apply_c1_stack = Vector{Float64}()
    divw_conv_apply_c1_stack = Vector{Float64}()
    uxx_conv_apply_c1_stack = Vector{Float64}()
    uxy_conv_apply_c1_stack = Vector{Float64}()
    uyx_conv_apply_c1_stack = Vector{Float64}()
    uyy_conv_apply_c1_stack = Vector{Float64}()
    ucx_conv_apply_c1_stack = Vector{Float64}()
    ucy_conv_apply_c1_stack = Vector{Float64}()
    adx_conv_apply_c1_stack = Vector{Float64}()
    ady_conv_apply_c1_stack = Vector{Float64}()
    tau_conv_apply_c1_stack = Vector{Float64}()
    sx_conv_apply_c1_stack = Vector{Float64}()
    sy_conv_apply_c1_stack = Vector{Float64}()
    w_grad_apply_c2_stack = Vector{Float64}()
    px_grad_apply_c2_stack = Vector{Float64}()
    py_grad_apply_c2_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c5_mg_vel_c5_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c5_mg_vel_c5_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c5_mg_vel_c5_stack = Vector{Float64}()
    branch_stack = Vector{Int64}()
    __inl_cheb_sweep_7_3_mg_vel_c5_stack = Vector{Float64}()
    theta_cheb_sweep_c7_mg_vel_c5_stack = Vector{Float64}()
    delta_cheb_sweep_c7_mg_vel_c5_stack = Vector{Float64}()
    sig_cheb_sweep_c7_mg_vel_c5_stack = Vector{Float64}()
    tripcount_stack = Vector{Int64}()
    r1_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack = Vector{Float64}()
    e1_stack = Vector{Float64}()
    sx_stack = Vector{Float64}()
    rho1_cheb_sweep_c7_mg_vel_c5_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack = Vector{Float64}()
    rho_cheb_sweep_c7_mg_vel_c5_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c8_mg_vel_c5_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c8_mg_vel_c5_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c8_mg_vel_c5_stack = Vector{Float64}()
    u0_stack = Vector{Float64}()
    __inl_cheb_sweep_12_3_mg_vel_c5_stack = Vector{Float64}()
    theta_cheb_sweep_c12_mg_vel_c5_stack = Vector{Float64}()
    delta_cheb_sweep_c12_mg_vel_c5_stack = Vector{Float64}()
    sig_cheb_sweep_c12_mg_vel_c5_stack = Vector{Float64}()
    r0_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack = Vector{Float64}()
    e0_stack = Vector{Float64}()
    rho1_cheb_sweep_c12_mg_vel_c5_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack = Vector{Float64}()
    rho_cheb_sweep_c12_mg_vel_c5_stack = Vector{Float64}()
    __inl_cheb_sweep_16_3_mg_vel_c5_stack = Vector{Float64}()
    theta_cheb_sweep_c16_mg_vel_c5_stack = Vector{Float64}()
    delta_cheb_sweep_c16_mg_vel_c5_stack = Vector{Float64}()
    sig_cheb_sweep_c16_mg_vel_c5_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack = Vector{Float64}()
    rho1_cheb_sweep_c16_mg_vel_c5_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack = Vector{Float64}()
    rho_cheb_sweep_c16_mg_vel_c5_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c17_mg_vel_c5_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c17_mg_vel_c5_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c17_mg_vel_c5_stack = Vector{Float64}()
    dg0_stack = Vector{Float64}()
    dg1_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c5_mg_vel_c6_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c5_mg_vel_c6_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c5_mg_vel_c6_stack = Vector{Float64}()
    __inl_cheb_sweep_7_3_mg_vel_c6_stack = Vector{Float64}()
    theta_cheb_sweep_c7_mg_vel_c6_stack = Vector{Float64}()
    delta_cheb_sweep_c7_mg_vel_c6_stack = Vector{Float64}()
    sig_cheb_sweep_c7_mg_vel_c6_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack = Vector{Float64}()
    sy_stack = Vector{Float64}()
    rho1_cheb_sweep_c7_mg_vel_c6_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack = Vector{Float64}()
    rho_cheb_sweep_c7_mg_vel_c6_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c8_mg_vel_c6_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c8_mg_vel_c6_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c8_mg_vel_c6_stack = Vector{Float64}()
    __inl_cheb_sweep_12_3_mg_vel_c6_stack = Vector{Float64}()
    theta_cheb_sweep_c12_mg_vel_c6_stack = Vector{Float64}()
    delta_cheb_sweep_c12_mg_vel_c6_stack = Vector{Float64}()
    sig_cheb_sweep_c12_mg_vel_c6_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack = Vector{Float64}()
    rho1_cheb_sweep_c12_mg_vel_c6_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack = Vector{Float64}()
    rho_cheb_sweep_c12_mg_vel_c6_stack = Vector{Float64}()
    __inl_cheb_sweep_16_3_mg_vel_c6_stack = Vector{Float64}()
    theta_cheb_sweep_c16_mg_vel_c6_stack = Vector{Float64}()
    delta_cheb_sweep_c16_mg_vel_c6_stack = Vector{Float64}()
    sig_cheb_sweep_c16_mg_vel_c6_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack = Vector{Float64}()
    rho1_cheb_sweep_c16_mg_vel_c6_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack = Vector{Float64}()
    rho_cheb_sweep_c16_mg_vel_c6_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c17_mg_vel_c6_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c17_mg_vel_c6_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c17_mg_vel_c6_stack = Vector{Float64}()
    w_div_apply_c7_stack = Vector{Float64}()
    d_div_apply_c7_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c5_mg_prs_c8_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c5_mg_prs_c8_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c5_mg_prs_c8_stack = Vector{Float64}()
    __inl_cheb_sweep_7_3_mg_prs_c8_stack = Vector{Float64}()
    theta_cheb_sweep_c7_mg_prs_c8_stack = Vector{Float64}()
    delta_cheb_sweep_c7_mg_prs_c8_stack = Vector{Float64}()
    sig_cheb_sweep_c7_mg_prs_c8_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack = Vector{Float64}()
    phi_stack = Vector{Float64}()
    rho1_cheb_sweep_c7_mg_prs_c8_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack = Vector{Float64}()
    rho_cheb_sweep_c7_mg_prs_c8_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c8_mg_prs_c8_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c8_mg_prs_c8_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c8_mg_prs_c8_stack = Vector{Float64}()
    __inl_cheb_sweep_12_3_mg_prs_c8_stack = Vector{Float64}()
    theta_cheb_sweep_c12_mg_prs_c8_stack = Vector{Float64}()
    delta_cheb_sweep_c12_mg_prs_c8_stack = Vector{Float64}()
    sig_cheb_sweep_c12_mg_prs_c8_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack = Vector{Float64}()
    rho1_cheb_sweep_c12_mg_prs_c8_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack = Vector{Float64}()
    rho_cheb_sweep_c12_mg_prs_c8_stack = Vector{Float64}()
    __inl_cheb_sweep_16_3_mg_prs_c8_stack = Vector{Float64}()
    theta_cheb_sweep_c16_mg_prs_c8_stack = Vector{Float64}()
    delta_cheb_sweep_c16_mg_prs_c8_stack = Vector{Float64}()
    sig_cheb_sweep_c16_mg_prs_c8_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack = Vector{Float64}()
    rho1_cheb_sweep_c16_mg_prs_c8_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack = Vector{Float64}()
    rho_cheb_sweep_c16_mg_prs_c8_stack = Vector{Float64}()
    ux_helm_apply_c1_residual_set_c17_mg_prs_c8_stack = Vector{Float64}()
    uy_helm_apply_c1_residual_set_c17_mg_prs_c8_stack = Vector{Float64}()
    w_helm_apply_c1_residual_set_c17_mg_prs_c8_stack = Vector{Float64}()
    w_grad_apply_c9_stack = Vector{Float64}()
    px_grad_apply_c9_stack = Vector{Float64}()
    py_grad_apply_c9_stack = Vector{Float64}()
    rn_mg_prs_c8_stack = Vector{Float64}()
    rn_mg_vel_c5_stack = Vector{Float64}()
    rn_mg_vel_c6_stack = Vector{Float64}()
    return (a_conv_apply_c1_stack, wcx_conv_apply_c1_stack, wcy_conv_apply_c1_stack, divw_conv_apply_c1_stack, uxx_conv_apply_c1_stack, uxy_conv_apply_c1_stack, uyx_conv_apply_c1_stack, uyy_conv_apply_c1_stack, ucx_conv_apply_c1_stack, ucy_conv_apply_c1_stack, adx_conv_apply_c1_stack, ady_conv_apply_c1_stack, tau_conv_apply_c1_stack, sx_conv_apply_c1_stack, sy_conv_apply_c1_stack, w_grad_apply_c2_stack, px_grad_apply_c2_stack, py_grad_apply_c2_stack, ux_helm_apply_c1_residual_set_c5_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c5_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c5_mg_vel_c5_stack, branch_stack, __inl_cheb_sweep_7_3_mg_vel_c5_stack, theta_cheb_sweep_c7_mg_vel_c5_stack, delta_cheb_sweep_c7_mg_vel_c5_stack, sig_cheb_sweep_c7_mg_vel_c5_stack, tripcount_stack, r1_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, e1_stack, sx_stack, rho1_cheb_sweep_c7_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, rho_cheb_sweep_c7_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, u0_stack, __inl_cheb_sweep_12_3_mg_vel_c5_stack, theta_cheb_sweep_c12_mg_vel_c5_stack, delta_cheb_sweep_c12_mg_vel_c5_stack, sig_cheb_sweep_c12_mg_vel_c5_stack, r0_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, e0_stack, rho1_cheb_sweep_c12_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, rho_cheb_sweep_c12_mg_vel_c5_stack, __inl_cheb_sweep_16_3_mg_vel_c5_stack, theta_cheb_sweep_c16_mg_vel_c5_stack, delta_cheb_sweep_c16_mg_vel_c5_stack, sig_cheb_sweep_c16_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, rho1_cheb_sweep_c16_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, rho_cheb_sweep_c16_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, dg0_stack, dg1_stack, ux_helm_apply_c1_residual_set_c5_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c5_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c5_mg_vel_c6_stack, __inl_cheb_sweep_7_3_mg_vel_c6_stack, theta_cheb_sweep_c7_mg_vel_c6_stack, delta_cheb_sweep_c7_mg_vel_c6_stack, sig_cheb_sweep_c7_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, sy_stack, rho1_cheb_sweep_c7_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, rho_cheb_sweep_c7_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, __inl_cheb_sweep_12_3_mg_vel_c6_stack, theta_cheb_sweep_c12_mg_vel_c6_stack, delta_cheb_sweep_c12_mg_vel_c6_stack, sig_cheb_sweep_c12_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, rho1_cheb_sweep_c12_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, rho_cheb_sweep_c12_mg_vel_c6_stack, __inl_cheb_sweep_16_3_mg_vel_c6_stack, theta_cheb_sweep_c16_mg_vel_c6_stack, delta_cheb_sweep_c16_mg_vel_c6_stack, sig_cheb_sweep_c16_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, rho1_cheb_sweep_c16_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, rho_cheb_sweep_c16_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, w_div_apply_c7_stack, d_div_apply_c7_stack, ux_helm_apply_c1_residual_set_c5_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c5_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c5_mg_prs_c8_stack, __inl_cheb_sweep_7_3_mg_prs_c8_stack, theta_cheb_sweep_c7_mg_prs_c8_stack, delta_cheb_sweep_c7_mg_prs_c8_stack, sig_cheb_sweep_c7_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, phi_stack, rho1_cheb_sweep_c7_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, rho_cheb_sweep_c7_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, __inl_cheb_sweep_12_3_mg_prs_c8_stack, theta_cheb_sweep_c12_mg_prs_c8_stack, delta_cheb_sweep_c12_mg_prs_c8_stack, sig_cheb_sweep_c12_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, rho1_cheb_sweep_c12_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, rho_cheb_sweep_c12_mg_prs_c8_stack, __inl_cheb_sweep_16_3_mg_prs_c8_stack, theta_cheb_sweep_c16_mg_prs_c8_stack, delta_cheb_sweep_c16_mg_prs_c8_stack, sig_cheb_sweep_c16_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, rho1_cheb_sweep_c16_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, rho_cheb_sweep_c16_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, w_grad_apply_c9_stack, px_grad_apply_c9_stack, py_grad_apply_c9_stack, rn_mg_prs_c8_stack, rn_mg_vel_c5_stack, rn_mg_vel_c6_stack)
end

function root_step_b(prm, prmb, cdeg, cratio, cratiob, cdeg0, cratio0, cratio0b, nu1, nu2, ncs, rtol, rtolb, atol, atolb, maxit, lmax, lmaxb, c2v0, area0, area0b, gx0, gx0b, gy0, gy0b, m0, m0b, kd0, kd0b, dg0, dg0b, lv0, lp0, r0, r0b, e0, e0b, u0, u0b, f0, f0b, c2v1, area1, area1b, gx1, gx1b, gy1, gy1b, m1, m1b, kd1, kd1b, dg1, dg1b, lv1, lp1, r1, r1b, e1, e1b, par1, vbx, vbxb, vby, vbyb, ux, uxb, uy, uyb, p, pb, uxo, uxob, uyo, uyob, unx, unxb, uny, unyb, pn, pnb, wx, wxb, wy, wyb, cvx, cvxb, cvy, cvyb, gpx, gpxb, gpy, gpyb, fx, fxb, fy, fyb, sx, sxb, sy, syb, dv, dvb, phi, phib, fp, fpb, qx, qxb, qy, qyb, rnv, rnvb, nitx, nitxb, nity, nityb, nitp, nitpb, a_conv_apply_c1_stack, wcx_conv_apply_c1_stack, wcy_conv_apply_c1_stack, divw_conv_apply_c1_stack, uxx_conv_apply_c1_stack, uxy_conv_apply_c1_stack, uyx_conv_apply_c1_stack, uyy_conv_apply_c1_stack, ucx_conv_apply_c1_stack, ucy_conv_apply_c1_stack, adx_conv_apply_c1_stack, ady_conv_apply_c1_stack, tau_conv_apply_c1_stack, sx_conv_apply_c1_stack, sy_conv_apply_c1_stack, w_grad_apply_c2_stack, px_grad_apply_c2_stack, py_grad_apply_c2_stack, ux_helm_apply_c1_residual_set_c5_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c5_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c5_mg_vel_c5_stack, branch_stack, __inl_cheb_sweep_7_3_mg_vel_c5_stack, theta_cheb_sweep_c7_mg_vel_c5_stack, delta_cheb_sweep_c7_mg_vel_c5_stack, sig_cheb_sweep_c7_mg_vel_c5_stack, tripcount_stack, r1_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, e1_stack, sx_stack, rho1_cheb_sweep_c7_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, rho_cheb_sweep_c7_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, u0_stack, __inl_cheb_sweep_12_3_mg_vel_c5_stack, theta_cheb_sweep_c12_mg_vel_c5_stack, delta_cheb_sweep_c12_mg_vel_c5_stack, sig_cheb_sweep_c12_mg_vel_c5_stack, r0_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, e0_stack, rho1_cheb_sweep_c12_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, rho_cheb_sweep_c12_mg_vel_c5_stack, __inl_cheb_sweep_16_3_mg_vel_c5_stack, theta_cheb_sweep_c16_mg_vel_c5_stack, delta_cheb_sweep_c16_mg_vel_c5_stack, sig_cheb_sweep_c16_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, rho1_cheb_sweep_c16_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, rho_cheb_sweep_c16_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, dg0_stack, dg1_stack, ux_helm_apply_c1_residual_set_c5_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c5_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c5_mg_vel_c6_stack, __inl_cheb_sweep_7_3_mg_vel_c6_stack, theta_cheb_sweep_c7_mg_vel_c6_stack, delta_cheb_sweep_c7_mg_vel_c6_stack, sig_cheb_sweep_c7_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, sy_stack, rho1_cheb_sweep_c7_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, rho_cheb_sweep_c7_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, __inl_cheb_sweep_12_3_mg_vel_c6_stack, theta_cheb_sweep_c12_mg_vel_c6_stack, delta_cheb_sweep_c12_mg_vel_c6_stack, sig_cheb_sweep_c12_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, rho1_cheb_sweep_c12_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, rho_cheb_sweep_c12_mg_vel_c6_stack, __inl_cheb_sweep_16_3_mg_vel_c6_stack, theta_cheb_sweep_c16_mg_vel_c6_stack, delta_cheb_sweep_c16_mg_vel_c6_stack, sig_cheb_sweep_c16_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, rho1_cheb_sweep_c16_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, rho_cheb_sweep_c16_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, w_div_apply_c7_stack, d_div_apply_c7_stack, ux_helm_apply_c1_residual_set_c5_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c5_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c5_mg_prs_c8_stack, __inl_cheb_sweep_7_3_mg_prs_c8_stack, theta_cheb_sweep_c7_mg_prs_c8_stack, delta_cheb_sweep_c7_mg_prs_c8_stack, sig_cheb_sweep_c7_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, phi_stack, rho1_cheb_sweep_c7_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, rho_cheb_sweep_c7_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, __inl_cheb_sweep_12_3_mg_prs_c8_stack, theta_cheb_sweep_c12_mg_prs_c8_stack, delta_cheb_sweep_c12_mg_prs_c8_stack, sig_cheb_sweep_c12_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, rho1_cheb_sweep_c12_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, rho_cheb_sweep_c12_mg_prs_c8_stack, __inl_cheb_sweep_16_3_mg_prs_c8_stack, theta_cheb_sweep_c16_mg_prs_c8_stack, delta_cheb_sweep_c16_mg_prs_c8_stack, sig_cheb_sweep_c16_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, rho1_cheb_sweep_c16_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, rho_cheb_sweep_c16_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, w_grad_apply_c9_stack, px_grad_apply_c9_stack, py_grad_apply_c9_stack, rn_mg_prs_c8_stack, rn_mg_vel_c5_stack, rn_mg_vel_c6_stack)
    __inl_cheb_sweep_12_3_mg_prs_c8 = 0.0
    __inl_cheb_sweep_12_3_mg_vel_c5 = 0.0
    __inl_cheb_sweep_12_3_mg_vel_c6 = 0.0
    __inl_cheb_sweep_16_3_mg_prs_c8 = 0.0
    __inl_cheb_sweep_16_3_mg_vel_c5 = 0.0
    __inl_cheb_sweep_16_3_mg_vel_c6 = 0.0
    __inl_cheb_sweep_7_3_mg_prs_c8 = 0.0
    __inl_cheb_sweep_7_3_mg_vel_c5 = 0.0
    __inl_cheb_sweep_7_3_mg_vel_c6 = 0.0
    a_conv_apply_c1 = 0.0
    a_v = 0.0
    adx_conv_apply_c1 = 0.0
    ady_conv_apply_c1 = 0.0
    amp = 0.0
    b_v = 0.0
    bd0 = 0.0
    bd1 = 0.0
    bd2 = 0.0
    chi = 0.0
    cstab = 0.0
    d_div_apply_c7 = 0.0
    delta_cheb_sweep_c12_mg_prs_c8 = 0.0
    delta_cheb_sweep_c12_mg_vel_c5 = 0.0
    delta_cheb_sweep_c12_mg_vel_c6 = 0.0
    delta_cheb_sweep_c16_mg_prs_c8 = 0.0
    delta_cheb_sweep_c16_mg_vel_c5 = 0.0
    delta_cheb_sweep_c16_mg_vel_c6 = 0.0
    delta_cheb_sweep_c7_mg_prs_c8 = 0.0
    delta_cheb_sweep_c7_mg_vel_c5 = 0.0
    delta_cheb_sweep_c7_mg_vel_c6 = 0.0
    divw_conv_apply_c1 = 0.0
    dt = 0.0
    epsv = 0.0
    ex1 = 0.0
    ex2 = 0.0
    h_restrict_to_c9_mg_prs_c8 = 0.0
    h_restrict_to_c9_mg_vel_c5 = 0.0
    h_restrict_to_c9_mg_vel_c6 = 0.0
    lmin_cheb_sweep_c12_mg_prs_c8 = 0.0
    lmin_cheb_sweep_c12_mg_vel_c5 = 0.0
    lmin_cheb_sweep_c12_mg_vel_c6 = 0.0
    lmin_cheb_sweep_c16_mg_prs_c8 = 0.0
    lmin_cheb_sweep_c16_mg_vel_c5 = 0.0
    lmin_cheb_sweep_c16_mg_vel_c6 = 0.0
    lmin_cheb_sweep_c7_mg_prs_c8 = 0.0
    lmin_cheb_sweep_c7_mg_vel_c5 = 0.0
    lmin_cheb_sweep_c7_mg_vel_c6 = 0.0
    nu = 0.0
    px_grad_apply_c2 = 0.0
    px_grad_apply_c9 = 0.0
    py_grad_apply_c2 = 0.0
    py_grad_apply_c9 = 0.0
    rho1_cheb_sweep_c12_mg_prs_c8 = 0.0
    rho1_cheb_sweep_c12_mg_vel_c5 = 0.0
    rho1_cheb_sweep_c12_mg_vel_c6 = 0.0
    rho1_cheb_sweep_c16_mg_prs_c8 = 0.0
    rho1_cheb_sweep_c16_mg_vel_c5 = 0.0
    rho1_cheb_sweep_c16_mg_vel_c6 = 0.0
    rho1_cheb_sweep_c7_mg_prs_c8 = 0.0
    rho1_cheb_sweep_c7_mg_vel_c5 = 0.0
    rho1_cheb_sweep_c7_mg_vel_c6 = 0.0
    rho_cheb_sweep_c12_mg_prs_c8 = 0.0
    rho_cheb_sweep_c12_mg_vel_c5 = 0.0
    rho_cheb_sweep_c12_mg_vel_c6 = 0.0
    rho_cheb_sweep_c16_mg_prs_c8 = 0.0
    rho_cheb_sweep_c16_mg_vel_c5 = 0.0
    rho_cheb_sweep_c16_mg_vel_c6 = 0.0
    rho_cheb_sweep_c7_mg_prs_c8 = 0.0
    rho_cheb_sweep_c7_mg_vel_c5 = 0.0
    rho_cheb_sweep_c7_mg_vel_c6 = 0.0
    rn_mg_prs_c8 = 0.0
    rn_mg_vel_c5 = 0.0
    rn_mg_vel_c6 = 0.0
    sig_cheb_sweep_c12_mg_prs_c8 = 0.0
    sig_cheb_sweep_c12_mg_vel_c5 = 0.0
    sig_cheb_sweep_c12_mg_vel_c6 = 0.0
    sig_cheb_sweep_c16_mg_prs_c8 = 0.0
    sig_cheb_sweep_c16_mg_vel_c5 = 0.0
    sig_cheb_sweep_c16_mg_vel_c6 = 0.0
    sig_cheb_sweep_c7_mg_prs_c8 = 0.0
    sig_cheb_sweep_c7_mg_vel_c5 = 0.0
    sig_cheb_sweep_c7_mg_vel_c6 = 0.0
    sx_conv_apply_c1 = 0.0
    sy_conv_apply_c1 = 0.0
    tau_conv_apply_c1 = 0.0
    theta_cheb_sweep_c12_mg_prs_c8 = 0.0
    theta_cheb_sweep_c12_mg_vel_c5 = 0.0
    theta_cheb_sweep_c12_mg_vel_c6 = 0.0
    theta_cheb_sweep_c16_mg_prs_c8 = 0.0
    theta_cheb_sweep_c16_mg_vel_c5 = 0.0
    theta_cheb_sweep_c16_mg_vel_c6 = 0.0
    theta_cheb_sweep_c7_mg_prs_c8 = 0.0
    theta_cheb_sweep_c7_mg_vel_c5 = 0.0
    theta_cheb_sweep_c7_mg_vel_c6 = 0.0
    tx_conv_apply_c1 = 0.0
    ty_conv_apply_c1 = 0.0
    ucx_conv_apply_c1 = 0.0
    ucy_conv_apply_c1 = 0.0
    ux_helm_apply_c1_residual_set_c17_mg_prs_c8 = 0.0
    ux_helm_apply_c1_residual_set_c17_mg_vel_c5 = 0.0
    ux_helm_apply_c1_residual_set_c17_mg_vel_c6 = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = 0.0
    ux_helm_apply_c1_residual_set_c5_mg_prs_c8 = 0.0
    ux_helm_apply_c1_residual_set_c5_mg_vel_c5 = 0.0
    ux_helm_apply_c1_residual_set_c5_mg_vel_c6 = 0.0
    ux_helm_apply_c1_residual_set_c8_mg_prs_c8 = 0.0
    ux_helm_apply_c1_residual_set_c8_mg_vel_c5 = 0.0
    ux_helm_apply_c1_residual_set_c8_mg_vel_c6 = 0.0
    uxx_conv_apply_c1 = 0.0
    uxy_conv_apply_c1 = 0.0
    uy_helm_apply_c1_residual_set_c17_mg_prs_c8 = 0.0
    uy_helm_apply_c1_residual_set_c17_mg_vel_c5 = 0.0
    uy_helm_apply_c1_residual_set_c17_mg_vel_c6 = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = 0.0
    uy_helm_apply_c1_residual_set_c5_mg_prs_c8 = 0.0
    uy_helm_apply_c1_residual_set_c5_mg_vel_c5 = 0.0
    uy_helm_apply_c1_residual_set_c5_mg_vel_c6 = 0.0
    uy_helm_apply_c1_residual_set_c8_mg_prs_c8 = 0.0
    uy_helm_apply_c1_residual_set_c8_mg_vel_c5 = 0.0
    uy_helm_apply_c1_residual_set_c8_mg_vel_c6 = 0.0
    uyx_conv_apply_c1 = 0.0
    uyy_conv_apply_c1 = 0.0
    w_div_apply_c7 = 0.0
    w_grad_apply_c2 = 0.0
    w_grad_apply_c9 = 0.0
    w_helm_apply_c1_residual_set_c17_mg_prs_c8 = 0.0
    w_helm_apply_c1_residual_set_c17_mg_vel_c5 = 0.0
    w_helm_apply_c1_residual_set_c17_mg_vel_c6 = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = 0.0
    w_helm_apply_c1_residual_set_c5_mg_prs_c8 = 0.0
    w_helm_apply_c1_residual_set_c5_mg_vel_c5 = 0.0
    w_helm_apply_c1_residual_set_c5_mg_vel_c6 = 0.0
    w_helm_apply_c1_residual_set_c8_mg_prs_c8 = 0.0
    w_helm_apply_c1_residual_set_c8_mg_vel_c5 = 0.0
    w_helm_apply_c1_residual_set_c8_mg_vel_c6 = 0.0
    wcx_conv_apply_c1 = 0.0
    wcy_conv_apply_c1 = 0.0
    __inl_cheb_sweep_12_3_mg_prs_c8b = 0.0
    __inl_cheb_sweep_12_3_mg_vel_c5b = 0.0
    __inl_cheb_sweep_12_3_mg_vel_c6b = 0.0
    __inl_cheb_sweep_16_3_mg_prs_c8b = 0.0
    __inl_cheb_sweep_16_3_mg_vel_c5b = 0.0
    __inl_cheb_sweep_16_3_mg_vel_c6b = 0.0
    __inl_cheb_sweep_7_3_mg_prs_c8b = 0.0
    __inl_cheb_sweep_7_3_mg_vel_c5b = 0.0
    __inl_cheb_sweep_7_3_mg_vel_c6b = 0.0
    a_conv_apply_c1b = 0.0
    a_vb = 0.0
    adx_conv_apply_c1b = 0.0
    ady_conv_apply_c1b = 0.0
    ampb = 0.0
    b_vb = 0.0
    bd0b = 0.0
    bd1b = 0.0
    bd2b = 0.0
    chib = 0.0
    cstabb = 0.0
    d_div_apply_c7b = 0.0
    delta_cheb_sweep_c12_mg_prs_c8b = 0.0
    delta_cheb_sweep_c12_mg_vel_c5b = 0.0
    delta_cheb_sweep_c12_mg_vel_c6b = 0.0
    delta_cheb_sweep_c16_mg_prs_c8b = 0.0
    delta_cheb_sweep_c16_mg_vel_c5b = 0.0
    delta_cheb_sweep_c16_mg_vel_c6b = 0.0
    delta_cheb_sweep_c7_mg_prs_c8b = 0.0
    delta_cheb_sweep_c7_mg_vel_c5b = 0.0
    delta_cheb_sweep_c7_mg_vel_c6b = 0.0
    divw_conv_apply_c1b = 0.0
    dtb = 0.0
    epsvb = 0.0
    ex1b = 0.0
    ex2b = 0.0
    h_restrict_to_c9_mg_prs_c8b = 0.0
    h_restrict_to_c9_mg_vel_c5b = 0.0
    h_restrict_to_c9_mg_vel_c6b = 0.0
    lmin_cheb_sweep_c12_mg_prs_c8b = 0.0
    lmin_cheb_sweep_c12_mg_vel_c5b = 0.0
    lmin_cheb_sweep_c12_mg_vel_c6b = 0.0
    lmin_cheb_sweep_c16_mg_prs_c8b = 0.0
    lmin_cheb_sweep_c16_mg_vel_c5b = 0.0
    lmin_cheb_sweep_c16_mg_vel_c6b = 0.0
    lmin_cheb_sweep_c7_mg_prs_c8b = 0.0
    lmin_cheb_sweep_c7_mg_vel_c5b = 0.0
    lmin_cheb_sweep_c7_mg_vel_c6b = 0.0
    nub = 0.0
    px_grad_apply_c2b = 0.0
    px_grad_apply_c9b = 0.0
    py_grad_apply_c2b = 0.0
    py_grad_apply_c9b = 0.0
    rho1_cheb_sweep_c12_mg_prs_c8b = 0.0
    rho1_cheb_sweep_c12_mg_vel_c5b = 0.0
    rho1_cheb_sweep_c12_mg_vel_c6b = 0.0
    rho1_cheb_sweep_c16_mg_prs_c8b = 0.0
    rho1_cheb_sweep_c16_mg_vel_c5b = 0.0
    rho1_cheb_sweep_c16_mg_vel_c6b = 0.0
    rho1_cheb_sweep_c7_mg_prs_c8b = 0.0
    rho1_cheb_sweep_c7_mg_vel_c5b = 0.0
    rho1_cheb_sweep_c7_mg_vel_c6b = 0.0
    rho_cheb_sweep_c12_mg_prs_c8b = 0.0
    rho_cheb_sweep_c12_mg_vel_c5b = 0.0
    rho_cheb_sweep_c12_mg_vel_c6b = 0.0
    rho_cheb_sweep_c16_mg_prs_c8b = 0.0
    rho_cheb_sweep_c16_mg_vel_c5b = 0.0
    rho_cheb_sweep_c16_mg_vel_c6b = 0.0
    rho_cheb_sweep_c7_mg_prs_c8b = 0.0
    rho_cheb_sweep_c7_mg_vel_c5b = 0.0
    rho_cheb_sweep_c7_mg_vel_c6b = 0.0
    sig_cheb_sweep_c12_mg_prs_c8b = 0.0
    sig_cheb_sweep_c12_mg_vel_c5b = 0.0
    sig_cheb_sweep_c12_mg_vel_c6b = 0.0
    sig_cheb_sweep_c16_mg_prs_c8b = 0.0
    sig_cheb_sweep_c16_mg_vel_c5b = 0.0
    sig_cheb_sweep_c16_mg_vel_c6b = 0.0
    sig_cheb_sweep_c7_mg_prs_c8b = 0.0
    sig_cheb_sweep_c7_mg_vel_c5b = 0.0
    sig_cheb_sweep_c7_mg_vel_c6b = 0.0
    sx_conv_apply_c1b = 0.0
    sy_conv_apply_c1b = 0.0
    tau_conv_apply_c1b = 0.0
    theta_cheb_sweep_c12_mg_prs_c8b = 0.0
    theta_cheb_sweep_c12_mg_vel_c5b = 0.0
    theta_cheb_sweep_c12_mg_vel_c6b = 0.0
    theta_cheb_sweep_c16_mg_prs_c8b = 0.0
    theta_cheb_sweep_c16_mg_vel_c5b = 0.0
    theta_cheb_sweep_c16_mg_vel_c6b = 0.0
    theta_cheb_sweep_c7_mg_prs_c8b = 0.0
    theta_cheb_sweep_c7_mg_vel_c5b = 0.0
    theta_cheb_sweep_c7_mg_vel_c6b = 0.0
    tx_conv_apply_c1b = 0.0
    ty_conv_apply_c1b = 0.0
    ucx_conv_apply_c1b = 0.0
    ucy_conv_apply_c1b = 0.0
    ux_helm_apply_c1_residual_set_c17_mg_prs_c8b = 0.0
    ux_helm_apply_c1_residual_set_c17_mg_vel_c5b = 0.0
    ux_helm_apply_c1_residual_set_c17_mg_vel_c6b = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b = 0.0
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b = 0.0
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b = 0.0
    ux_helm_apply_c1_residual_set_c5_mg_prs_c8b = 0.0
    ux_helm_apply_c1_residual_set_c5_mg_vel_c5b = 0.0
    ux_helm_apply_c1_residual_set_c5_mg_vel_c6b = 0.0
    ux_helm_apply_c1_residual_set_c8_mg_prs_c8b = 0.0
    ux_helm_apply_c1_residual_set_c8_mg_vel_c5b = 0.0
    ux_helm_apply_c1_residual_set_c8_mg_vel_c6b = 0.0
    uxx_conv_apply_c1b = 0.0
    uxy_conv_apply_c1b = 0.0
    uy_helm_apply_c1_residual_set_c17_mg_prs_c8b = 0.0
    uy_helm_apply_c1_residual_set_c17_mg_vel_c5b = 0.0
    uy_helm_apply_c1_residual_set_c17_mg_vel_c6b = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b = 0.0
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b = 0.0
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b = 0.0
    uy_helm_apply_c1_residual_set_c5_mg_prs_c8b = 0.0
    uy_helm_apply_c1_residual_set_c5_mg_vel_c5b = 0.0
    uy_helm_apply_c1_residual_set_c5_mg_vel_c6b = 0.0
    uy_helm_apply_c1_residual_set_c8_mg_prs_c8b = 0.0
    uy_helm_apply_c1_residual_set_c8_mg_vel_c5b = 0.0
    uy_helm_apply_c1_residual_set_c8_mg_vel_c6b = 0.0
    uyx_conv_apply_c1b = 0.0
    uyy_conv_apply_c1b = 0.0
    w_div_apply_c7b = 0.0
    w_grad_apply_c2b = 0.0
    w_grad_apply_c9b = 0.0
    w_helm_apply_c1_residual_set_c17_mg_prs_c8b = 0.0
    w_helm_apply_c1_residual_set_c17_mg_vel_c5b = 0.0
    w_helm_apply_c1_residual_set_c17_mg_vel_c6b = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b = 0.0
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b = 0.0
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b = 0.0
    w_helm_apply_c1_residual_set_c5_mg_prs_c8b = 0.0
    w_helm_apply_c1_residual_set_c5_mg_vel_c5b = 0.0
    w_helm_apply_c1_residual_set_c5_mg_vel_c6b = 0.0
    w_helm_apply_c1_residual_set_c8_mg_prs_c8b = 0.0
    w_helm_apply_c1_residual_set_c8_mg_vel_c5b = 0.0
    w_helm_apply_c1_residual_set_c8_mg_vel_c6b = 0.0
    wcx_conv_apply_c1b = 0.0
    wcy_conv_apply_c1b = 0.0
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
    for i1 = 1:297
        wx[i1] = ex1 * ux[i1] + ex2 * uxo[i1]
        wy[i1] = ex1 * uy[i1] + ex2 * uyo[i1]
    end
    __inl_conv_apply_1_11 = 512
    __inl_conv_apply_1_12 = 297
    for i_conv_apply_c1 = 1:__inl_conv_apply_1_12
        cvx[i_conv_apply_c1] = 0.0
        cvy[i_conv_apply_c1] = 0.0
    end
    for c_conv_apply_c1 = 1:__inl_conv_apply_1_11
        n1_conv_apply_c1 = c2v1[c_conv_apply_c1, 1]
        n2_conv_apply_c1 = c2v1[c_conv_apply_c1, 2]
        n3_conv_apply_c1 = c2v1[c_conv_apply_c1, 3]
        push!(a_conv_apply_c1_stack, a_conv_apply_c1)
        a_conv_apply_c1 = area1[c_conv_apply_c1]
        push!(wcx_conv_apply_c1_stack, wcx_conv_apply_c1)
        wcx_conv_apply_c1 = (wx[n1_conv_apply_c1] + wx[n2_conv_apply_c1] + wx[n3_conv_apply_c1]) / 3.0
        push!(wcy_conv_apply_c1_stack, wcy_conv_apply_c1)
        wcy_conv_apply_c1 = (wy[n1_conv_apply_c1] + wy[n2_conv_apply_c1] + wy[n3_conv_apply_c1]) / 3.0
        push!(divw_conv_apply_c1_stack, divw_conv_apply_c1)
        divw_conv_apply_c1 = gx1[c_conv_apply_c1, 1] * wx[n1_conv_apply_c1] + gx1[c_conv_apply_c1, 2] * wx[n2_conv_apply_c1] + gx1[c_conv_apply_c1, 3] * wx[n3_conv_apply_c1] + gy1[c_conv_apply_c1, 1] * wy[n1_conv_apply_c1] + gy1[c_conv_apply_c1, 2] * wy[n2_conv_apply_c1] + gy1[c_conv_apply_c1, 3] * wy[n3_conv_apply_c1]
        push!(uxx_conv_apply_c1_stack, uxx_conv_apply_c1)
        uxx_conv_apply_c1 = gx1[c_conv_apply_c1, 1] * ux[n1_conv_apply_c1] + gx1[c_conv_apply_c1, 2] * ux[n2_conv_apply_c1] + gx1[c_conv_apply_c1, 3] * ux[n3_conv_apply_c1]
        push!(uxy_conv_apply_c1_stack, uxy_conv_apply_c1)
        uxy_conv_apply_c1 = gy1[c_conv_apply_c1, 1] * ux[n1_conv_apply_c1] + gy1[c_conv_apply_c1, 2] * ux[n2_conv_apply_c1] + gy1[c_conv_apply_c1, 3] * ux[n3_conv_apply_c1]
        push!(uyx_conv_apply_c1_stack, uyx_conv_apply_c1)
        uyx_conv_apply_c1 = gx1[c_conv_apply_c1, 1] * uy[n1_conv_apply_c1] + gx1[c_conv_apply_c1, 2] * uy[n2_conv_apply_c1] + gx1[c_conv_apply_c1, 3] * uy[n3_conv_apply_c1]
        push!(uyy_conv_apply_c1_stack, uyy_conv_apply_c1)
        uyy_conv_apply_c1 = gy1[c_conv_apply_c1, 1] * uy[n1_conv_apply_c1] + gy1[c_conv_apply_c1, 2] * uy[n2_conv_apply_c1] + gy1[c_conv_apply_c1, 3] * uy[n3_conv_apply_c1]
        push!(ucx_conv_apply_c1_stack, ucx_conv_apply_c1)
        ucx_conv_apply_c1 = (ux[n1_conv_apply_c1] + ux[n2_conv_apply_c1] + ux[n3_conv_apply_c1]) / 3.0
        push!(ucy_conv_apply_c1_stack, ucy_conv_apply_c1)
        ucy_conv_apply_c1 = (uy[n1_conv_apply_c1] + uy[n2_conv_apply_c1] + uy[n3_conv_apply_c1]) / 3.0
        push!(adx_conv_apply_c1_stack, adx_conv_apply_c1)
        adx_conv_apply_c1 = wcx_conv_apply_c1 * uxx_conv_apply_c1 + wcy_conv_apply_c1 * uxy_conv_apply_c1
        push!(ady_conv_apply_c1_stack, ady_conv_apply_c1)
        ady_conv_apply_c1 = wcx_conv_apply_c1 * uyx_conv_apply_c1 + wcy_conv_apply_c1 * uyy_conv_apply_c1
        __cse_0 = a_conv_apply_c1 / 3.0
        tx_conv_apply_c1 = __cse_0 * (adx_conv_apply_c1 + 0.5 * divw_conv_apply_c1 * ucx_conv_apply_c1)
        ty_conv_apply_c1 = __cse_0 * (ady_conv_apply_c1 + 0.5 * divw_conv_apply_c1 * ucy_conv_apply_c1)
        push!(tau_conv_apply_c1_stack, tau_conv_apply_c1)
        tau_conv_apply_c1 = (cstab * sqrt(2.0a_conv_apply_c1)) / sqrt(wcx_conv_apply_c1 * wcx_conv_apply_c1 + wcy_conv_apply_c1 * wcy_conv_apply_c1 + epsv)
        push!(sx_conv_apply_c1_stack, sx_conv_apply_c1)
        sx_conv_apply_c1 = tau_conv_apply_c1 * a_conv_apply_c1 * adx_conv_apply_c1
        push!(sy_conv_apply_c1_stack, sy_conv_apply_c1)
        sy_conv_apply_c1 = tau_conv_apply_c1 * a_conv_apply_c1 * ady_conv_apply_c1
        __cse_1 = wcx_conv_apply_c1 * gx1[c_conv_apply_c1, 1] + wcy_conv_apply_c1 * gy1[c_conv_apply_c1, 1]
        cvx[n1_conv_apply_c1] = cvx[n1_conv_apply_c1] + tx_conv_apply_c1 + sx_conv_apply_c1 * __cse_1
        __cse_2 = wcx_conv_apply_c1 * gx1[c_conv_apply_c1, 2] + wcy_conv_apply_c1 * gy1[c_conv_apply_c1, 2]
        cvx[n2_conv_apply_c1] = cvx[n2_conv_apply_c1] + tx_conv_apply_c1 + sx_conv_apply_c1 * __cse_2
        __cse_3 = wcx_conv_apply_c1 * gx1[c_conv_apply_c1, 3] + wcy_conv_apply_c1 * gy1[c_conv_apply_c1, 3]
        cvx[n3_conv_apply_c1] = cvx[n3_conv_apply_c1] + tx_conv_apply_c1 + sx_conv_apply_c1 * __cse_3
        cvy[n1_conv_apply_c1] = cvy[n1_conv_apply_c1] + ty_conv_apply_c1 + sy_conv_apply_c1 * __cse_1
        cvy[n2_conv_apply_c1] = cvy[n2_conv_apply_c1] + ty_conv_apply_c1 + sy_conv_apply_c1 * __cse_2
        cvy[n3_conv_apply_c1] = cvy[n3_conv_apply_c1] + ty_conv_apply_c1 + sy_conv_apply_c1 * __cse_3
    end
    __inl_grad_apply_2_6 = 512
    __inl_grad_apply_2_7 = 297
    for i_grad_apply_c2 = 1:__inl_grad_apply_2_7
        gpx[i_grad_apply_c2] = 0.0
        gpy[i_grad_apply_c2] = 0.0
    end
    for c_grad_apply_c2 = 1:__inl_grad_apply_2_6
        n1_grad_apply_c2 = c2v1[c_grad_apply_c2, 1]
        n2_grad_apply_c2 = c2v1[c_grad_apply_c2, 2]
        n3_grad_apply_c2 = c2v1[c_grad_apply_c2, 3]
        push!(w_grad_apply_c2_stack, w_grad_apply_c2)
        w_grad_apply_c2 = area1[c_grad_apply_c2] / 3.0
        push!(px_grad_apply_c2_stack, px_grad_apply_c2)
        px_grad_apply_c2 = gx1[c_grad_apply_c2, 1] * p[n1_grad_apply_c2] + gx1[c_grad_apply_c2, 2] * p[n2_grad_apply_c2] + gx1[c_grad_apply_c2, 3] * p[n3_grad_apply_c2]
        push!(py_grad_apply_c2_stack, py_grad_apply_c2)
        py_grad_apply_c2 = gy1[c_grad_apply_c2, 1] * p[n1_grad_apply_c2] + gy1[c_grad_apply_c2, 2] * p[n2_grad_apply_c2] + gy1[c_grad_apply_c2, 3] * p[n3_grad_apply_c2]
        __cse_4 = w_grad_apply_c2 * px_grad_apply_c2
        gpx[n1_grad_apply_c2] = gpx[n1_grad_apply_c2] + __cse_4
        gpx[n2_grad_apply_c2] = gpx[n2_grad_apply_c2] + __cse_4
        gpx[n3_grad_apply_c2] = gpx[n3_grad_apply_c2] + __cse_4
        __cse_5 = w_grad_apply_c2 * py_grad_apply_c2
        gpy[n1_grad_apply_c2] = gpy[n1_grad_apply_c2] + __cse_5
        gpy[n2_grad_apply_c2] = gpy[n2_grad_apply_c2] + __cse_5
        gpy[n3_grad_apply_c2] = gpy[n3_grad_apply_c2] + __cse_5
    end
    for i2 = 1:297
        __cse_6 = m1[i2] / dt
        __cse_7 = ux[i2]
        fx[i2] = (__cse_6 * (bd1 * __cse_7 + bd2 * uxo[i2]) - cvx[i2]) - gpx[i2]
        __cse_8 = uy[i2]
        fy[i2] = (__cse_6 * (bd1 * __cse_8 + bd2 * uyo[i2]) - cvy[i2]) - gpy[i2]
        sx[i2] = __cse_7
        sy[i2] = __cse_8
    end
    __inl_set_at_3_5 = 72
    for k_set_at_c3 = 1:__inl_set_at_3_5
        v_set_at_c3 = lv1[k_set_at_c3]
        sx[v_set_at_c3] = amp * vbx[k_set_at_c3]
    end
    __inl_set_at_4_5 = 72
    for k_set_at_c4 = 1:__inl_set_at_4_5
        v_set_at_c4 = lv1[k_set_at_c4]
        sy[v_set_at_c4] = amp * vby[k_set_at_c4]
    end
    __inl_diag_set_1_5_mg_vel_c5 = 85
    for i_diag_set_c1_mg_vel_c5 = 1:__inl_diag_set_1_5_mg_vel_c5
        dg0[i_diag_set_c1_mg_vel_c5] = a_v * m0[i_diag_set_c1_mg_vel_c5] + b_v * kd0[i_diag_set_c1_mg_vel_c5]
    end
    __inl_diag_set_2_5_mg_vel_c5 = 297
    for i_diag_set_c2_mg_vel_c5 = 1:__inl_diag_set_2_5_mg_vel_c5
        dg1[i_diag_set_c2_mg_vel_c5] = a_v * m1[i_diag_set_c2_mg_vel_c5] + b_v * kd1[i_diag_set_c2_mg_vel_c5]
    end
    __inl_zero_at_3_3_mg_vel_c5 = 72
    for k_zero_at_c3_mg_vel_c5 = 1:__inl_zero_at_3_3_mg_vel_c5
        v_zero_at_c3_mg_vel_c5 = lv1[k_zero_at_c3_mg_vel_c5]
        fx[v_zero_at_c3_mg_vel_c5] = 0.0
    end
    __inl_sqnorm_set_4_2_mg_vel_c5 = 297
    rnv[1] = 0.0
    for i_sqnorm_set_c4_mg_vel_c5 = 1:__inl_sqnorm_set_4_2_mg_vel_c5
        __cse_9 = fx[i_sqnorm_set_c4_mg_vel_c5]
        rnv[1] = rnv[1] + __cse_9 * __cse_9
    end
    tolsq_mg_vel_c5 = rtol * rtol * rnv[1] + atol * atol
    __inl_residual_set_5_11_mg_vel_c5 = 72
    __inl_residual_set_5_12_mg_vel_c5 = 512
    __inl_residual_set_5_13_mg_vel_c5 = 297
    for i_helm_apply_c1_residual_set_c5_mg_vel_c5 = 1:__inl_residual_set_5_13_mg_vel_c5
        r1[i_helm_apply_c1_residual_set_c5_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c5_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c5_mg_vel_c5]
    end
    for c_helm_apply_c1_residual_set_c5_mg_vel_c5 = 1:__inl_residual_set_5_12_mg_vel_c5
        n1_helm_apply_c1_residual_set_c5_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1]
        n2_helm_apply_c1_residual_set_c5_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2]
        n3_helm_apply_c1_residual_set_c5_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3]
        push!(ux_helm_apply_c1_residual_set_c5_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c5_mg_vel_c5)
        ux_helm_apply_c1_residual_set_c5_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c5_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c5_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c5_mg_vel_c5]
        push!(uy_helm_apply_c1_residual_set_c5_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c5_mg_vel_c5)
        uy_helm_apply_c1_residual_set_c5_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c5_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c5_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c5_mg_vel_c5]
        push!(w_helm_apply_c1_residual_set_c5_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c5_mg_vel_c5)
        w_helm_apply_c1_residual_set_c5_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c5_mg_vel_c5]
        r1[n1_helm_apply_c1_residual_set_c5_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c5_mg_vel_c5] + w_helm_apply_c1_residual_set_c5_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c5_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c5_mg_vel_c5)
        r1[n2_helm_apply_c1_residual_set_c5_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c5_mg_vel_c5] + w_helm_apply_c1_residual_set_c5_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c5_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c5_mg_vel_c5)
        r1[n3_helm_apply_c1_residual_set_c5_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c5_mg_vel_c5] + w_helm_apply_c1_residual_set_c5_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c5_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c5_mg_vel_c5)
    end
    for i_residual_set_c5_mg_vel_c5 = 1:__inl_residual_set_5_13_mg_vel_c5
        r1[i_residual_set_c5_mg_vel_c5] = fx[i_residual_set_c5_mg_vel_c5] - r1[i_residual_set_c5_mg_vel_c5]
    end
    for k_zero_at_c2_residual_set_c5_mg_vel_c5 = 1:__inl_residual_set_5_11_mg_vel_c5
        v_zero_at_c2_residual_set_c5_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c5_mg_vel_c5]
        r1[v_zero_at_c2_residual_set_c5_mg_vel_c5] = 0.0
    end
    __inl_sqnorm_set_6_2_mg_vel_c5 = 297
    rnv[1] = 0.0
    for i_sqnorm_set_c6_mg_vel_c5 = 1:__inl_sqnorm_set_6_2_mg_vel_c5
        __cse_10 = r1[i_sqnorm_set_c6_mg_vel_c5]
        rnv[1] = rnv[1] + __cse_10 * __cse_10
    end
    rn_mg_vel_c5 = rnv[1]
    nitx[1] = 0.0
    for kk_mg_vel_c5 = 1:maxit
        if rn_mg_vel_c5 > tolsq_mg_vel_c5
            for sa1_mg_vel_c5 = 1:nu1
                push!(__inl_cheb_sweep_7_3_mg_vel_c5_stack, __inl_cheb_sweep_7_3_mg_vel_c5)
                __inl_cheb_sweep_7_3_mg_vel_c5 = lmax[2]
                __inl_cheb_sweep_7_17_mg_vel_c5 = 72
                __inl_cheb_sweep_7_18_mg_vel_c5 = 512
                __inl_cheb_sweep_7_19_mg_vel_c5 = 297
                lmin_cheb_sweep_c7_mg_vel_c5 = __inl_cheb_sweep_7_3_mg_vel_c5 / cratio
                push!(theta_cheb_sweep_c7_mg_vel_c5_stack, theta_cheb_sweep_c7_mg_vel_c5)
                theta_cheb_sweep_c7_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_7_3_mg_vel_c5 + lmin_cheb_sweep_c7_mg_vel_c5)
                push!(delta_cheb_sweep_c7_mg_vel_c5_stack, delta_cheb_sweep_c7_mg_vel_c5)
                delta_cheb_sweep_c7_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_7_3_mg_vel_c5 - lmin_cheb_sweep_c7_mg_vel_c5)
                push!(sig_cheb_sweep_c7_mg_vel_c5_stack, sig_cheb_sweep_c7_mg_vel_c5)
                sig_cheb_sweep_c7_mg_vel_c5 = theta_cheb_sweep_c7_mg_vel_c5 / delta_cheb_sweep_c7_mg_vel_c5
                rho_cheb_sweep_c7_mg_vel_c5 = 1.0 / sig_cheb_sweep_c7_mg_vel_c5
                push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_vel_c5)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_19_mg_vel_c5
                    push!(r1_stack, r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5])
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                end
                push!(tripcount_stack, __inl_cheb_sweep_7_18_mg_vel_c5)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_18_mg_vel_c5
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3]
                    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5])
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
                    push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5])
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
                    push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5])
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
                end
                push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_vel_c5)
                for i_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_19_mg_vel_c5
                    push!(r1_stack, r1[i_residual_set_c1_cheb_sweep_c7_mg_vel_c5])
                    r1[i_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = fx[i_residual_set_c1_cheb_sweep_c7_mg_vel_c5] - r1[i_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                end
                push!(tripcount_stack, __inl_cheb_sweep_7_17_mg_vel_c5)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_17_mg_vel_c5
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    push!(r1_stack, r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c5])
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = 0.0
                end
                push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_vel_c5)
                for i_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_19_mg_vel_c5
                    push!(e1_stack, e1[i_cheb_sweep_c7_mg_vel_c5])
                    e1[i_cheb_sweep_c7_mg_vel_c5] = r1[i_cheb_sweep_c7_mg_vel_c5] / (dg1[i_cheb_sweep_c7_mg_vel_c5] * theta_cheb_sweep_c7_mg_vel_c5)
                    push!(sx_stack, sx[i_cheb_sweep_c7_mg_vel_c5])
                    sx[i_cheb_sweep_c7_mg_vel_c5] = sx[i_cheb_sweep_c7_mg_vel_c5] + e1[i_cheb_sweep_c7_mg_vel_c5]
                end
                for j_cheb_sweep_c7_mg_vel_c5 = 2:cdeg
                    push!(rho1_cheb_sweep_c7_mg_vel_c5_stack, rho1_cheb_sweep_c7_mg_vel_c5)
                    rho1_cheb_sweep_c7_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c7_mg_vel_c5 - rho_cheb_sweep_c7_mg_vel_c5)
                    push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_vel_c5)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_19_mg_vel_c5
                        push!(r1_stack, r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5])
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_7_18_mg_vel_c5)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_18_mg_vel_c5
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3]
                        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5])
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
                        push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5])
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
                        push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5])
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_vel_c5)
                    for i_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_19_mg_vel_c5
                        push!(r1_stack, r1[i_residual_set_c2_cheb_sweep_c7_mg_vel_c5])
                        r1[i_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = fx[i_residual_set_c2_cheb_sweep_c7_mg_vel_c5] - r1[i_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_7_17_mg_vel_c5)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_17_mg_vel_c5
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        push!(r1_stack, r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c5])
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = 0.0
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_vel_c5)
                    for i2_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_19_mg_vel_c5
                        push!(e1_stack, e1[i2_cheb_sweep_c7_mg_vel_c5])
                        e1[i2_cheb_sweep_c7_mg_vel_c5] = rho1_cheb_sweep_c7_mg_vel_c5 * rho_cheb_sweep_c7_mg_vel_c5 * e1[i2_cheb_sweep_c7_mg_vel_c5] + (((2.0rho1_cheb_sweep_c7_mg_vel_c5) / delta_cheb_sweep_c7_mg_vel_c5) * r1[i2_cheb_sweep_c7_mg_vel_c5]) / dg1[i2_cheb_sweep_c7_mg_vel_c5]
                        push!(sx_stack, sx[i2_cheb_sweep_c7_mg_vel_c5])
                        sx[i2_cheb_sweep_c7_mg_vel_c5] = sx[i2_cheb_sweep_c7_mg_vel_c5] + e1[i2_cheb_sweep_c7_mg_vel_c5]
                    end
                    push!(rho_cheb_sweep_c7_mg_vel_c5_stack, rho_cheb_sweep_c7_mg_vel_c5)
                    rho_cheb_sweep_c7_mg_vel_c5 = rho1_cheb_sweep_c7_mg_vel_c5
                    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
                    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
                    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
                end
                push!(rho1_cheb_sweep_c7_mg_vel_c5_stack, rho1_cheb_sweep_c7_mg_vel_c5)
                push!(rho_cheb_sweep_c7_mg_vel_c5_stack, rho_cheb_sweep_c7_mg_vel_c5)
                push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
                push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
                push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
                push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
                push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
                push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
            end
            __inl_residual_set_8_11_mg_vel_c5 = 72
            __inl_residual_set_8_12_mg_vel_c5 = 512
            __inl_residual_set_8_13_mg_vel_c5 = 297
            push!(tripcount_stack, __inl_residual_set_8_13_mg_vel_c5)
            for i_helm_apply_c1_residual_set_c8_mg_vel_c5 = 1:__inl_residual_set_8_13_mg_vel_c5
                push!(r1_stack, r1[i_helm_apply_c1_residual_set_c8_mg_vel_c5])
                r1[i_helm_apply_c1_residual_set_c8_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c8_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c8_mg_vel_c5]
            end
            push!(tripcount_stack, __inl_residual_set_8_12_mg_vel_c5)
            for c_helm_apply_c1_residual_set_c8_mg_vel_c5 = 1:__inl_residual_set_8_12_mg_vel_c5
                n1_helm_apply_c1_residual_set_c8_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1]
                n2_helm_apply_c1_residual_set_c8_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2]
                n3_helm_apply_c1_residual_set_c8_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3]
                push!(ux_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c8_mg_vel_c5)
                ux_helm_apply_c1_residual_set_c8_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c8_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c8_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c8_mg_vel_c5]
                push!(uy_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c8_mg_vel_c5)
                uy_helm_apply_c1_residual_set_c8_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c8_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c8_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c8_mg_vel_c5]
                push!(w_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c8_mg_vel_c5)
                w_helm_apply_c1_residual_set_c8_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c8_mg_vel_c5]
                push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c8_mg_vel_c5])
                r1[n1_helm_apply_c1_residual_set_c8_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c8_mg_vel_c5] + w_helm_apply_c1_residual_set_c8_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c8_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c8_mg_vel_c5)
                push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c8_mg_vel_c5])
                r1[n2_helm_apply_c1_residual_set_c8_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c8_mg_vel_c5] + w_helm_apply_c1_residual_set_c8_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c8_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c8_mg_vel_c5)
                push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c8_mg_vel_c5])
                r1[n3_helm_apply_c1_residual_set_c8_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c8_mg_vel_c5] + w_helm_apply_c1_residual_set_c8_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c8_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c8_mg_vel_c5)
            end
            push!(tripcount_stack, __inl_residual_set_8_13_mg_vel_c5)
            for i_residual_set_c8_mg_vel_c5 = 1:__inl_residual_set_8_13_mg_vel_c5
                push!(r1_stack, r1[i_residual_set_c8_mg_vel_c5])
                r1[i_residual_set_c8_mg_vel_c5] = fx[i_residual_set_c8_mg_vel_c5] - r1[i_residual_set_c8_mg_vel_c5]
            end
            push!(tripcount_stack, __inl_residual_set_8_11_mg_vel_c5)
            for k_zero_at_c2_residual_set_c8_mg_vel_c5 = 1:__inl_residual_set_8_11_mg_vel_c5
                v_zero_at_c2_residual_set_c8_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c8_mg_vel_c5]
                push!(r1_stack, r1[v_zero_at_c2_residual_set_c8_mg_vel_c5])
                r1[v_zero_at_c2_residual_set_c8_mg_vel_c5] = 0.0
            end
            __inl_restrict_to_9_3_mg_vel_c5 = 297
            __inl_restrict_to_9_4_mg_vel_c5 = 85
            push!(tripcount_stack, __inl_restrict_to_9_4_mg_vel_c5)
            for j_restrict_to_c9_mg_vel_c5 = 1:__inl_restrict_to_9_4_mg_vel_c5
                f0[j_restrict_to_c9_mg_vel_c5] = 0.0
            end
            push!(tripcount_stack, __inl_restrict_to_9_3_mg_vel_c5)
            for i_restrict_to_c9_mg_vel_c5 = 1:__inl_restrict_to_9_3_mg_vel_c5
                p1_restrict_to_c9_mg_vel_c5 = par1[i_restrict_to_c9_mg_vel_c5, 1]
                p2_restrict_to_c9_mg_vel_c5 = par1[i_restrict_to_c9_mg_vel_c5, 2]
                h_restrict_to_c9_mg_vel_c5 = 0.5 * r1[i_restrict_to_c9_mg_vel_c5]
                f0[p1_restrict_to_c9_mg_vel_c5] = f0[p1_restrict_to_c9_mg_vel_c5] + h_restrict_to_c9_mg_vel_c5
                f0[p2_restrict_to_c9_mg_vel_c5] = f0[p2_restrict_to_c9_mg_vel_c5] + h_restrict_to_c9_mg_vel_c5
            end
            __inl_zero_at_10_3_mg_vel_c5 = 36
            push!(tripcount_stack, __inl_zero_at_10_3_mg_vel_c5)
            for k_zero_at_c10_mg_vel_c5 = 1:__inl_zero_at_10_3_mg_vel_c5
                v_zero_at_c10_mg_vel_c5 = lv0[k_zero_at_c10_mg_vel_c5]
                f0[v_zero_at_c10_mg_vel_c5] = 0.0
            end
            __inl_fill_zero_11_2_mg_vel_c5 = 85
            push!(tripcount_stack, __inl_fill_zero_11_2_mg_vel_c5)
            for i_fill_zero_c11_mg_vel_c5 = 1:__inl_fill_zero_11_2_mg_vel_c5
                push!(u0_stack, u0[i_fill_zero_c11_mg_vel_c5])
                u0[i_fill_zero_c11_mg_vel_c5] = 0.0
            end
            for sb2_mg_vel_c5 = 1:ncs
                push!(__inl_cheb_sweep_12_3_mg_vel_c5_stack, __inl_cheb_sweep_12_3_mg_vel_c5)
                __inl_cheb_sweep_12_3_mg_vel_c5 = lmax[1]
                __inl_cheb_sweep_12_17_mg_vel_c5 = 36
                __inl_cheb_sweep_12_18_mg_vel_c5 = 128
                __inl_cheb_sweep_12_19_mg_vel_c5 = 85
                lmin_cheb_sweep_c12_mg_vel_c5 = __inl_cheb_sweep_12_3_mg_vel_c5 / cratio0
                push!(theta_cheb_sweep_c12_mg_vel_c5_stack, theta_cheb_sweep_c12_mg_vel_c5)
                theta_cheb_sweep_c12_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_12_3_mg_vel_c5 + lmin_cheb_sweep_c12_mg_vel_c5)
                push!(delta_cheb_sweep_c12_mg_vel_c5_stack, delta_cheb_sweep_c12_mg_vel_c5)
                delta_cheb_sweep_c12_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_12_3_mg_vel_c5 - lmin_cheb_sweep_c12_mg_vel_c5)
                push!(sig_cheb_sweep_c12_mg_vel_c5_stack, sig_cheb_sweep_c12_mg_vel_c5)
                sig_cheb_sweep_c12_mg_vel_c5 = theta_cheb_sweep_c12_mg_vel_c5 / delta_cheb_sweep_c12_mg_vel_c5
                rho_cheb_sweep_c12_mg_vel_c5 = 1.0 / sig_cheb_sweep_c12_mg_vel_c5
                push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_vel_c5)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_19_mg_vel_c5
                    push!(r0_stack, r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5])
                    r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = a_v * m0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] * u0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                end
                push!(tripcount_stack, __inl_cheb_sweep_12_18_mg_vel_c5)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_18_mg_vel_c5
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3]
                    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = b_v * area0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    push!(r0_stack, r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5])
                    r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
                    push!(r0_stack, r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5])
                    r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
                    push!(r0_stack, r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5])
                    r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
                end
                push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_vel_c5)
                for i_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_19_mg_vel_c5
                    push!(r0_stack, r0[i_residual_set_c1_cheb_sweep_c12_mg_vel_c5])
                    r0[i_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = f0[i_residual_set_c1_cheb_sweep_c12_mg_vel_c5] - r0[i_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                end
                push!(tripcount_stack, __inl_cheb_sweep_12_17_mg_vel_c5)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_17_mg_vel_c5
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = lv0[k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    push!(r0_stack, r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c5])
                    r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = 0.0
                end
                push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_vel_c5)
                for i_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_19_mg_vel_c5
                    push!(e0_stack, e0[i_cheb_sweep_c12_mg_vel_c5])
                    e0[i_cheb_sweep_c12_mg_vel_c5] = r0[i_cheb_sweep_c12_mg_vel_c5] / (dg0[i_cheb_sweep_c12_mg_vel_c5] * theta_cheb_sweep_c12_mg_vel_c5)
                    push!(u0_stack, u0[i_cheb_sweep_c12_mg_vel_c5])
                    u0[i_cheb_sweep_c12_mg_vel_c5] = u0[i_cheb_sweep_c12_mg_vel_c5] + e0[i_cheb_sweep_c12_mg_vel_c5]
                end
                for j_cheb_sweep_c12_mg_vel_c5 = 2:cdeg0
                    push!(rho1_cheb_sweep_c12_mg_vel_c5_stack, rho1_cheb_sweep_c12_mg_vel_c5)
                    rho1_cheb_sweep_c12_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c12_mg_vel_c5 - rho_cheb_sweep_c12_mg_vel_c5)
                    push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_vel_c5)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_19_mg_vel_c5
                        push!(r0_stack, r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5])
                        r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = a_v * m0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] * u0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_12_18_mg_vel_c5)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_18_mg_vel_c5
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3]
                        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = b_v * area0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        push!(r0_stack, r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5])
                        r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
                        push!(r0_stack, r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5])
                        r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
                        push!(r0_stack, r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5])
                        r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_vel_c5)
                    for i_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_19_mg_vel_c5
                        push!(r0_stack, r0[i_residual_set_c2_cheb_sweep_c12_mg_vel_c5])
                        r0[i_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = f0[i_residual_set_c2_cheb_sweep_c12_mg_vel_c5] - r0[i_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_12_17_mg_vel_c5)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_17_mg_vel_c5
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = lv0[k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        push!(r0_stack, r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c5])
                        r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = 0.0
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_vel_c5)
                    for i2_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_19_mg_vel_c5
                        push!(e0_stack, e0[i2_cheb_sweep_c12_mg_vel_c5])
                        e0[i2_cheb_sweep_c12_mg_vel_c5] = rho1_cheb_sweep_c12_mg_vel_c5 * rho_cheb_sweep_c12_mg_vel_c5 * e0[i2_cheb_sweep_c12_mg_vel_c5] + (((2.0rho1_cheb_sweep_c12_mg_vel_c5) / delta_cheb_sweep_c12_mg_vel_c5) * r0[i2_cheb_sweep_c12_mg_vel_c5]) / dg0[i2_cheb_sweep_c12_mg_vel_c5]
                        push!(u0_stack, u0[i2_cheb_sweep_c12_mg_vel_c5])
                        u0[i2_cheb_sweep_c12_mg_vel_c5] = u0[i2_cheb_sweep_c12_mg_vel_c5] + e0[i2_cheb_sweep_c12_mg_vel_c5]
                    end
                    push!(rho_cheb_sweep_c12_mg_vel_c5_stack, rho_cheb_sweep_c12_mg_vel_c5)
                    rho_cheb_sweep_c12_mg_vel_c5 = rho1_cheb_sweep_c12_mg_vel_c5
                    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
                    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
                    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
                end
                push!(rho1_cheb_sweep_c12_mg_vel_c5_stack, rho1_cheb_sweep_c12_mg_vel_c5)
                push!(rho_cheb_sweep_c12_mg_vel_c5_stack, rho_cheb_sweep_c12_mg_vel_c5)
                push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
                push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
                push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
                push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
                push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
                push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
            end
            __inl_prolong_set_13_3_mg_vel_c5 = 297
            push!(tripcount_stack, __inl_prolong_set_13_3_mg_vel_c5)
            for i_prolong_set_c13_mg_vel_c5 = 1:__inl_prolong_set_13_3_mg_vel_c5
                p1_prolong_set_c13_mg_vel_c5 = par1[i_prolong_set_c13_mg_vel_c5, 1]
                p2_prolong_set_c13_mg_vel_c5 = par1[i_prolong_set_c13_mg_vel_c5, 2]
                push!(e1_stack, e1[i_prolong_set_c13_mg_vel_c5])
                e1[i_prolong_set_c13_mg_vel_c5] = 0.5 * (u0[p1_prolong_set_c13_mg_vel_c5] + u0[p2_prolong_set_c13_mg_vel_c5])
            end
            __inl_zero_at_14_3_mg_vel_c5 = 72
            push!(tripcount_stack, __inl_zero_at_14_3_mg_vel_c5)
            for k_zero_at_c14_mg_vel_c5 = 1:__inl_zero_at_14_3_mg_vel_c5
                v_zero_at_c14_mg_vel_c5 = lv1[k_zero_at_c14_mg_vel_c5]
                push!(e1_stack, e1[v_zero_at_c14_mg_vel_c5])
                e1[v_zero_at_c14_mg_vel_c5] = 0.0
            end
            __inl_add_to_15_3_mg_vel_c5 = 297
            push!(tripcount_stack, __inl_add_to_15_3_mg_vel_c5)
            for i_add_to_c15_mg_vel_c5 = 1:__inl_add_to_15_3_mg_vel_c5
                push!(sx_stack, sx[i_add_to_c15_mg_vel_c5])
                sx[i_add_to_c15_mg_vel_c5] = sx[i_add_to_c15_mg_vel_c5] + e1[i_add_to_c15_mg_vel_c5]
            end
            for sc3_mg_vel_c5 = 1:nu2
                push!(__inl_cheb_sweep_16_3_mg_vel_c5_stack, __inl_cheb_sweep_16_3_mg_vel_c5)
                __inl_cheb_sweep_16_3_mg_vel_c5 = lmax[2]
                __inl_cheb_sweep_16_17_mg_vel_c5 = 72
                __inl_cheb_sweep_16_18_mg_vel_c5 = 512
                __inl_cheb_sweep_16_19_mg_vel_c5 = 297
                lmin_cheb_sweep_c16_mg_vel_c5 = __inl_cheb_sweep_16_3_mg_vel_c5 / cratio
                push!(theta_cheb_sweep_c16_mg_vel_c5_stack, theta_cheb_sweep_c16_mg_vel_c5)
                theta_cheb_sweep_c16_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_16_3_mg_vel_c5 + lmin_cheb_sweep_c16_mg_vel_c5)
                push!(delta_cheb_sweep_c16_mg_vel_c5_stack, delta_cheb_sweep_c16_mg_vel_c5)
                delta_cheb_sweep_c16_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_16_3_mg_vel_c5 - lmin_cheb_sweep_c16_mg_vel_c5)
                push!(sig_cheb_sweep_c16_mg_vel_c5_stack, sig_cheb_sweep_c16_mg_vel_c5)
                sig_cheb_sweep_c16_mg_vel_c5 = theta_cheb_sweep_c16_mg_vel_c5 / delta_cheb_sweep_c16_mg_vel_c5
                rho_cheb_sweep_c16_mg_vel_c5 = 1.0 / sig_cheb_sweep_c16_mg_vel_c5
                push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_vel_c5)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_19_mg_vel_c5
                    push!(r1_stack, r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5])
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                end
                push!(tripcount_stack, __inl_cheb_sweep_16_18_mg_vel_c5)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_18_mg_vel_c5
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3]
                    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5])
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
                    push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5])
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
                    push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5])
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
                end
                push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_vel_c5)
                for i_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_19_mg_vel_c5
                    push!(r1_stack, r1[i_residual_set_c1_cheb_sweep_c16_mg_vel_c5])
                    r1[i_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = fx[i_residual_set_c1_cheb_sweep_c16_mg_vel_c5] - r1[i_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                end
                push!(tripcount_stack, __inl_cheb_sweep_16_17_mg_vel_c5)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_17_mg_vel_c5
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    push!(r1_stack, r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c5])
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = 0.0
                end
                push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_vel_c5)
                for i_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_19_mg_vel_c5
                    push!(e1_stack, e1[i_cheb_sweep_c16_mg_vel_c5])
                    e1[i_cheb_sweep_c16_mg_vel_c5] = r1[i_cheb_sweep_c16_mg_vel_c5] / (dg1[i_cheb_sweep_c16_mg_vel_c5] * theta_cheb_sweep_c16_mg_vel_c5)
                    push!(sx_stack, sx[i_cheb_sweep_c16_mg_vel_c5])
                    sx[i_cheb_sweep_c16_mg_vel_c5] = sx[i_cheb_sweep_c16_mg_vel_c5] + e1[i_cheb_sweep_c16_mg_vel_c5]
                end
                for j_cheb_sweep_c16_mg_vel_c5 = 2:cdeg
                    push!(rho1_cheb_sweep_c16_mg_vel_c5_stack, rho1_cheb_sweep_c16_mg_vel_c5)
                    rho1_cheb_sweep_c16_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c16_mg_vel_c5 - rho_cheb_sweep_c16_mg_vel_c5)
                    push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_vel_c5)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_19_mg_vel_c5
                        push!(r1_stack, r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5])
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_16_18_mg_vel_c5)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_18_mg_vel_c5
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3]
                        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5])
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
                        push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5])
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
                        push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5])
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_vel_c5)
                    for i_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_19_mg_vel_c5
                        push!(r1_stack, r1[i_residual_set_c2_cheb_sweep_c16_mg_vel_c5])
                        r1[i_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = fx[i_residual_set_c2_cheb_sweep_c16_mg_vel_c5] - r1[i_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_16_17_mg_vel_c5)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_17_mg_vel_c5
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        push!(r1_stack, r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c5])
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = 0.0
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_vel_c5)
                    for i2_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_19_mg_vel_c5
                        push!(e1_stack, e1[i2_cheb_sweep_c16_mg_vel_c5])
                        e1[i2_cheb_sweep_c16_mg_vel_c5] = rho1_cheb_sweep_c16_mg_vel_c5 * rho_cheb_sweep_c16_mg_vel_c5 * e1[i2_cheb_sweep_c16_mg_vel_c5] + (((2.0rho1_cheb_sweep_c16_mg_vel_c5) / delta_cheb_sweep_c16_mg_vel_c5) * r1[i2_cheb_sweep_c16_mg_vel_c5]) / dg1[i2_cheb_sweep_c16_mg_vel_c5]
                        push!(sx_stack, sx[i2_cheb_sweep_c16_mg_vel_c5])
                        sx[i2_cheb_sweep_c16_mg_vel_c5] = sx[i2_cheb_sweep_c16_mg_vel_c5] + e1[i2_cheb_sweep_c16_mg_vel_c5]
                    end
                    push!(rho_cheb_sweep_c16_mg_vel_c5_stack, rho_cheb_sweep_c16_mg_vel_c5)
                    rho_cheb_sweep_c16_mg_vel_c5 = rho1_cheb_sweep_c16_mg_vel_c5
                    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
                    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
                    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
                end
                push!(rho1_cheb_sweep_c16_mg_vel_c5_stack, rho1_cheb_sweep_c16_mg_vel_c5)
                push!(rho_cheb_sweep_c16_mg_vel_c5_stack, rho_cheb_sweep_c16_mg_vel_c5)
                push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
                push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
                push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
                push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
                push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
                push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
            end
            __inl_residual_set_17_11_mg_vel_c5 = 72
            __inl_residual_set_17_12_mg_vel_c5 = 512
            __inl_residual_set_17_13_mg_vel_c5 = 297
            push!(tripcount_stack, __inl_residual_set_17_13_mg_vel_c5)
            for i_helm_apply_c1_residual_set_c17_mg_vel_c5 = 1:__inl_residual_set_17_13_mg_vel_c5
                push!(r1_stack, r1[i_helm_apply_c1_residual_set_c17_mg_vel_c5])
                r1[i_helm_apply_c1_residual_set_c17_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c17_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c17_mg_vel_c5]
            end
            push!(tripcount_stack, __inl_residual_set_17_12_mg_vel_c5)
            for c_helm_apply_c1_residual_set_c17_mg_vel_c5 = 1:__inl_residual_set_17_12_mg_vel_c5
                n1_helm_apply_c1_residual_set_c17_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1]
                n2_helm_apply_c1_residual_set_c17_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2]
                n3_helm_apply_c1_residual_set_c17_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3]
                push!(ux_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c17_mg_vel_c5)
                ux_helm_apply_c1_residual_set_c17_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c17_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c17_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c17_mg_vel_c5]
                push!(uy_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c17_mg_vel_c5)
                uy_helm_apply_c1_residual_set_c17_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c17_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c17_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c17_mg_vel_c5]
                push!(w_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c17_mg_vel_c5)
                w_helm_apply_c1_residual_set_c17_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c17_mg_vel_c5]
                push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c17_mg_vel_c5])
                r1[n1_helm_apply_c1_residual_set_c17_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c17_mg_vel_c5] + w_helm_apply_c1_residual_set_c17_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c17_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c17_mg_vel_c5)
                push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c17_mg_vel_c5])
                r1[n2_helm_apply_c1_residual_set_c17_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c17_mg_vel_c5] + w_helm_apply_c1_residual_set_c17_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c17_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c17_mg_vel_c5)
                push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c17_mg_vel_c5])
                r1[n3_helm_apply_c1_residual_set_c17_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c17_mg_vel_c5] + w_helm_apply_c1_residual_set_c17_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c17_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c17_mg_vel_c5)
            end
            push!(tripcount_stack, __inl_residual_set_17_13_mg_vel_c5)
            for i_residual_set_c17_mg_vel_c5 = 1:__inl_residual_set_17_13_mg_vel_c5
                push!(r1_stack, r1[i_residual_set_c17_mg_vel_c5])
                r1[i_residual_set_c17_mg_vel_c5] = fx[i_residual_set_c17_mg_vel_c5] - r1[i_residual_set_c17_mg_vel_c5]
            end
            push!(tripcount_stack, __inl_residual_set_17_11_mg_vel_c5)
            for k_zero_at_c2_residual_set_c17_mg_vel_c5 = 1:__inl_residual_set_17_11_mg_vel_c5
                v_zero_at_c2_residual_set_c17_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c17_mg_vel_c5]
                push!(r1_stack, r1[v_zero_at_c2_residual_set_c17_mg_vel_c5])
                r1[v_zero_at_c2_residual_set_c17_mg_vel_c5] = 0.0
            end
            __inl_sqnorm_set_18_2_mg_vel_c5 = 297
            rnv[1] = 0.0
            push!(tripcount_stack, __inl_sqnorm_set_18_2_mg_vel_c5)
            for i_sqnorm_set_c18_mg_vel_c5 = 1:__inl_sqnorm_set_18_2_mg_vel_c5
                __cse_11 = r1[i_sqnorm_set_c18_mg_vel_c5]
                rnv[1] = rnv[1] + __cse_11 * __cse_11
            end
            rn_mg_vel_c5 = rnv[1]
            nitx[1] = nitx[1] + 1.0
            push!(__inl_cheb_sweep_12_3_mg_vel_c5_stack, __inl_cheb_sweep_12_3_mg_vel_c5)
            push!(__inl_cheb_sweep_16_3_mg_vel_c5_stack, __inl_cheb_sweep_16_3_mg_vel_c5)
            push!(__inl_cheb_sweep_7_3_mg_vel_c5_stack, __inl_cheb_sweep_7_3_mg_vel_c5)
            push!(delta_cheb_sweep_c12_mg_vel_c5_stack, delta_cheb_sweep_c12_mg_vel_c5)
            push!(delta_cheb_sweep_c16_mg_vel_c5_stack, delta_cheb_sweep_c16_mg_vel_c5)
            push!(delta_cheb_sweep_c7_mg_vel_c5_stack, delta_cheb_sweep_c7_mg_vel_c5)
            push!(rho1_cheb_sweep_c12_mg_vel_c5_stack, rho1_cheb_sweep_c12_mg_vel_c5)
            push!(rho1_cheb_sweep_c16_mg_vel_c5_stack, rho1_cheb_sweep_c16_mg_vel_c5)
            push!(rho1_cheb_sweep_c7_mg_vel_c5_stack, rho1_cheb_sweep_c7_mg_vel_c5)
            push!(sig_cheb_sweep_c12_mg_vel_c5_stack, sig_cheb_sweep_c12_mg_vel_c5)
            push!(sig_cheb_sweep_c16_mg_vel_c5_stack, sig_cheb_sweep_c16_mg_vel_c5)
            push!(sig_cheb_sweep_c7_mg_vel_c5_stack, sig_cheb_sweep_c7_mg_vel_c5)
            push!(theta_cheb_sweep_c12_mg_vel_c5_stack, theta_cheb_sweep_c12_mg_vel_c5)
            push!(theta_cheb_sweep_c16_mg_vel_c5_stack, theta_cheb_sweep_c16_mg_vel_c5)
            push!(theta_cheb_sweep_c7_mg_vel_c5_stack, theta_cheb_sweep_c7_mg_vel_c5)
            push!(ux_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c17_mg_vel_c5)
            push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
            push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
            push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
            push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
            push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
            push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
            push!(ux_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c8_mg_vel_c5)
            push!(uy_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c17_mg_vel_c5)
            push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
            push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
            push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
            push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
            push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
            push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
            push!(uy_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c8_mg_vel_c5)
            push!(w_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c17_mg_vel_c5)
            push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
            push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
            push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
            push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
            push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
            push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
            push!(w_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c8_mg_vel_c5)
            push!(branch_stack, 1)
        else
            push!(branch_stack, 0)
        end
        push!(__inl_cheb_sweep_12_3_mg_vel_c5_stack, __inl_cheb_sweep_12_3_mg_vel_c5)
        push!(__inl_cheb_sweep_16_3_mg_vel_c5_stack, __inl_cheb_sweep_16_3_mg_vel_c5)
        push!(__inl_cheb_sweep_7_3_mg_vel_c5_stack, __inl_cheb_sweep_7_3_mg_vel_c5)
        push!(delta_cheb_sweep_c12_mg_vel_c5_stack, delta_cheb_sweep_c12_mg_vel_c5)
        push!(delta_cheb_sweep_c16_mg_vel_c5_stack, delta_cheb_sweep_c16_mg_vel_c5)
        push!(delta_cheb_sweep_c7_mg_vel_c5_stack, delta_cheb_sweep_c7_mg_vel_c5)
        push!(rho1_cheb_sweep_c12_mg_vel_c5_stack, rho1_cheb_sweep_c12_mg_vel_c5)
        push!(rho1_cheb_sweep_c16_mg_vel_c5_stack, rho1_cheb_sweep_c16_mg_vel_c5)
        push!(rho1_cheb_sweep_c7_mg_vel_c5_stack, rho1_cheb_sweep_c7_mg_vel_c5)
        push!(rn_mg_vel_c5_stack, rn_mg_vel_c5)
        push!(sig_cheb_sweep_c12_mg_vel_c5_stack, sig_cheb_sweep_c12_mg_vel_c5)
        push!(sig_cheb_sweep_c16_mg_vel_c5_stack, sig_cheb_sweep_c16_mg_vel_c5)
        push!(sig_cheb_sweep_c7_mg_vel_c5_stack, sig_cheb_sweep_c7_mg_vel_c5)
        push!(theta_cheb_sweep_c12_mg_vel_c5_stack, theta_cheb_sweep_c12_mg_vel_c5)
        push!(theta_cheb_sweep_c16_mg_vel_c5_stack, theta_cheb_sweep_c16_mg_vel_c5)
        push!(theta_cheb_sweep_c7_mg_vel_c5_stack, theta_cheb_sweep_c7_mg_vel_c5)
        push!(ux_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c17_mg_vel_c5)
        push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
        push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
        push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
        push!(ux_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c8_mg_vel_c5)
        push!(uy_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c17_mg_vel_c5)
        push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
        push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
        push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
        push!(uy_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c8_mg_vel_c5)
        push!(w_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c17_mg_vel_c5)
        push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
        push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
        push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
        push!(w_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c8_mg_vel_c5)
    end
    __inl_diag_set_1_5_mg_vel_c6 = 85
    for i_diag_set_c1_mg_vel_c6 = 1:__inl_diag_set_1_5_mg_vel_c6
        push!(dg0_stack, dg0[i_diag_set_c1_mg_vel_c6])
        dg0[i_diag_set_c1_mg_vel_c6] = a_v * m0[i_diag_set_c1_mg_vel_c6] + b_v * kd0[i_diag_set_c1_mg_vel_c6]
    end
    __inl_diag_set_2_5_mg_vel_c6 = 297
    for i_diag_set_c2_mg_vel_c6 = 1:__inl_diag_set_2_5_mg_vel_c6
        push!(dg1_stack, dg1[i_diag_set_c2_mg_vel_c6])
        dg1[i_diag_set_c2_mg_vel_c6] = a_v * m1[i_diag_set_c2_mg_vel_c6] + b_v * kd1[i_diag_set_c2_mg_vel_c6]
    end
    __inl_zero_at_3_3_mg_vel_c6 = 72
    for k_zero_at_c3_mg_vel_c6 = 1:__inl_zero_at_3_3_mg_vel_c6
        v_zero_at_c3_mg_vel_c6 = lv1[k_zero_at_c3_mg_vel_c6]
        fy[v_zero_at_c3_mg_vel_c6] = 0.0
    end
    __inl_sqnorm_set_4_2_mg_vel_c6 = 297
    rnv[1] = 0.0
    for i_sqnorm_set_c4_mg_vel_c6 = 1:__inl_sqnorm_set_4_2_mg_vel_c6
        __cse_12 = fy[i_sqnorm_set_c4_mg_vel_c6]
        rnv[1] = rnv[1] + __cse_12 * __cse_12
    end
    tolsq_mg_vel_c6 = rtol * rtol * rnv[1] + atol * atol
    __inl_residual_set_5_11_mg_vel_c6 = 72
    __inl_residual_set_5_12_mg_vel_c6 = 512
    __inl_residual_set_5_13_mg_vel_c6 = 297
    for i_helm_apply_c1_residual_set_c5_mg_vel_c6 = 1:__inl_residual_set_5_13_mg_vel_c6
        push!(r1_stack, r1[i_helm_apply_c1_residual_set_c5_mg_vel_c6])
        r1[i_helm_apply_c1_residual_set_c5_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c5_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c5_mg_vel_c6]
    end
    for c_helm_apply_c1_residual_set_c5_mg_vel_c6 = 1:__inl_residual_set_5_12_mg_vel_c6
        n1_helm_apply_c1_residual_set_c5_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1]
        n2_helm_apply_c1_residual_set_c5_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2]
        n3_helm_apply_c1_residual_set_c5_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3]
        push!(ux_helm_apply_c1_residual_set_c5_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c5_mg_vel_c6)
        ux_helm_apply_c1_residual_set_c5_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c5_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c5_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c5_mg_vel_c6]
        push!(uy_helm_apply_c1_residual_set_c5_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c5_mg_vel_c6)
        uy_helm_apply_c1_residual_set_c5_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c5_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c5_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c5_mg_vel_c6]
        push!(w_helm_apply_c1_residual_set_c5_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c5_mg_vel_c6)
        w_helm_apply_c1_residual_set_c5_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c5_mg_vel_c6]
        push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c5_mg_vel_c6])
        r1[n1_helm_apply_c1_residual_set_c5_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c5_mg_vel_c6] + w_helm_apply_c1_residual_set_c5_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c5_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c5_mg_vel_c6)
        push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c5_mg_vel_c6])
        r1[n2_helm_apply_c1_residual_set_c5_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c5_mg_vel_c6] + w_helm_apply_c1_residual_set_c5_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c5_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c5_mg_vel_c6)
        push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c5_mg_vel_c6])
        r1[n3_helm_apply_c1_residual_set_c5_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c5_mg_vel_c6] + w_helm_apply_c1_residual_set_c5_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c5_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c5_mg_vel_c6)
    end
    for i_residual_set_c5_mg_vel_c6 = 1:__inl_residual_set_5_13_mg_vel_c6
        push!(r1_stack, r1[i_residual_set_c5_mg_vel_c6])
        r1[i_residual_set_c5_mg_vel_c6] = fy[i_residual_set_c5_mg_vel_c6] - r1[i_residual_set_c5_mg_vel_c6]
    end
    for k_zero_at_c2_residual_set_c5_mg_vel_c6 = 1:__inl_residual_set_5_11_mg_vel_c6
        v_zero_at_c2_residual_set_c5_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c5_mg_vel_c6]
        push!(r1_stack, r1[v_zero_at_c2_residual_set_c5_mg_vel_c6])
        r1[v_zero_at_c2_residual_set_c5_mg_vel_c6] = 0.0
    end
    __inl_sqnorm_set_6_2_mg_vel_c6 = 297
    rnv[1] = 0.0
    for i_sqnorm_set_c6_mg_vel_c6 = 1:__inl_sqnorm_set_6_2_mg_vel_c6
        __cse_13 = r1[i_sqnorm_set_c6_mg_vel_c6]
        rnv[1] = rnv[1] + __cse_13 * __cse_13
    end
    rn_mg_vel_c6 = rnv[1]
    nity[1] = 0.0
    for kk_mg_vel_c6 = 1:maxit
        if rn_mg_vel_c6 > tolsq_mg_vel_c6
            for sa1_mg_vel_c6 = 1:nu1
                push!(__inl_cheb_sweep_7_3_mg_vel_c6_stack, __inl_cheb_sweep_7_3_mg_vel_c6)
                __inl_cheb_sweep_7_3_mg_vel_c6 = lmax[2]
                __inl_cheb_sweep_7_17_mg_vel_c6 = 72
                __inl_cheb_sweep_7_18_mg_vel_c6 = 512
                __inl_cheb_sweep_7_19_mg_vel_c6 = 297
                lmin_cheb_sweep_c7_mg_vel_c6 = __inl_cheb_sweep_7_3_mg_vel_c6 / cratio
                push!(theta_cheb_sweep_c7_mg_vel_c6_stack, theta_cheb_sweep_c7_mg_vel_c6)
                theta_cheb_sweep_c7_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_7_3_mg_vel_c6 + lmin_cheb_sweep_c7_mg_vel_c6)
                push!(delta_cheb_sweep_c7_mg_vel_c6_stack, delta_cheb_sweep_c7_mg_vel_c6)
                delta_cheb_sweep_c7_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_7_3_mg_vel_c6 - lmin_cheb_sweep_c7_mg_vel_c6)
                push!(sig_cheb_sweep_c7_mg_vel_c6_stack, sig_cheb_sweep_c7_mg_vel_c6)
                sig_cheb_sweep_c7_mg_vel_c6 = theta_cheb_sweep_c7_mg_vel_c6 / delta_cheb_sweep_c7_mg_vel_c6
                rho_cheb_sweep_c7_mg_vel_c6 = 1.0 / sig_cheb_sweep_c7_mg_vel_c6
                push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_vel_c6)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_19_mg_vel_c6
                    push!(r1_stack, r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6])
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                end
                push!(tripcount_stack, __inl_cheb_sweep_7_18_mg_vel_c6)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_18_mg_vel_c6
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3]
                    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6])
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
                    push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6])
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
                    push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6])
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
                end
                push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_vel_c6)
                for i_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_19_mg_vel_c6
                    push!(r1_stack, r1[i_residual_set_c1_cheb_sweep_c7_mg_vel_c6])
                    r1[i_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = fy[i_residual_set_c1_cheb_sweep_c7_mg_vel_c6] - r1[i_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                end
                push!(tripcount_stack, __inl_cheb_sweep_7_17_mg_vel_c6)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_17_mg_vel_c6
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    push!(r1_stack, r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c6])
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = 0.0
                end
                push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_vel_c6)
                for i_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_19_mg_vel_c6
                    push!(e1_stack, e1[i_cheb_sweep_c7_mg_vel_c6])
                    e1[i_cheb_sweep_c7_mg_vel_c6] = r1[i_cheb_sweep_c7_mg_vel_c6] / (dg1[i_cheb_sweep_c7_mg_vel_c6] * theta_cheb_sweep_c7_mg_vel_c6)
                    push!(sy_stack, sy[i_cheb_sweep_c7_mg_vel_c6])
                    sy[i_cheb_sweep_c7_mg_vel_c6] = sy[i_cheb_sweep_c7_mg_vel_c6] + e1[i_cheb_sweep_c7_mg_vel_c6]
                end
                for j_cheb_sweep_c7_mg_vel_c6 = 2:cdeg
                    push!(rho1_cheb_sweep_c7_mg_vel_c6_stack, rho1_cheb_sweep_c7_mg_vel_c6)
                    rho1_cheb_sweep_c7_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c7_mg_vel_c6 - rho_cheb_sweep_c7_mg_vel_c6)
                    push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_vel_c6)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_19_mg_vel_c6
                        push!(r1_stack, r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6])
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_7_18_mg_vel_c6)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_18_mg_vel_c6
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3]
                        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6])
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
                        push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6])
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
                        push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6])
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_vel_c6)
                    for i_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_19_mg_vel_c6
                        push!(r1_stack, r1[i_residual_set_c2_cheb_sweep_c7_mg_vel_c6])
                        r1[i_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = fy[i_residual_set_c2_cheb_sweep_c7_mg_vel_c6] - r1[i_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_7_17_mg_vel_c6)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_17_mg_vel_c6
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        push!(r1_stack, r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c6])
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = 0.0
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_vel_c6)
                    for i2_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_19_mg_vel_c6
                        push!(e1_stack, e1[i2_cheb_sweep_c7_mg_vel_c6])
                        e1[i2_cheb_sweep_c7_mg_vel_c6] = rho1_cheb_sweep_c7_mg_vel_c6 * rho_cheb_sweep_c7_mg_vel_c6 * e1[i2_cheb_sweep_c7_mg_vel_c6] + (((2.0rho1_cheb_sweep_c7_mg_vel_c6) / delta_cheb_sweep_c7_mg_vel_c6) * r1[i2_cheb_sweep_c7_mg_vel_c6]) / dg1[i2_cheb_sweep_c7_mg_vel_c6]
                        push!(sy_stack, sy[i2_cheb_sweep_c7_mg_vel_c6])
                        sy[i2_cheb_sweep_c7_mg_vel_c6] = sy[i2_cheb_sweep_c7_mg_vel_c6] + e1[i2_cheb_sweep_c7_mg_vel_c6]
                    end
                    push!(rho_cheb_sweep_c7_mg_vel_c6_stack, rho_cheb_sweep_c7_mg_vel_c6)
                    rho_cheb_sweep_c7_mg_vel_c6 = rho1_cheb_sweep_c7_mg_vel_c6
                    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
                    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
                    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
                end
                push!(rho1_cheb_sweep_c7_mg_vel_c6_stack, rho1_cheb_sweep_c7_mg_vel_c6)
                push!(rho_cheb_sweep_c7_mg_vel_c6_stack, rho_cheb_sweep_c7_mg_vel_c6)
                push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
                push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
                push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
                push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
                push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
                push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
            end
            __inl_residual_set_8_11_mg_vel_c6 = 72
            __inl_residual_set_8_12_mg_vel_c6 = 512
            __inl_residual_set_8_13_mg_vel_c6 = 297
            push!(tripcount_stack, __inl_residual_set_8_13_mg_vel_c6)
            for i_helm_apply_c1_residual_set_c8_mg_vel_c6 = 1:__inl_residual_set_8_13_mg_vel_c6
                push!(r1_stack, r1[i_helm_apply_c1_residual_set_c8_mg_vel_c6])
                r1[i_helm_apply_c1_residual_set_c8_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c8_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c8_mg_vel_c6]
            end
            push!(tripcount_stack, __inl_residual_set_8_12_mg_vel_c6)
            for c_helm_apply_c1_residual_set_c8_mg_vel_c6 = 1:__inl_residual_set_8_12_mg_vel_c6
                n1_helm_apply_c1_residual_set_c8_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1]
                n2_helm_apply_c1_residual_set_c8_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2]
                n3_helm_apply_c1_residual_set_c8_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3]
                push!(ux_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c8_mg_vel_c6)
                ux_helm_apply_c1_residual_set_c8_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c8_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c8_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c8_mg_vel_c6]
                push!(uy_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c8_mg_vel_c6)
                uy_helm_apply_c1_residual_set_c8_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c8_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c8_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c8_mg_vel_c6]
                push!(w_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c8_mg_vel_c6)
                w_helm_apply_c1_residual_set_c8_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c8_mg_vel_c6]
                push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c8_mg_vel_c6])
                r1[n1_helm_apply_c1_residual_set_c8_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c8_mg_vel_c6] + w_helm_apply_c1_residual_set_c8_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c8_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c8_mg_vel_c6)
                push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c8_mg_vel_c6])
                r1[n2_helm_apply_c1_residual_set_c8_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c8_mg_vel_c6] + w_helm_apply_c1_residual_set_c8_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c8_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c8_mg_vel_c6)
                push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c8_mg_vel_c6])
                r1[n3_helm_apply_c1_residual_set_c8_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c8_mg_vel_c6] + w_helm_apply_c1_residual_set_c8_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c8_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c8_mg_vel_c6)
            end
            push!(tripcount_stack, __inl_residual_set_8_13_mg_vel_c6)
            for i_residual_set_c8_mg_vel_c6 = 1:__inl_residual_set_8_13_mg_vel_c6
                push!(r1_stack, r1[i_residual_set_c8_mg_vel_c6])
                r1[i_residual_set_c8_mg_vel_c6] = fy[i_residual_set_c8_mg_vel_c6] - r1[i_residual_set_c8_mg_vel_c6]
            end
            push!(tripcount_stack, __inl_residual_set_8_11_mg_vel_c6)
            for k_zero_at_c2_residual_set_c8_mg_vel_c6 = 1:__inl_residual_set_8_11_mg_vel_c6
                v_zero_at_c2_residual_set_c8_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c8_mg_vel_c6]
                push!(r1_stack, r1[v_zero_at_c2_residual_set_c8_mg_vel_c6])
                r1[v_zero_at_c2_residual_set_c8_mg_vel_c6] = 0.0
            end
            __inl_restrict_to_9_3_mg_vel_c6 = 297
            __inl_restrict_to_9_4_mg_vel_c6 = 85
            push!(tripcount_stack, __inl_restrict_to_9_4_mg_vel_c6)
            for j_restrict_to_c9_mg_vel_c6 = 1:__inl_restrict_to_9_4_mg_vel_c6
                f0[j_restrict_to_c9_mg_vel_c6] = 0.0
            end
            push!(tripcount_stack, __inl_restrict_to_9_3_mg_vel_c6)
            for i_restrict_to_c9_mg_vel_c6 = 1:__inl_restrict_to_9_3_mg_vel_c6
                p1_restrict_to_c9_mg_vel_c6 = par1[i_restrict_to_c9_mg_vel_c6, 1]
                p2_restrict_to_c9_mg_vel_c6 = par1[i_restrict_to_c9_mg_vel_c6, 2]
                h_restrict_to_c9_mg_vel_c6 = 0.5 * r1[i_restrict_to_c9_mg_vel_c6]
                f0[p1_restrict_to_c9_mg_vel_c6] = f0[p1_restrict_to_c9_mg_vel_c6] + h_restrict_to_c9_mg_vel_c6
                f0[p2_restrict_to_c9_mg_vel_c6] = f0[p2_restrict_to_c9_mg_vel_c6] + h_restrict_to_c9_mg_vel_c6
            end
            __inl_zero_at_10_3_mg_vel_c6 = 36
            push!(tripcount_stack, __inl_zero_at_10_3_mg_vel_c6)
            for k_zero_at_c10_mg_vel_c6 = 1:__inl_zero_at_10_3_mg_vel_c6
                v_zero_at_c10_mg_vel_c6 = lv0[k_zero_at_c10_mg_vel_c6]
                f0[v_zero_at_c10_mg_vel_c6] = 0.0
            end
            __inl_fill_zero_11_2_mg_vel_c6 = 85
            push!(tripcount_stack, __inl_fill_zero_11_2_mg_vel_c6)
            for i_fill_zero_c11_mg_vel_c6 = 1:__inl_fill_zero_11_2_mg_vel_c6
                push!(u0_stack, u0[i_fill_zero_c11_mg_vel_c6])
                u0[i_fill_zero_c11_mg_vel_c6] = 0.0
            end
            for sb2_mg_vel_c6 = 1:ncs
                push!(__inl_cheb_sweep_12_3_mg_vel_c6_stack, __inl_cheb_sweep_12_3_mg_vel_c6)
                __inl_cheb_sweep_12_3_mg_vel_c6 = lmax[1]
                __inl_cheb_sweep_12_17_mg_vel_c6 = 36
                __inl_cheb_sweep_12_18_mg_vel_c6 = 128
                __inl_cheb_sweep_12_19_mg_vel_c6 = 85
                lmin_cheb_sweep_c12_mg_vel_c6 = __inl_cheb_sweep_12_3_mg_vel_c6 / cratio0
                push!(theta_cheb_sweep_c12_mg_vel_c6_stack, theta_cheb_sweep_c12_mg_vel_c6)
                theta_cheb_sweep_c12_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_12_3_mg_vel_c6 + lmin_cheb_sweep_c12_mg_vel_c6)
                push!(delta_cheb_sweep_c12_mg_vel_c6_stack, delta_cheb_sweep_c12_mg_vel_c6)
                delta_cheb_sweep_c12_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_12_3_mg_vel_c6 - lmin_cheb_sweep_c12_mg_vel_c6)
                push!(sig_cheb_sweep_c12_mg_vel_c6_stack, sig_cheb_sweep_c12_mg_vel_c6)
                sig_cheb_sweep_c12_mg_vel_c6 = theta_cheb_sweep_c12_mg_vel_c6 / delta_cheb_sweep_c12_mg_vel_c6
                rho_cheb_sweep_c12_mg_vel_c6 = 1.0 / sig_cheb_sweep_c12_mg_vel_c6
                push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_vel_c6)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_19_mg_vel_c6
                    push!(r0_stack, r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6])
                    r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = a_v * m0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] * u0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                end
                push!(tripcount_stack, __inl_cheb_sweep_12_18_mg_vel_c6)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_18_mg_vel_c6
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3]
                    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = b_v * area0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    push!(r0_stack, r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6])
                    r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
                    push!(r0_stack, r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6])
                    r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
                    push!(r0_stack, r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6])
                    r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
                end
                push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_vel_c6)
                for i_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_19_mg_vel_c6
                    push!(r0_stack, r0[i_residual_set_c1_cheb_sweep_c12_mg_vel_c6])
                    r0[i_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = f0[i_residual_set_c1_cheb_sweep_c12_mg_vel_c6] - r0[i_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                end
                push!(tripcount_stack, __inl_cheb_sweep_12_17_mg_vel_c6)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_17_mg_vel_c6
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = lv0[k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    push!(r0_stack, r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c6])
                    r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = 0.0
                end
                push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_vel_c6)
                for i_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_19_mg_vel_c6
                    push!(e0_stack, e0[i_cheb_sweep_c12_mg_vel_c6])
                    e0[i_cheb_sweep_c12_mg_vel_c6] = r0[i_cheb_sweep_c12_mg_vel_c6] / (dg0[i_cheb_sweep_c12_mg_vel_c6] * theta_cheb_sweep_c12_mg_vel_c6)
                    push!(u0_stack, u0[i_cheb_sweep_c12_mg_vel_c6])
                    u0[i_cheb_sweep_c12_mg_vel_c6] = u0[i_cheb_sweep_c12_mg_vel_c6] + e0[i_cheb_sweep_c12_mg_vel_c6]
                end
                for j_cheb_sweep_c12_mg_vel_c6 = 2:cdeg0
                    push!(rho1_cheb_sweep_c12_mg_vel_c6_stack, rho1_cheb_sweep_c12_mg_vel_c6)
                    rho1_cheb_sweep_c12_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c12_mg_vel_c6 - rho_cheb_sweep_c12_mg_vel_c6)
                    push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_vel_c6)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_19_mg_vel_c6
                        push!(r0_stack, r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6])
                        r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = a_v * m0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] * u0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_12_18_mg_vel_c6)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_18_mg_vel_c6
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3]
                        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = b_v * area0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        push!(r0_stack, r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6])
                        r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
                        push!(r0_stack, r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6])
                        r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
                        push!(r0_stack, r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6])
                        r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_vel_c6)
                    for i_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_19_mg_vel_c6
                        push!(r0_stack, r0[i_residual_set_c2_cheb_sweep_c12_mg_vel_c6])
                        r0[i_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = f0[i_residual_set_c2_cheb_sweep_c12_mg_vel_c6] - r0[i_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_12_17_mg_vel_c6)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_17_mg_vel_c6
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = lv0[k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        push!(r0_stack, r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c6])
                        r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = 0.0
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_vel_c6)
                    for i2_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_19_mg_vel_c6
                        push!(e0_stack, e0[i2_cheb_sweep_c12_mg_vel_c6])
                        e0[i2_cheb_sweep_c12_mg_vel_c6] = rho1_cheb_sweep_c12_mg_vel_c6 * rho_cheb_sweep_c12_mg_vel_c6 * e0[i2_cheb_sweep_c12_mg_vel_c6] + (((2.0rho1_cheb_sweep_c12_mg_vel_c6) / delta_cheb_sweep_c12_mg_vel_c6) * r0[i2_cheb_sweep_c12_mg_vel_c6]) / dg0[i2_cheb_sweep_c12_mg_vel_c6]
                        push!(u0_stack, u0[i2_cheb_sweep_c12_mg_vel_c6])
                        u0[i2_cheb_sweep_c12_mg_vel_c6] = u0[i2_cheb_sweep_c12_mg_vel_c6] + e0[i2_cheb_sweep_c12_mg_vel_c6]
                    end
                    push!(rho_cheb_sweep_c12_mg_vel_c6_stack, rho_cheb_sweep_c12_mg_vel_c6)
                    rho_cheb_sweep_c12_mg_vel_c6 = rho1_cheb_sweep_c12_mg_vel_c6
                    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
                    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
                    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
                end
                push!(rho1_cheb_sweep_c12_mg_vel_c6_stack, rho1_cheb_sweep_c12_mg_vel_c6)
                push!(rho_cheb_sweep_c12_mg_vel_c6_stack, rho_cheb_sweep_c12_mg_vel_c6)
                push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
                push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
                push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
                push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
                push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
                push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
            end
            __inl_prolong_set_13_3_mg_vel_c6 = 297
            push!(tripcount_stack, __inl_prolong_set_13_3_mg_vel_c6)
            for i_prolong_set_c13_mg_vel_c6 = 1:__inl_prolong_set_13_3_mg_vel_c6
                p1_prolong_set_c13_mg_vel_c6 = par1[i_prolong_set_c13_mg_vel_c6, 1]
                p2_prolong_set_c13_mg_vel_c6 = par1[i_prolong_set_c13_mg_vel_c6, 2]
                push!(e1_stack, e1[i_prolong_set_c13_mg_vel_c6])
                e1[i_prolong_set_c13_mg_vel_c6] = 0.5 * (u0[p1_prolong_set_c13_mg_vel_c6] + u0[p2_prolong_set_c13_mg_vel_c6])
            end
            __inl_zero_at_14_3_mg_vel_c6 = 72
            push!(tripcount_stack, __inl_zero_at_14_3_mg_vel_c6)
            for k_zero_at_c14_mg_vel_c6 = 1:__inl_zero_at_14_3_mg_vel_c6
                v_zero_at_c14_mg_vel_c6 = lv1[k_zero_at_c14_mg_vel_c6]
                push!(e1_stack, e1[v_zero_at_c14_mg_vel_c6])
                e1[v_zero_at_c14_mg_vel_c6] = 0.0
            end
            __inl_add_to_15_3_mg_vel_c6 = 297
            push!(tripcount_stack, __inl_add_to_15_3_mg_vel_c6)
            for i_add_to_c15_mg_vel_c6 = 1:__inl_add_to_15_3_mg_vel_c6
                push!(sy_stack, sy[i_add_to_c15_mg_vel_c6])
                sy[i_add_to_c15_mg_vel_c6] = sy[i_add_to_c15_mg_vel_c6] + e1[i_add_to_c15_mg_vel_c6]
            end
            for sc3_mg_vel_c6 = 1:nu2
                push!(__inl_cheb_sweep_16_3_mg_vel_c6_stack, __inl_cheb_sweep_16_3_mg_vel_c6)
                __inl_cheb_sweep_16_3_mg_vel_c6 = lmax[2]
                __inl_cheb_sweep_16_17_mg_vel_c6 = 72
                __inl_cheb_sweep_16_18_mg_vel_c6 = 512
                __inl_cheb_sweep_16_19_mg_vel_c6 = 297
                lmin_cheb_sweep_c16_mg_vel_c6 = __inl_cheb_sweep_16_3_mg_vel_c6 / cratio
                push!(theta_cheb_sweep_c16_mg_vel_c6_stack, theta_cheb_sweep_c16_mg_vel_c6)
                theta_cheb_sweep_c16_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_16_3_mg_vel_c6 + lmin_cheb_sweep_c16_mg_vel_c6)
                push!(delta_cheb_sweep_c16_mg_vel_c6_stack, delta_cheb_sweep_c16_mg_vel_c6)
                delta_cheb_sweep_c16_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_16_3_mg_vel_c6 - lmin_cheb_sweep_c16_mg_vel_c6)
                push!(sig_cheb_sweep_c16_mg_vel_c6_stack, sig_cheb_sweep_c16_mg_vel_c6)
                sig_cheb_sweep_c16_mg_vel_c6 = theta_cheb_sweep_c16_mg_vel_c6 / delta_cheb_sweep_c16_mg_vel_c6
                rho_cheb_sweep_c16_mg_vel_c6 = 1.0 / sig_cheb_sweep_c16_mg_vel_c6
                push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_vel_c6)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_19_mg_vel_c6
                    push!(r1_stack, r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6])
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                end
                push!(tripcount_stack, __inl_cheb_sweep_16_18_mg_vel_c6)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_18_mg_vel_c6
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3]
                    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6])
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
                    push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6])
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
                    push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6])
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
                end
                push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_vel_c6)
                for i_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_19_mg_vel_c6
                    push!(r1_stack, r1[i_residual_set_c1_cheb_sweep_c16_mg_vel_c6])
                    r1[i_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = fy[i_residual_set_c1_cheb_sweep_c16_mg_vel_c6] - r1[i_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                end
                push!(tripcount_stack, __inl_cheb_sweep_16_17_mg_vel_c6)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_17_mg_vel_c6
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    push!(r1_stack, r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c6])
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = 0.0
                end
                push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_vel_c6)
                for i_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_19_mg_vel_c6
                    push!(e1_stack, e1[i_cheb_sweep_c16_mg_vel_c6])
                    e1[i_cheb_sweep_c16_mg_vel_c6] = r1[i_cheb_sweep_c16_mg_vel_c6] / (dg1[i_cheb_sweep_c16_mg_vel_c6] * theta_cheb_sweep_c16_mg_vel_c6)
                    push!(sy_stack, sy[i_cheb_sweep_c16_mg_vel_c6])
                    sy[i_cheb_sweep_c16_mg_vel_c6] = sy[i_cheb_sweep_c16_mg_vel_c6] + e1[i_cheb_sweep_c16_mg_vel_c6]
                end
                for j_cheb_sweep_c16_mg_vel_c6 = 2:cdeg
                    push!(rho1_cheb_sweep_c16_mg_vel_c6_stack, rho1_cheb_sweep_c16_mg_vel_c6)
                    rho1_cheb_sweep_c16_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c16_mg_vel_c6 - rho_cheb_sweep_c16_mg_vel_c6)
                    push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_vel_c6)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_19_mg_vel_c6
                        push!(r1_stack, r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6])
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_16_18_mg_vel_c6)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_18_mg_vel_c6
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3]
                        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6])
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
                        push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6])
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
                        push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6])
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_vel_c6)
                    for i_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_19_mg_vel_c6
                        push!(r1_stack, r1[i_residual_set_c2_cheb_sweep_c16_mg_vel_c6])
                        r1[i_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = fy[i_residual_set_c2_cheb_sweep_c16_mg_vel_c6] - r1[i_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_16_17_mg_vel_c6)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_17_mg_vel_c6
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        push!(r1_stack, r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c6])
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = 0.0
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_vel_c6)
                    for i2_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_19_mg_vel_c6
                        push!(e1_stack, e1[i2_cheb_sweep_c16_mg_vel_c6])
                        e1[i2_cheb_sweep_c16_mg_vel_c6] = rho1_cheb_sweep_c16_mg_vel_c6 * rho_cheb_sweep_c16_mg_vel_c6 * e1[i2_cheb_sweep_c16_mg_vel_c6] + (((2.0rho1_cheb_sweep_c16_mg_vel_c6) / delta_cheb_sweep_c16_mg_vel_c6) * r1[i2_cheb_sweep_c16_mg_vel_c6]) / dg1[i2_cheb_sweep_c16_mg_vel_c6]
                        push!(sy_stack, sy[i2_cheb_sweep_c16_mg_vel_c6])
                        sy[i2_cheb_sweep_c16_mg_vel_c6] = sy[i2_cheb_sweep_c16_mg_vel_c6] + e1[i2_cheb_sweep_c16_mg_vel_c6]
                    end
                    push!(rho_cheb_sweep_c16_mg_vel_c6_stack, rho_cheb_sweep_c16_mg_vel_c6)
                    rho_cheb_sweep_c16_mg_vel_c6 = rho1_cheb_sweep_c16_mg_vel_c6
                    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
                    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
                    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
                end
                push!(rho1_cheb_sweep_c16_mg_vel_c6_stack, rho1_cheb_sweep_c16_mg_vel_c6)
                push!(rho_cheb_sweep_c16_mg_vel_c6_stack, rho_cheb_sweep_c16_mg_vel_c6)
                push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
                push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
                push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
                push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
                push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
                push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
            end
            __inl_residual_set_17_11_mg_vel_c6 = 72
            __inl_residual_set_17_12_mg_vel_c6 = 512
            __inl_residual_set_17_13_mg_vel_c6 = 297
            push!(tripcount_stack, __inl_residual_set_17_13_mg_vel_c6)
            for i_helm_apply_c1_residual_set_c17_mg_vel_c6 = 1:__inl_residual_set_17_13_mg_vel_c6
                push!(r1_stack, r1[i_helm_apply_c1_residual_set_c17_mg_vel_c6])
                r1[i_helm_apply_c1_residual_set_c17_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c17_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c17_mg_vel_c6]
            end
            push!(tripcount_stack, __inl_residual_set_17_12_mg_vel_c6)
            for c_helm_apply_c1_residual_set_c17_mg_vel_c6 = 1:__inl_residual_set_17_12_mg_vel_c6
                n1_helm_apply_c1_residual_set_c17_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1]
                n2_helm_apply_c1_residual_set_c17_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2]
                n3_helm_apply_c1_residual_set_c17_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3]
                push!(ux_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c17_mg_vel_c6)
                ux_helm_apply_c1_residual_set_c17_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c17_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c17_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c17_mg_vel_c6]
                push!(uy_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c17_mg_vel_c6)
                uy_helm_apply_c1_residual_set_c17_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c17_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c17_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c17_mg_vel_c6]
                push!(w_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c17_mg_vel_c6)
                w_helm_apply_c1_residual_set_c17_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c17_mg_vel_c6]
                push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c17_mg_vel_c6])
                r1[n1_helm_apply_c1_residual_set_c17_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c17_mg_vel_c6] + w_helm_apply_c1_residual_set_c17_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c17_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c17_mg_vel_c6)
                push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c17_mg_vel_c6])
                r1[n2_helm_apply_c1_residual_set_c17_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c17_mg_vel_c6] + w_helm_apply_c1_residual_set_c17_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c17_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c17_mg_vel_c6)
                push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c17_mg_vel_c6])
                r1[n3_helm_apply_c1_residual_set_c17_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c17_mg_vel_c6] + w_helm_apply_c1_residual_set_c17_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c17_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c17_mg_vel_c6)
            end
            push!(tripcount_stack, __inl_residual_set_17_13_mg_vel_c6)
            for i_residual_set_c17_mg_vel_c6 = 1:__inl_residual_set_17_13_mg_vel_c6
                push!(r1_stack, r1[i_residual_set_c17_mg_vel_c6])
                r1[i_residual_set_c17_mg_vel_c6] = fy[i_residual_set_c17_mg_vel_c6] - r1[i_residual_set_c17_mg_vel_c6]
            end
            push!(tripcount_stack, __inl_residual_set_17_11_mg_vel_c6)
            for k_zero_at_c2_residual_set_c17_mg_vel_c6 = 1:__inl_residual_set_17_11_mg_vel_c6
                v_zero_at_c2_residual_set_c17_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c17_mg_vel_c6]
                push!(r1_stack, r1[v_zero_at_c2_residual_set_c17_mg_vel_c6])
                r1[v_zero_at_c2_residual_set_c17_mg_vel_c6] = 0.0
            end
            __inl_sqnorm_set_18_2_mg_vel_c6 = 297
            rnv[1] = 0.0
            push!(tripcount_stack, __inl_sqnorm_set_18_2_mg_vel_c6)
            for i_sqnorm_set_c18_mg_vel_c6 = 1:__inl_sqnorm_set_18_2_mg_vel_c6
                __cse_14 = r1[i_sqnorm_set_c18_mg_vel_c6]
                rnv[1] = rnv[1] + __cse_14 * __cse_14
            end
            rn_mg_vel_c6 = rnv[1]
            nity[1] = nity[1] + 1.0
            push!(__inl_cheb_sweep_12_3_mg_vel_c6_stack, __inl_cheb_sweep_12_3_mg_vel_c6)
            push!(__inl_cheb_sweep_16_3_mg_vel_c6_stack, __inl_cheb_sweep_16_3_mg_vel_c6)
            push!(__inl_cheb_sweep_7_3_mg_vel_c6_stack, __inl_cheb_sweep_7_3_mg_vel_c6)
            push!(delta_cheb_sweep_c12_mg_vel_c6_stack, delta_cheb_sweep_c12_mg_vel_c6)
            push!(delta_cheb_sweep_c16_mg_vel_c6_stack, delta_cheb_sweep_c16_mg_vel_c6)
            push!(delta_cheb_sweep_c7_mg_vel_c6_stack, delta_cheb_sweep_c7_mg_vel_c6)
            push!(rho1_cheb_sweep_c12_mg_vel_c6_stack, rho1_cheb_sweep_c12_mg_vel_c6)
            push!(rho1_cheb_sweep_c16_mg_vel_c6_stack, rho1_cheb_sweep_c16_mg_vel_c6)
            push!(rho1_cheb_sweep_c7_mg_vel_c6_stack, rho1_cheb_sweep_c7_mg_vel_c6)
            push!(sig_cheb_sweep_c12_mg_vel_c6_stack, sig_cheb_sweep_c12_mg_vel_c6)
            push!(sig_cheb_sweep_c16_mg_vel_c6_stack, sig_cheb_sweep_c16_mg_vel_c6)
            push!(sig_cheb_sweep_c7_mg_vel_c6_stack, sig_cheb_sweep_c7_mg_vel_c6)
            push!(theta_cheb_sweep_c12_mg_vel_c6_stack, theta_cheb_sweep_c12_mg_vel_c6)
            push!(theta_cheb_sweep_c16_mg_vel_c6_stack, theta_cheb_sweep_c16_mg_vel_c6)
            push!(theta_cheb_sweep_c7_mg_vel_c6_stack, theta_cheb_sweep_c7_mg_vel_c6)
            push!(ux_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c17_mg_vel_c6)
            push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
            push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
            push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
            push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
            push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
            push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
            push!(ux_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c8_mg_vel_c6)
            push!(uy_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c17_mg_vel_c6)
            push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
            push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
            push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
            push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
            push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
            push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
            push!(uy_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c8_mg_vel_c6)
            push!(w_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c17_mg_vel_c6)
            push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
            push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
            push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
            push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
            push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
            push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
            push!(w_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c8_mg_vel_c6)
            push!(branch_stack, 1)
        else
            push!(branch_stack, 0)
        end
        push!(__inl_cheb_sweep_12_3_mg_vel_c6_stack, __inl_cheb_sweep_12_3_mg_vel_c6)
        push!(__inl_cheb_sweep_16_3_mg_vel_c6_stack, __inl_cheb_sweep_16_3_mg_vel_c6)
        push!(__inl_cheb_sweep_7_3_mg_vel_c6_stack, __inl_cheb_sweep_7_3_mg_vel_c6)
        push!(delta_cheb_sweep_c12_mg_vel_c6_stack, delta_cheb_sweep_c12_mg_vel_c6)
        push!(delta_cheb_sweep_c16_mg_vel_c6_stack, delta_cheb_sweep_c16_mg_vel_c6)
        push!(delta_cheb_sweep_c7_mg_vel_c6_stack, delta_cheb_sweep_c7_mg_vel_c6)
        push!(rho1_cheb_sweep_c12_mg_vel_c6_stack, rho1_cheb_sweep_c12_mg_vel_c6)
        push!(rho1_cheb_sweep_c16_mg_vel_c6_stack, rho1_cheb_sweep_c16_mg_vel_c6)
        push!(rho1_cheb_sweep_c7_mg_vel_c6_stack, rho1_cheb_sweep_c7_mg_vel_c6)
        push!(rn_mg_vel_c6_stack, rn_mg_vel_c6)
        push!(sig_cheb_sweep_c12_mg_vel_c6_stack, sig_cheb_sweep_c12_mg_vel_c6)
        push!(sig_cheb_sweep_c16_mg_vel_c6_stack, sig_cheb_sweep_c16_mg_vel_c6)
        push!(sig_cheb_sweep_c7_mg_vel_c6_stack, sig_cheb_sweep_c7_mg_vel_c6)
        push!(theta_cheb_sweep_c12_mg_vel_c6_stack, theta_cheb_sweep_c12_mg_vel_c6)
        push!(theta_cheb_sweep_c16_mg_vel_c6_stack, theta_cheb_sweep_c16_mg_vel_c6)
        push!(theta_cheb_sweep_c7_mg_vel_c6_stack, theta_cheb_sweep_c7_mg_vel_c6)
        push!(ux_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c17_mg_vel_c6)
        push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
        push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
        push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
        push!(ux_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c8_mg_vel_c6)
        push!(uy_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c17_mg_vel_c6)
        push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
        push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
        push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
        push!(uy_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c8_mg_vel_c6)
        push!(w_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c17_mg_vel_c6)
        push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
        push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
        push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
        push!(w_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c8_mg_vel_c6)
    end
    __inl_div_apply_7_7 = 512
    __inl_div_apply_7_8 = 297
    for i_div_apply_c7 = 1:__inl_div_apply_7_8
        dv[i_div_apply_c7] = 0.0
    end
    for c_div_apply_c7 = 1:__inl_div_apply_7_7
        n1_div_apply_c7 = c2v1[c_div_apply_c7, 1]
        n2_div_apply_c7 = c2v1[c_div_apply_c7, 2]
        n3_div_apply_c7 = c2v1[c_div_apply_c7, 3]
        push!(w_div_apply_c7_stack, w_div_apply_c7)
        w_div_apply_c7 = area1[c_div_apply_c7] / 3.0
        push!(d_div_apply_c7_stack, d_div_apply_c7)
        d_div_apply_c7 = gx1[c_div_apply_c7, 1] * sx[n1_div_apply_c7] + gx1[c_div_apply_c7, 2] * sx[n2_div_apply_c7] + gx1[c_div_apply_c7, 3] * sx[n3_div_apply_c7] + gy1[c_div_apply_c7, 1] * sy[n1_div_apply_c7] + gy1[c_div_apply_c7, 2] * sy[n2_div_apply_c7] + gy1[c_div_apply_c7, 3] * sy[n3_div_apply_c7]
        __cse_15 = w_div_apply_c7 * d_div_apply_c7
        dv[n1_div_apply_c7] = dv[n1_div_apply_c7] + __cse_15
        dv[n2_div_apply_c7] = dv[n2_div_apply_c7] + __cse_15
        dv[n3_div_apply_c7] = dv[n3_div_apply_c7] + __cse_15
    end
    for i3 = 1:297
        fp[i3] = (-bd0 / dt) * dv[i3]
        phi[i3] = 0.0
    end
    __inl_mg_prs_8_1 = 0.0
    __inl_mg_prs_8_2 = 1.0
    __inl_diag_set_1_5_mg_prs_c8 = 85
    for i_diag_set_c1_mg_prs_c8 = 1:__inl_diag_set_1_5_mg_prs_c8
        push!(dg0_stack, dg0[i_diag_set_c1_mg_prs_c8])
        dg0[i_diag_set_c1_mg_prs_c8] = __inl_mg_prs_8_1 * m0[i_diag_set_c1_mg_prs_c8] + __inl_mg_prs_8_2 * kd0[i_diag_set_c1_mg_prs_c8]
    end
    __inl_diag_set_2_5_mg_prs_c8 = 297
    for i_diag_set_c2_mg_prs_c8 = 1:__inl_diag_set_2_5_mg_prs_c8
        push!(dg1_stack, dg1[i_diag_set_c2_mg_prs_c8])
        dg1[i_diag_set_c2_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_diag_set_c2_mg_prs_c8] + __inl_mg_prs_8_2 * kd1[i_diag_set_c2_mg_prs_c8]
    end
    __inl_zero_at_3_3_mg_prs_c8 = 8
    for k_zero_at_c3_mg_prs_c8 = 1:__inl_zero_at_3_3_mg_prs_c8
        v_zero_at_c3_mg_prs_c8 = lp1[k_zero_at_c3_mg_prs_c8]
        fp[v_zero_at_c3_mg_prs_c8] = 0.0
    end
    __inl_sqnorm_set_4_2_mg_prs_c8 = 297
    rnv[1] = 0.0
    for i_sqnorm_set_c4_mg_prs_c8 = 1:__inl_sqnorm_set_4_2_mg_prs_c8
        __cse_16 = fp[i_sqnorm_set_c4_mg_prs_c8]
        rnv[1] = rnv[1] + __cse_16 * __cse_16
    end
    tolsq_mg_prs_c8 = rtol * rtol * rnv[1] + atol * atol
    __inl_residual_set_5_11_mg_prs_c8 = 8
    __inl_residual_set_5_12_mg_prs_c8 = 512
    __inl_residual_set_5_13_mg_prs_c8 = 297
    for i_helm_apply_c1_residual_set_c5_mg_prs_c8 = 1:__inl_residual_set_5_13_mg_prs_c8
        push!(r1_stack, r1[i_helm_apply_c1_residual_set_c5_mg_prs_c8])
        r1[i_helm_apply_c1_residual_set_c5_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c5_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c5_mg_prs_c8]
    end
    for c_helm_apply_c1_residual_set_c5_mg_prs_c8 = 1:__inl_residual_set_5_12_mg_prs_c8
        n1_helm_apply_c1_residual_set_c5_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1]
        n2_helm_apply_c1_residual_set_c5_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2]
        n3_helm_apply_c1_residual_set_c5_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3]
        push!(ux_helm_apply_c1_residual_set_c5_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c5_mg_prs_c8)
        ux_helm_apply_c1_residual_set_c5_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c5_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c5_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c5_mg_prs_c8]
        push!(uy_helm_apply_c1_residual_set_c5_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c5_mg_prs_c8)
        uy_helm_apply_c1_residual_set_c5_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c5_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c5_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c5_mg_prs_c8]
        push!(w_helm_apply_c1_residual_set_c5_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c5_mg_prs_c8)
        w_helm_apply_c1_residual_set_c5_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c5_mg_prs_c8]
        push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c5_mg_prs_c8])
        r1[n1_helm_apply_c1_residual_set_c5_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c5_mg_prs_c8] + w_helm_apply_c1_residual_set_c5_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c5_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c5_mg_prs_c8)
        push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c5_mg_prs_c8])
        r1[n2_helm_apply_c1_residual_set_c5_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c5_mg_prs_c8] + w_helm_apply_c1_residual_set_c5_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c5_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c5_mg_prs_c8)
        push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c5_mg_prs_c8])
        r1[n3_helm_apply_c1_residual_set_c5_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c5_mg_prs_c8] + w_helm_apply_c1_residual_set_c5_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c5_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c5_mg_prs_c8)
    end
    for i_residual_set_c5_mg_prs_c8 = 1:__inl_residual_set_5_13_mg_prs_c8
        push!(r1_stack, r1[i_residual_set_c5_mg_prs_c8])
        r1[i_residual_set_c5_mg_prs_c8] = fp[i_residual_set_c5_mg_prs_c8] - r1[i_residual_set_c5_mg_prs_c8]
    end
    for k_zero_at_c2_residual_set_c5_mg_prs_c8 = 1:__inl_residual_set_5_11_mg_prs_c8
        v_zero_at_c2_residual_set_c5_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c5_mg_prs_c8]
        push!(r1_stack, r1[v_zero_at_c2_residual_set_c5_mg_prs_c8])
        r1[v_zero_at_c2_residual_set_c5_mg_prs_c8] = 0.0
    end
    __inl_sqnorm_set_6_2_mg_prs_c8 = 297
    rnv[1] = 0.0
    for i_sqnorm_set_c6_mg_prs_c8 = 1:__inl_sqnorm_set_6_2_mg_prs_c8
        __cse_17 = r1[i_sqnorm_set_c6_mg_prs_c8]
        rnv[1] = rnv[1] + __cse_17 * __cse_17
    end
    rn_mg_prs_c8 = rnv[1]
    nitp[1] = 0.0
    for kk_mg_prs_c8 = 1:maxit
        if rn_mg_prs_c8 > tolsq_mg_prs_c8
            for sa1_mg_prs_c8 = 1:nu1
                push!(__inl_cheb_sweep_7_3_mg_prs_c8_stack, __inl_cheb_sweep_7_3_mg_prs_c8)
                __inl_cheb_sweep_7_3_mg_prs_c8 = lmax[2]
                __inl_cheb_sweep_7_17_mg_prs_c8 = 8
                __inl_cheb_sweep_7_18_mg_prs_c8 = 512
                __inl_cheb_sweep_7_19_mg_prs_c8 = 297
                lmin_cheb_sweep_c7_mg_prs_c8 = __inl_cheb_sweep_7_3_mg_prs_c8 / cratio
                push!(theta_cheb_sweep_c7_mg_prs_c8_stack, theta_cheb_sweep_c7_mg_prs_c8)
                theta_cheb_sweep_c7_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_7_3_mg_prs_c8 + lmin_cheb_sweep_c7_mg_prs_c8)
                push!(delta_cheb_sweep_c7_mg_prs_c8_stack, delta_cheb_sweep_c7_mg_prs_c8)
                delta_cheb_sweep_c7_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_7_3_mg_prs_c8 - lmin_cheb_sweep_c7_mg_prs_c8)
                push!(sig_cheb_sweep_c7_mg_prs_c8_stack, sig_cheb_sweep_c7_mg_prs_c8)
                sig_cheb_sweep_c7_mg_prs_c8 = theta_cheb_sweep_c7_mg_prs_c8 / delta_cheb_sweep_c7_mg_prs_c8
                rho_cheb_sweep_c7_mg_prs_c8 = 1.0 / sig_cheb_sweep_c7_mg_prs_c8
                push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_prs_c8)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_19_mg_prs_c8
                    push!(r1_stack, r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8])
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                end
                push!(tripcount_stack, __inl_cheb_sweep_7_18_mg_prs_c8)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_18_mg_prs_c8
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3]
                    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                    push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8])
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
                    push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8])
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
                    push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8])
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
                end
                push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_prs_c8)
                for i_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_19_mg_prs_c8
                    push!(r1_stack, r1[i_residual_set_c1_cheb_sweep_c7_mg_prs_c8])
                    r1[i_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = fp[i_residual_set_c1_cheb_sweep_c7_mg_prs_c8] - r1[i_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                end
                push!(tripcount_stack, __inl_cheb_sweep_7_17_mg_prs_c8)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_17_mg_prs_c8
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                    push!(r1_stack, r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_prs_c8])
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = 0.0
                end
                push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_prs_c8)
                for i_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_19_mg_prs_c8
                    push!(e1_stack, e1[i_cheb_sweep_c7_mg_prs_c8])
                    e1[i_cheb_sweep_c7_mg_prs_c8] = r1[i_cheb_sweep_c7_mg_prs_c8] / (dg1[i_cheb_sweep_c7_mg_prs_c8] * theta_cheb_sweep_c7_mg_prs_c8)
                    push!(phi_stack, phi[i_cheb_sweep_c7_mg_prs_c8])
                    phi[i_cheb_sweep_c7_mg_prs_c8] = phi[i_cheb_sweep_c7_mg_prs_c8] + e1[i_cheb_sweep_c7_mg_prs_c8]
                end
                for j_cheb_sweep_c7_mg_prs_c8 = 2:cdeg
                    push!(rho1_cheb_sweep_c7_mg_prs_c8_stack, rho1_cheb_sweep_c7_mg_prs_c8)
                    rho1_cheb_sweep_c7_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c7_mg_prs_c8 - rho_cheb_sweep_c7_mg_prs_c8)
                    push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_prs_c8)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_19_mg_prs_c8
                        push!(r1_stack, r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8])
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_7_18_mg_prs_c8)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_18_mg_prs_c8
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3]
                        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                        push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8])
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
                        push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8])
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
                        push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8])
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_prs_c8)
                    for i_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_19_mg_prs_c8
                        push!(r1_stack, r1[i_residual_set_c2_cheb_sweep_c7_mg_prs_c8])
                        r1[i_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = fp[i_residual_set_c2_cheb_sweep_c7_mg_prs_c8] - r1[i_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_7_17_mg_prs_c8)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_17_mg_prs_c8
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                        push!(r1_stack, r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_prs_c8])
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = 0.0
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_7_19_mg_prs_c8)
                    for i2_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_19_mg_prs_c8
                        push!(e1_stack, e1[i2_cheb_sweep_c7_mg_prs_c8])
                        e1[i2_cheb_sweep_c7_mg_prs_c8] = rho1_cheb_sweep_c7_mg_prs_c8 * rho_cheb_sweep_c7_mg_prs_c8 * e1[i2_cheb_sweep_c7_mg_prs_c8] + (((2.0rho1_cheb_sweep_c7_mg_prs_c8) / delta_cheb_sweep_c7_mg_prs_c8) * r1[i2_cheb_sweep_c7_mg_prs_c8]) / dg1[i2_cheb_sweep_c7_mg_prs_c8]
                        push!(phi_stack, phi[i2_cheb_sweep_c7_mg_prs_c8])
                        phi[i2_cheb_sweep_c7_mg_prs_c8] = phi[i2_cheb_sweep_c7_mg_prs_c8] + e1[i2_cheb_sweep_c7_mg_prs_c8]
                    end
                    push!(rho_cheb_sweep_c7_mg_prs_c8_stack, rho_cheb_sweep_c7_mg_prs_c8)
                    rho_cheb_sweep_c7_mg_prs_c8 = rho1_cheb_sweep_c7_mg_prs_c8
                    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
                    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
                    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
                end
                push!(rho1_cheb_sweep_c7_mg_prs_c8_stack, rho1_cheb_sweep_c7_mg_prs_c8)
                push!(rho_cheb_sweep_c7_mg_prs_c8_stack, rho_cheb_sweep_c7_mg_prs_c8)
                push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
                push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
                push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
                push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
                push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
                push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
            end
            __inl_residual_set_8_11_mg_prs_c8 = 8
            __inl_residual_set_8_12_mg_prs_c8 = 512
            __inl_residual_set_8_13_mg_prs_c8 = 297
            push!(tripcount_stack, __inl_residual_set_8_13_mg_prs_c8)
            for i_helm_apply_c1_residual_set_c8_mg_prs_c8 = 1:__inl_residual_set_8_13_mg_prs_c8
                push!(r1_stack, r1[i_helm_apply_c1_residual_set_c8_mg_prs_c8])
                r1[i_helm_apply_c1_residual_set_c8_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c8_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c8_mg_prs_c8]
            end
            push!(tripcount_stack, __inl_residual_set_8_12_mg_prs_c8)
            for c_helm_apply_c1_residual_set_c8_mg_prs_c8 = 1:__inl_residual_set_8_12_mg_prs_c8
                n1_helm_apply_c1_residual_set_c8_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1]
                n2_helm_apply_c1_residual_set_c8_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2]
                n3_helm_apply_c1_residual_set_c8_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3]
                push!(ux_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c8_mg_prs_c8)
                ux_helm_apply_c1_residual_set_c8_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c8_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c8_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c8_mg_prs_c8]
                push!(uy_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c8_mg_prs_c8)
                uy_helm_apply_c1_residual_set_c8_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c8_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c8_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c8_mg_prs_c8]
                push!(w_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c8_mg_prs_c8)
                w_helm_apply_c1_residual_set_c8_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c8_mg_prs_c8]
                push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c8_mg_prs_c8])
                r1[n1_helm_apply_c1_residual_set_c8_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c8_mg_prs_c8] + w_helm_apply_c1_residual_set_c8_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c8_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c8_mg_prs_c8)
                push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c8_mg_prs_c8])
                r1[n2_helm_apply_c1_residual_set_c8_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c8_mg_prs_c8] + w_helm_apply_c1_residual_set_c8_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c8_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c8_mg_prs_c8)
                push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c8_mg_prs_c8])
                r1[n3_helm_apply_c1_residual_set_c8_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c8_mg_prs_c8] + w_helm_apply_c1_residual_set_c8_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c8_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c8_mg_prs_c8)
            end
            push!(tripcount_stack, __inl_residual_set_8_13_mg_prs_c8)
            for i_residual_set_c8_mg_prs_c8 = 1:__inl_residual_set_8_13_mg_prs_c8
                push!(r1_stack, r1[i_residual_set_c8_mg_prs_c8])
                r1[i_residual_set_c8_mg_prs_c8] = fp[i_residual_set_c8_mg_prs_c8] - r1[i_residual_set_c8_mg_prs_c8]
            end
            push!(tripcount_stack, __inl_residual_set_8_11_mg_prs_c8)
            for k_zero_at_c2_residual_set_c8_mg_prs_c8 = 1:__inl_residual_set_8_11_mg_prs_c8
                v_zero_at_c2_residual_set_c8_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c8_mg_prs_c8]
                push!(r1_stack, r1[v_zero_at_c2_residual_set_c8_mg_prs_c8])
                r1[v_zero_at_c2_residual_set_c8_mg_prs_c8] = 0.0
            end
            __inl_restrict_to_9_3_mg_prs_c8 = 297
            __inl_restrict_to_9_4_mg_prs_c8 = 85
            push!(tripcount_stack, __inl_restrict_to_9_4_mg_prs_c8)
            for j_restrict_to_c9_mg_prs_c8 = 1:__inl_restrict_to_9_4_mg_prs_c8
                f0[j_restrict_to_c9_mg_prs_c8] = 0.0
            end
            push!(tripcount_stack, __inl_restrict_to_9_3_mg_prs_c8)
            for i_restrict_to_c9_mg_prs_c8 = 1:__inl_restrict_to_9_3_mg_prs_c8
                p1_restrict_to_c9_mg_prs_c8 = par1[i_restrict_to_c9_mg_prs_c8, 1]
                p2_restrict_to_c9_mg_prs_c8 = par1[i_restrict_to_c9_mg_prs_c8, 2]
                h_restrict_to_c9_mg_prs_c8 = 0.5 * r1[i_restrict_to_c9_mg_prs_c8]
                f0[p1_restrict_to_c9_mg_prs_c8] = f0[p1_restrict_to_c9_mg_prs_c8] + h_restrict_to_c9_mg_prs_c8
                f0[p2_restrict_to_c9_mg_prs_c8] = f0[p2_restrict_to_c9_mg_prs_c8] + h_restrict_to_c9_mg_prs_c8
            end
            __inl_zero_at_10_3_mg_prs_c8 = 4
            push!(tripcount_stack, __inl_zero_at_10_3_mg_prs_c8)
            for k_zero_at_c10_mg_prs_c8 = 1:__inl_zero_at_10_3_mg_prs_c8
                v_zero_at_c10_mg_prs_c8 = lp0[k_zero_at_c10_mg_prs_c8]
                f0[v_zero_at_c10_mg_prs_c8] = 0.0
            end
            __inl_fill_zero_11_2_mg_prs_c8 = 85
            push!(tripcount_stack, __inl_fill_zero_11_2_mg_prs_c8)
            for i_fill_zero_c11_mg_prs_c8 = 1:__inl_fill_zero_11_2_mg_prs_c8
                push!(u0_stack, u0[i_fill_zero_c11_mg_prs_c8])
                u0[i_fill_zero_c11_mg_prs_c8] = 0.0
            end
            for sb2_mg_prs_c8 = 1:ncs
                push!(__inl_cheb_sweep_12_3_mg_prs_c8_stack, __inl_cheb_sweep_12_3_mg_prs_c8)
                __inl_cheb_sweep_12_3_mg_prs_c8 = lmax[1]
                __inl_cheb_sweep_12_17_mg_prs_c8 = 4
                __inl_cheb_sweep_12_18_mg_prs_c8 = 128
                __inl_cheb_sweep_12_19_mg_prs_c8 = 85
                lmin_cheb_sweep_c12_mg_prs_c8 = __inl_cheb_sweep_12_3_mg_prs_c8 / cratio0
                push!(theta_cheb_sweep_c12_mg_prs_c8_stack, theta_cheb_sweep_c12_mg_prs_c8)
                theta_cheb_sweep_c12_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_12_3_mg_prs_c8 + lmin_cheb_sweep_c12_mg_prs_c8)
                push!(delta_cheb_sweep_c12_mg_prs_c8_stack, delta_cheb_sweep_c12_mg_prs_c8)
                delta_cheb_sweep_c12_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_12_3_mg_prs_c8 - lmin_cheb_sweep_c12_mg_prs_c8)
                push!(sig_cheb_sweep_c12_mg_prs_c8_stack, sig_cheb_sweep_c12_mg_prs_c8)
                sig_cheb_sweep_c12_mg_prs_c8 = theta_cheb_sweep_c12_mg_prs_c8 / delta_cheb_sweep_c12_mg_prs_c8
                rho_cheb_sweep_c12_mg_prs_c8 = 1.0 / sig_cheb_sweep_c12_mg_prs_c8
                push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_prs_c8)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_19_mg_prs_c8
                    push!(r0_stack, r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8])
                    r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = __inl_mg_prs_8_1 * m0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] * u0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                end
                push!(tripcount_stack, __inl_cheb_sweep_12_18_mg_prs_c8)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_18_mg_prs_c8
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3]
                    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = __inl_mg_prs_8_2 * area0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                    push!(r0_stack, r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8])
                    r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
                    push!(r0_stack, r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8])
                    r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
                    push!(r0_stack, r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8])
                    r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
                end
                push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_prs_c8)
                for i_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_19_mg_prs_c8
                    push!(r0_stack, r0[i_residual_set_c1_cheb_sweep_c12_mg_prs_c8])
                    r0[i_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = f0[i_residual_set_c1_cheb_sweep_c12_mg_prs_c8] - r0[i_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                end
                push!(tripcount_stack, __inl_cheb_sweep_12_17_mg_prs_c8)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_17_mg_prs_c8
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = lp0[k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                    push!(r0_stack, r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_prs_c8])
                    r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = 0.0
                end
                push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_prs_c8)
                for i_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_19_mg_prs_c8
                    push!(e0_stack, e0[i_cheb_sweep_c12_mg_prs_c8])
                    e0[i_cheb_sweep_c12_mg_prs_c8] = r0[i_cheb_sweep_c12_mg_prs_c8] / (dg0[i_cheb_sweep_c12_mg_prs_c8] * theta_cheb_sweep_c12_mg_prs_c8)
                    push!(u0_stack, u0[i_cheb_sweep_c12_mg_prs_c8])
                    u0[i_cheb_sweep_c12_mg_prs_c8] = u0[i_cheb_sweep_c12_mg_prs_c8] + e0[i_cheb_sweep_c12_mg_prs_c8]
                end
                for j_cheb_sweep_c12_mg_prs_c8 = 2:cdeg0
                    push!(rho1_cheb_sweep_c12_mg_prs_c8_stack, rho1_cheb_sweep_c12_mg_prs_c8)
                    rho1_cheb_sweep_c12_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c12_mg_prs_c8 - rho_cheb_sweep_c12_mg_prs_c8)
                    push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_prs_c8)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_19_mg_prs_c8
                        push!(r0_stack, r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8])
                        r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = __inl_mg_prs_8_1 * m0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] * u0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_12_18_mg_prs_c8)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_18_mg_prs_c8
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3]
                        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = __inl_mg_prs_8_2 * area0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                        push!(r0_stack, r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8])
                        r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
                        push!(r0_stack, r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8])
                        r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
                        push!(r0_stack, r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8])
                        r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_prs_c8)
                    for i_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_19_mg_prs_c8
                        push!(r0_stack, r0[i_residual_set_c2_cheb_sweep_c12_mg_prs_c8])
                        r0[i_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = f0[i_residual_set_c2_cheb_sweep_c12_mg_prs_c8] - r0[i_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_12_17_mg_prs_c8)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_17_mg_prs_c8
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = lp0[k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                        push!(r0_stack, r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_prs_c8])
                        r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = 0.0
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_12_19_mg_prs_c8)
                    for i2_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_19_mg_prs_c8
                        push!(e0_stack, e0[i2_cheb_sweep_c12_mg_prs_c8])
                        e0[i2_cheb_sweep_c12_mg_prs_c8] = rho1_cheb_sweep_c12_mg_prs_c8 * rho_cheb_sweep_c12_mg_prs_c8 * e0[i2_cheb_sweep_c12_mg_prs_c8] + (((2.0rho1_cheb_sweep_c12_mg_prs_c8) / delta_cheb_sweep_c12_mg_prs_c8) * r0[i2_cheb_sweep_c12_mg_prs_c8]) / dg0[i2_cheb_sweep_c12_mg_prs_c8]
                        push!(u0_stack, u0[i2_cheb_sweep_c12_mg_prs_c8])
                        u0[i2_cheb_sweep_c12_mg_prs_c8] = u0[i2_cheb_sweep_c12_mg_prs_c8] + e0[i2_cheb_sweep_c12_mg_prs_c8]
                    end
                    push!(rho_cheb_sweep_c12_mg_prs_c8_stack, rho_cheb_sweep_c12_mg_prs_c8)
                    rho_cheb_sweep_c12_mg_prs_c8 = rho1_cheb_sweep_c12_mg_prs_c8
                    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
                    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
                    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
                end
                push!(rho1_cheb_sweep_c12_mg_prs_c8_stack, rho1_cheb_sweep_c12_mg_prs_c8)
                push!(rho_cheb_sweep_c12_mg_prs_c8_stack, rho_cheb_sweep_c12_mg_prs_c8)
                push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
                push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
                push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
                push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
                push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
                push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
            end
            __inl_prolong_set_13_3_mg_prs_c8 = 297
            push!(tripcount_stack, __inl_prolong_set_13_3_mg_prs_c8)
            for i_prolong_set_c13_mg_prs_c8 = 1:__inl_prolong_set_13_3_mg_prs_c8
                p1_prolong_set_c13_mg_prs_c8 = par1[i_prolong_set_c13_mg_prs_c8, 1]
                p2_prolong_set_c13_mg_prs_c8 = par1[i_prolong_set_c13_mg_prs_c8, 2]
                push!(e1_stack, e1[i_prolong_set_c13_mg_prs_c8])
                e1[i_prolong_set_c13_mg_prs_c8] = 0.5 * (u0[p1_prolong_set_c13_mg_prs_c8] + u0[p2_prolong_set_c13_mg_prs_c8])
            end
            __inl_zero_at_14_3_mg_prs_c8 = 8
            push!(tripcount_stack, __inl_zero_at_14_3_mg_prs_c8)
            for k_zero_at_c14_mg_prs_c8 = 1:__inl_zero_at_14_3_mg_prs_c8
                v_zero_at_c14_mg_prs_c8 = lp1[k_zero_at_c14_mg_prs_c8]
                push!(e1_stack, e1[v_zero_at_c14_mg_prs_c8])
                e1[v_zero_at_c14_mg_prs_c8] = 0.0
            end
            __inl_add_to_15_3_mg_prs_c8 = 297
            push!(tripcount_stack, __inl_add_to_15_3_mg_prs_c8)
            for i_add_to_c15_mg_prs_c8 = 1:__inl_add_to_15_3_mg_prs_c8
                push!(phi_stack, phi[i_add_to_c15_mg_prs_c8])
                phi[i_add_to_c15_mg_prs_c8] = phi[i_add_to_c15_mg_prs_c8] + e1[i_add_to_c15_mg_prs_c8]
            end
            for sc3_mg_prs_c8 = 1:nu2
                push!(__inl_cheb_sweep_16_3_mg_prs_c8_stack, __inl_cheb_sweep_16_3_mg_prs_c8)
                __inl_cheb_sweep_16_3_mg_prs_c8 = lmax[2]
                __inl_cheb_sweep_16_17_mg_prs_c8 = 8
                __inl_cheb_sweep_16_18_mg_prs_c8 = 512
                __inl_cheb_sweep_16_19_mg_prs_c8 = 297
                lmin_cheb_sweep_c16_mg_prs_c8 = __inl_cheb_sweep_16_3_mg_prs_c8 / cratio
                push!(theta_cheb_sweep_c16_mg_prs_c8_stack, theta_cheb_sweep_c16_mg_prs_c8)
                theta_cheb_sweep_c16_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_16_3_mg_prs_c8 + lmin_cheb_sweep_c16_mg_prs_c8)
                push!(delta_cheb_sweep_c16_mg_prs_c8_stack, delta_cheb_sweep_c16_mg_prs_c8)
                delta_cheb_sweep_c16_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_16_3_mg_prs_c8 - lmin_cheb_sweep_c16_mg_prs_c8)
                push!(sig_cheb_sweep_c16_mg_prs_c8_stack, sig_cheb_sweep_c16_mg_prs_c8)
                sig_cheb_sweep_c16_mg_prs_c8 = theta_cheb_sweep_c16_mg_prs_c8 / delta_cheb_sweep_c16_mg_prs_c8
                rho_cheb_sweep_c16_mg_prs_c8 = 1.0 / sig_cheb_sweep_c16_mg_prs_c8
                push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_prs_c8)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_19_mg_prs_c8
                    push!(r1_stack, r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8])
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                end
                push!(tripcount_stack, __inl_cheb_sweep_16_18_mg_prs_c8)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_18_mg_prs_c8
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3]
                    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                    push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8])
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
                    push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8])
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
                    push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8])
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
                end
                push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_prs_c8)
                for i_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_19_mg_prs_c8
                    push!(r1_stack, r1[i_residual_set_c1_cheb_sweep_c16_mg_prs_c8])
                    r1[i_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = fp[i_residual_set_c1_cheb_sweep_c16_mg_prs_c8] - r1[i_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                end
                push!(tripcount_stack, __inl_cheb_sweep_16_17_mg_prs_c8)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_17_mg_prs_c8
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                    push!(r1_stack, r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_prs_c8])
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = 0.0
                end
                push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_prs_c8)
                for i_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_19_mg_prs_c8
                    push!(e1_stack, e1[i_cheb_sweep_c16_mg_prs_c8])
                    e1[i_cheb_sweep_c16_mg_prs_c8] = r1[i_cheb_sweep_c16_mg_prs_c8] / (dg1[i_cheb_sweep_c16_mg_prs_c8] * theta_cheb_sweep_c16_mg_prs_c8)
                    push!(phi_stack, phi[i_cheb_sweep_c16_mg_prs_c8])
                    phi[i_cheb_sweep_c16_mg_prs_c8] = phi[i_cheb_sweep_c16_mg_prs_c8] + e1[i_cheb_sweep_c16_mg_prs_c8]
                end
                for j_cheb_sweep_c16_mg_prs_c8 = 2:cdeg
                    push!(rho1_cheb_sweep_c16_mg_prs_c8_stack, rho1_cheb_sweep_c16_mg_prs_c8)
                    rho1_cheb_sweep_c16_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c16_mg_prs_c8 - rho_cheb_sweep_c16_mg_prs_c8)
                    push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_prs_c8)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_19_mg_prs_c8
                        push!(r1_stack, r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8])
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_16_18_mg_prs_c8)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_18_mg_prs_c8
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3]
                        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                        push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8])
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
                        push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8])
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
                        push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8])
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_prs_c8)
                    for i_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_19_mg_prs_c8
                        push!(r1_stack, r1[i_residual_set_c2_cheb_sweep_c16_mg_prs_c8])
                        r1[i_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = fp[i_residual_set_c2_cheb_sweep_c16_mg_prs_c8] - r1[i_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_16_17_mg_prs_c8)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_17_mg_prs_c8
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                        push!(r1_stack, r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_prs_c8])
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = 0.0
                    end
                    push!(tripcount_stack, __inl_cheb_sweep_16_19_mg_prs_c8)
                    for i2_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_19_mg_prs_c8
                        push!(e1_stack, e1[i2_cheb_sweep_c16_mg_prs_c8])
                        e1[i2_cheb_sweep_c16_mg_prs_c8] = rho1_cheb_sweep_c16_mg_prs_c8 * rho_cheb_sweep_c16_mg_prs_c8 * e1[i2_cheb_sweep_c16_mg_prs_c8] + (((2.0rho1_cheb_sweep_c16_mg_prs_c8) / delta_cheb_sweep_c16_mg_prs_c8) * r1[i2_cheb_sweep_c16_mg_prs_c8]) / dg1[i2_cheb_sweep_c16_mg_prs_c8]
                        push!(phi_stack, phi[i2_cheb_sweep_c16_mg_prs_c8])
                        phi[i2_cheb_sweep_c16_mg_prs_c8] = phi[i2_cheb_sweep_c16_mg_prs_c8] + e1[i2_cheb_sweep_c16_mg_prs_c8]
                    end
                    push!(rho_cheb_sweep_c16_mg_prs_c8_stack, rho_cheb_sweep_c16_mg_prs_c8)
                    rho_cheb_sweep_c16_mg_prs_c8 = rho1_cheb_sweep_c16_mg_prs_c8
                    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
                    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
                    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
                end
                push!(rho1_cheb_sweep_c16_mg_prs_c8_stack, rho1_cheb_sweep_c16_mg_prs_c8)
                push!(rho_cheb_sweep_c16_mg_prs_c8_stack, rho_cheb_sweep_c16_mg_prs_c8)
                push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
                push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
                push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
                push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
                push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
                push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
            end
            __inl_residual_set_17_11_mg_prs_c8 = 8
            __inl_residual_set_17_12_mg_prs_c8 = 512
            __inl_residual_set_17_13_mg_prs_c8 = 297
            push!(tripcount_stack, __inl_residual_set_17_13_mg_prs_c8)
            for i_helm_apply_c1_residual_set_c17_mg_prs_c8 = 1:__inl_residual_set_17_13_mg_prs_c8
                push!(r1_stack, r1[i_helm_apply_c1_residual_set_c17_mg_prs_c8])
                r1[i_helm_apply_c1_residual_set_c17_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c17_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c17_mg_prs_c8]
            end
            push!(tripcount_stack, __inl_residual_set_17_12_mg_prs_c8)
            for c_helm_apply_c1_residual_set_c17_mg_prs_c8 = 1:__inl_residual_set_17_12_mg_prs_c8
                n1_helm_apply_c1_residual_set_c17_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1]
                n2_helm_apply_c1_residual_set_c17_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2]
                n3_helm_apply_c1_residual_set_c17_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3]
                push!(ux_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c17_mg_prs_c8)
                ux_helm_apply_c1_residual_set_c17_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c17_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c17_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c17_mg_prs_c8]
                push!(uy_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c17_mg_prs_c8)
                uy_helm_apply_c1_residual_set_c17_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c17_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c17_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c17_mg_prs_c8]
                push!(w_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c17_mg_prs_c8)
                w_helm_apply_c1_residual_set_c17_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c17_mg_prs_c8]
                push!(r1_stack, r1[n1_helm_apply_c1_residual_set_c17_mg_prs_c8])
                r1[n1_helm_apply_c1_residual_set_c17_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c17_mg_prs_c8] + w_helm_apply_c1_residual_set_c17_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c17_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c17_mg_prs_c8)
                push!(r1_stack, r1[n2_helm_apply_c1_residual_set_c17_mg_prs_c8])
                r1[n2_helm_apply_c1_residual_set_c17_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c17_mg_prs_c8] + w_helm_apply_c1_residual_set_c17_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c17_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c17_mg_prs_c8)
                push!(r1_stack, r1[n3_helm_apply_c1_residual_set_c17_mg_prs_c8])
                r1[n3_helm_apply_c1_residual_set_c17_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c17_mg_prs_c8] + w_helm_apply_c1_residual_set_c17_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c17_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c17_mg_prs_c8)
            end
            push!(tripcount_stack, __inl_residual_set_17_13_mg_prs_c8)
            for i_residual_set_c17_mg_prs_c8 = 1:__inl_residual_set_17_13_mg_prs_c8
                push!(r1_stack, r1[i_residual_set_c17_mg_prs_c8])
                r1[i_residual_set_c17_mg_prs_c8] = fp[i_residual_set_c17_mg_prs_c8] - r1[i_residual_set_c17_mg_prs_c8]
            end
            push!(tripcount_stack, __inl_residual_set_17_11_mg_prs_c8)
            for k_zero_at_c2_residual_set_c17_mg_prs_c8 = 1:__inl_residual_set_17_11_mg_prs_c8
                v_zero_at_c2_residual_set_c17_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c17_mg_prs_c8]
                push!(r1_stack, r1[v_zero_at_c2_residual_set_c17_mg_prs_c8])
                r1[v_zero_at_c2_residual_set_c17_mg_prs_c8] = 0.0
            end
            __inl_sqnorm_set_18_2_mg_prs_c8 = 297
            rnv[1] = 0.0
            push!(tripcount_stack, __inl_sqnorm_set_18_2_mg_prs_c8)
            for i_sqnorm_set_c18_mg_prs_c8 = 1:__inl_sqnorm_set_18_2_mg_prs_c8
                __cse_18 = r1[i_sqnorm_set_c18_mg_prs_c8]
                rnv[1] = rnv[1] + __cse_18 * __cse_18
            end
            rn_mg_prs_c8 = rnv[1]
            nitp[1] = nitp[1] + 1.0
            push!(__inl_cheb_sweep_12_3_mg_prs_c8_stack, __inl_cheb_sweep_12_3_mg_prs_c8)
            push!(__inl_cheb_sweep_16_3_mg_prs_c8_stack, __inl_cheb_sweep_16_3_mg_prs_c8)
            push!(__inl_cheb_sweep_7_3_mg_prs_c8_stack, __inl_cheb_sweep_7_3_mg_prs_c8)
            push!(delta_cheb_sweep_c12_mg_prs_c8_stack, delta_cheb_sweep_c12_mg_prs_c8)
            push!(delta_cheb_sweep_c16_mg_prs_c8_stack, delta_cheb_sweep_c16_mg_prs_c8)
            push!(delta_cheb_sweep_c7_mg_prs_c8_stack, delta_cheb_sweep_c7_mg_prs_c8)
            push!(rho1_cheb_sweep_c12_mg_prs_c8_stack, rho1_cheb_sweep_c12_mg_prs_c8)
            push!(rho1_cheb_sweep_c16_mg_prs_c8_stack, rho1_cheb_sweep_c16_mg_prs_c8)
            push!(rho1_cheb_sweep_c7_mg_prs_c8_stack, rho1_cheb_sweep_c7_mg_prs_c8)
            push!(sig_cheb_sweep_c12_mg_prs_c8_stack, sig_cheb_sweep_c12_mg_prs_c8)
            push!(sig_cheb_sweep_c16_mg_prs_c8_stack, sig_cheb_sweep_c16_mg_prs_c8)
            push!(sig_cheb_sweep_c7_mg_prs_c8_stack, sig_cheb_sweep_c7_mg_prs_c8)
            push!(theta_cheb_sweep_c12_mg_prs_c8_stack, theta_cheb_sweep_c12_mg_prs_c8)
            push!(theta_cheb_sweep_c16_mg_prs_c8_stack, theta_cheb_sweep_c16_mg_prs_c8)
            push!(theta_cheb_sweep_c7_mg_prs_c8_stack, theta_cheb_sweep_c7_mg_prs_c8)
            push!(ux_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c17_mg_prs_c8)
            push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
            push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
            push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
            push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
            push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
            push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
            push!(ux_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c8_mg_prs_c8)
            push!(uy_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c17_mg_prs_c8)
            push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
            push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
            push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
            push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
            push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
            push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
            push!(uy_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c8_mg_prs_c8)
            push!(w_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c17_mg_prs_c8)
            push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
            push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
            push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
            push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
            push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
            push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
            push!(w_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c8_mg_prs_c8)
            push!(branch_stack, 1)
        else
            push!(branch_stack, 0)
        end
        push!(__inl_cheb_sweep_12_3_mg_prs_c8_stack, __inl_cheb_sweep_12_3_mg_prs_c8)
        push!(__inl_cheb_sweep_16_3_mg_prs_c8_stack, __inl_cheb_sweep_16_3_mg_prs_c8)
        push!(__inl_cheb_sweep_7_3_mg_prs_c8_stack, __inl_cheb_sweep_7_3_mg_prs_c8)
        push!(delta_cheb_sweep_c12_mg_prs_c8_stack, delta_cheb_sweep_c12_mg_prs_c8)
        push!(delta_cheb_sweep_c16_mg_prs_c8_stack, delta_cheb_sweep_c16_mg_prs_c8)
        push!(delta_cheb_sweep_c7_mg_prs_c8_stack, delta_cheb_sweep_c7_mg_prs_c8)
        push!(rho1_cheb_sweep_c12_mg_prs_c8_stack, rho1_cheb_sweep_c12_mg_prs_c8)
        push!(rho1_cheb_sweep_c16_mg_prs_c8_stack, rho1_cheb_sweep_c16_mg_prs_c8)
        push!(rho1_cheb_sweep_c7_mg_prs_c8_stack, rho1_cheb_sweep_c7_mg_prs_c8)
        push!(rn_mg_prs_c8_stack, rn_mg_prs_c8)
        push!(sig_cheb_sweep_c12_mg_prs_c8_stack, sig_cheb_sweep_c12_mg_prs_c8)
        push!(sig_cheb_sweep_c16_mg_prs_c8_stack, sig_cheb_sweep_c16_mg_prs_c8)
        push!(sig_cheb_sweep_c7_mg_prs_c8_stack, sig_cheb_sweep_c7_mg_prs_c8)
        push!(theta_cheb_sweep_c12_mg_prs_c8_stack, theta_cheb_sweep_c12_mg_prs_c8)
        push!(theta_cheb_sweep_c16_mg_prs_c8_stack, theta_cheb_sweep_c16_mg_prs_c8)
        push!(theta_cheb_sweep_c7_mg_prs_c8_stack, theta_cheb_sweep_c7_mg_prs_c8)
        push!(ux_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c17_mg_prs_c8)
        push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
        push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
        push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
        push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
        push!(ux_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c8_mg_prs_c8)
        push!(uy_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c17_mg_prs_c8)
        push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
        push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
        push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
        push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
        push!(uy_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c8_mg_prs_c8)
        push!(w_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c17_mg_prs_c8)
        push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
        push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
        push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
        push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
        push!(w_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c8_mg_prs_c8)
    end
    __inl_grad_apply_9_6 = 512
    __inl_grad_apply_9_7 = 297
    for i_grad_apply_c9 = 1:__inl_grad_apply_9_7
        qx[i_grad_apply_c9] = 0.0
        qy[i_grad_apply_c9] = 0.0
    end
    for c_grad_apply_c9 = 1:__inl_grad_apply_9_6
        n1_grad_apply_c9 = c2v1[c_grad_apply_c9, 1]
        n2_grad_apply_c9 = c2v1[c_grad_apply_c9, 2]
        n3_grad_apply_c9 = c2v1[c_grad_apply_c9, 3]
        push!(w_grad_apply_c9_stack, w_grad_apply_c9)
        w_grad_apply_c9 = area1[c_grad_apply_c9] / 3.0
        push!(px_grad_apply_c9_stack, px_grad_apply_c9)
        px_grad_apply_c9 = gx1[c_grad_apply_c9, 1] * phi[n1_grad_apply_c9] + gx1[c_grad_apply_c9, 2] * phi[n2_grad_apply_c9] + gx1[c_grad_apply_c9, 3] * phi[n3_grad_apply_c9]
        push!(py_grad_apply_c9_stack, py_grad_apply_c9)
        py_grad_apply_c9 = gy1[c_grad_apply_c9, 1] * phi[n1_grad_apply_c9] + gy1[c_grad_apply_c9, 2] * phi[n2_grad_apply_c9] + gy1[c_grad_apply_c9, 3] * phi[n3_grad_apply_c9]
        __cse_19 = w_grad_apply_c9 * px_grad_apply_c9
        qx[n1_grad_apply_c9] = qx[n1_grad_apply_c9] + __cse_19
        qx[n2_grad_apply_c9] = qx[n2_grad_apply_c9] + __cse_19
        qx[n3_grad_apply_c9] = qx[n3_grad_apply_c9] + __cse_19
        __cse_20 = w_grad_apply_c9 * py_grad_apply_c9
        qy[n1_grad_apply_c9] = qy[n1_grad_apply_c9] + __cse_20
        qy[n2_grad_apply_c9] = qy[n2_grad_apply_c9] + __cse_20
        qy[n3_grad_apply_c9] = qy[n3_grad_apply_c9] + __cse_20
    end
    for i4 = 1:297
        __cse_21 = dt / bd0
        __cse_22 = m1[i4]
        unx[i4] = sx[i4] - (__cse_21 * qx[i4]) / __cse_22
        uny[i4] = sy[i4] - (__cse_21 * qy[i4]) / __cse_22
        pn[i4] = (p[i4] + phi[i4]) - (chi * nu * dv[i4]) / __cse_22
    end
    __inl_set_at_10_5 = 72
    for k_set_at_c10 = 1:__inl_set_at_10_5
        v_set_at_c10 = lv1[k_set_at_c10]
        unx[v_set_at_c10] = amp * vbx[k_set_at_c10]
    end
    __inl_set_at_11_5 = 72
    for k_set_at_c11 = 1:__inl_set_at_11_5
        v_set_at_c11 = lv1[k_set_at_c11]
        uny[v_set_at_c11] = amp * vby[k_set_at_c11]
    end
    push!(__inl_cheb_sweep_12_3_mg_prs_c8_stack, __inl_cheb_sweep_12_3_mg_prs_c8)
    push!(__inl_cheb_sweep_12_3_mg_vel_c5_stack, __inl_cheb_sweep_12_3_mg_vel_c5)
    push!(__inl_cheb_sweep_12_3_mg_vel_c6_stack, __inl_cheb_sweep_12_3_mg_vel_c6)
    push!(__inl_cheb_sweep_16_3_mg_prs_c8_stack, __inl_cheb_sweep_16_3_mg_prs_c8)
    push!(__inl_cheb_sweep_16_3_mg_vel_c5_stack, __inl_cheb_sweep_16_3_mg_vel_c5)
    push!(__inl_cheb_sweep_16_3_mg_vel_c6_stack, __inl_cheb_sweep_16_3_mg_vel_c6)
    push!(__inl_cheb_sweep_7_3_mg_prs_c8_stack, __inl_cheb_sweep_7_3_mg_prs_c8)
    push!(__inl_cheb_sweep_7_3_mg_vel_c5_stack, __inl_cheb_sweep_7_3_mg_vel_c5)
    push!(__inl_cheb_sweep_7_3_mg_vel_c6_stack, __inl_cheb_sweep_7_3_mg_vel_c6)
    push!(a_conv_apply_c1_stack, a_conv_apply_c1)
    push!(adx_conv_apply_c1_stack, adx_conv_apply_c1)
    push!(ady_conv_apply_c1_stack, ady_conv_apply_c1)
    push!(d_div_apply_c7_stack, d_div_apply_c7)
    push!(delta_cheb_sweep_c12_mg_prs_c8_stack, delta_cheb_sweep_c12_mg_prs_c8)
    push!(delta_cheb_sweep_c12_mg_vel_c5_stack, delta_cheb_sweep_c12_mg_vel_c5)
    push!(delta_cheb_sweep_c12_mg_vel_c6_stack, delta_cheb_sweep_c12_mg_vel_c6)
    push!(delta_cheb_sweep_c16_mg_prs_c8_stack, delta_cheb_sweep_c16_mg_prs_c8)
    push!(delta_cheb_sweep_c16_mg_vel_c5_stack, delta_cheb_sweep_c16_mg_vel_c5)
    push!(delta_cheb_sweep_c16_mg_vel_c6_stack, delta_cheb_sweep_c16_mg_vel_c6)
    push!(delta_cheb_sweep_c7_mg_prs_c8_stack, delta_cheb_sweep_c7_mg_prs_c8)
    push!(delta_cheb_sweep_c7_mg_vel_c5_stack, delta_cheb_sweep_c7_mg_vel_c5)
    push!(delta_cheb_sweep_c7_mg_vel_c6_stack, delta_cheb_sweep_c7_mg_vel_c6)
    push!(divw_conv_apply_c1_stack, divw_conv_apply_c1)
    push!(px_grad_apply_c2_stack, px_grad_apply_c2)
    push!(px_grad_apply_c9_stack, px_grad_apply_c9)
    push!(py_grad_apply_c2_stack, py_grad_apply_c2)
    push!(py_grad_apply_c9_stack, py_grad_apply_c9)
    push!(rho1_cheb_sweep_c12_mg_prs_c8_stack, rho1_cheb_sweep_c12_mg_prs_c8)
    push!(rho1_cheb_sweep_c12_mg_vel_c5_stack, rho1_cheb_sweep_c12_mg_vel_c5)
    push!(rho1_cheb_sweep_c12_mg_vel_c6_stack, rho1_cheb_sweep_c12_mg_vel_c6)
    push!(rho1_cheb_sweep_c16_mg_prs_c8_stack, rho1_cheb_sweep_c16_mg_prs_c8)
    push!(rho1_cheb_sweep_c16_mg_vel_c5_stack, rho1_cheb_sweep_c16_mg_vel_c5)
    push!(rho1_cheb_sweep_c16_mg_vel_c6_stack, rho1_cheb_sweep_c16_mg_vel_c6)
    push!(rho1_cheb_sweep_c7_mg_prs_c8_stack, rho1_cheb_sweep_c7_mg_prs_c8)
    push!(rho1_cheb_sweep_c7_mg_vel_c5_stack, rho1_cheb_sweep_c7_mg_vel_c5)
    push!(rho1_cheb_sweep_c7_mg_vel_c6_stack, rho1_cheb_sweep_c7_mg_vel_c6)
    push!(rn_mg_prs_c8_stack, rn_mg_prs_c8)
    push!(rn_mg_vel_c5_stack, rn_mg_vel_c5)
    push!(rn_mg_vel_c6_stack, rn_mg_vel_c6)
    push!(sig_cheb_sweep_c12_mg_prs_c8_stack, sig_cheb_sweep_c12_mg_prs_c8)
    push!(sig_cheb_sweep_c12_mg_vel_c5_stack, sig_cheb_sweep_c12_mg_vel_c5)
    push!(sig_cheb_sweep_c12_mg_vel_c6_stack, sig_cheb_sweep_c12_mg_vel_c6)
    push!(sig_cheb_sweep_c16_mg_prs_c8_stack, sig_cheb_sweep_c16_mg_prs_c8)
    push!(sig_cheb_sweep_c16_mg_vel_c5_stack, sig_cheb_sweep_c16_mg_vel_c5)
    push!(sig_cheb_sweep_c16_mg_vel_c6_stack, sig_cheb_sweep_c16_mg_vel_c6)
    push!(sig_cheb_sweep_c7_mg_prs_c8_stack, sig_cheb_sweep_c7_mg_prs_c8)
    push!(sig_cheb_sweep_c7_mg_vel_c5_stack, sig_cheb_sweep_c7_mg_vel_c5)
    push!(sig_cheb_sweep_c7_mg_vel_c6_stack, sig_cheb_sweep_c7_mg_vel_c6)
    push!(sx_conv_apply_c1_stack, sx_conv_apply_c1)
    push!(sy_conv_apply_c1_stack, sy_conv_apply_c1)
    push!(tau_conv_apply_c1_stack, tau_conv_apply_c1)
    push!(theta_cheb_sweep_c12_mg_prs_c8_stack, theta_cheb_sweep_c12_mg_prs_c8)
    push!(theta_cheb_sweep_c12_mg_vel_c5_stack, theta_cheb_sweep_c12_mg_vel_c5)
    push!(theta_cheb_sweep_c12_mg_vel_c6_stack, theta_cheb_sweep_c12_mg_vel_c6)
    push!(theta_cheb_sweep_c16_mg_prs_c8_stack, theta_cheb_sweep_c16_mg_prs_c8)
    push!(theta_cheb_sweep_c16_mg_vel_c5_stack, theta_cheb_sweep_c16_mg_vel_c5)
    push!(theta_cheb_sweep_c16_mg_vel_c6_stack, theta_cheb_sweep_c16_mg_vel_c6)
    push!(theta_cheb_sweep_c7_mg_prs_c8_stack, theta_cheb_sweep_c7_mg_prs_c8)
    push!(theta_cheb_sweep_c7_mg_vel_c5_stack, theta_cheb_sweep_c7_mg_vel_c5)
    push!(theta_cheb_sweep_c7_mg_vel_c6_stack, theta_cheb_sweep_c7_mg_vel_c6)
    push!(ucx_conv_apply_c1_stack, ucx_conv_apply_c1)
    push!(ucy_conv_apply_c1_stack, ucy_conv_apply_c1)
    push!(ux_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c17_mg_prs_c8)
    push!(ux_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c17_mg_vel_c5)
    push!(ux_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c17_mg_vel_c6)
    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
    push!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
    push!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
    push!(ux_helm_apply_c1_residual_set_c5_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c5_mg_prs_c8)
    push!(ux_helm_apply_c1_residual_set_c5_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c5_mg_vel_c5)
    push!(ux_helm_apply_c1_residual_set_c5_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c5_mg_vel_c6)
    push!(ux_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, ux_helm_apply_c1_residual_set_c8_mg_prs_c8)
    push!(ux_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, ux_helm_apply_c1_residual_set_c8_mg_vel_c5)
    push!(ux_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, ux_helm_apply_c1_residual_set_c8_mg_vel_c6)
    push!(uxx_conv_apply_c1_stack, uxx_conv_apply_c1)
    push!(uxy_conv_apply_c1_stack, uxy_conv_apply_c1)
    push!(uy_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c17_mg_prs_c8)
    push!(uy_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c17_mg_vel_c5)
    push!(uy_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c17_mg_vel_c6)
    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
    push!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
    push!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
    push!(uy_helm_apply_c1_residual_set_c5_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c5_mg_prs_c8)
    push!(uy_helm_apply_c1_residual_set_c5_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c5_mg_vel_c5)
    push!(uy_helm_apply_c1_residual_set_c5_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c5_mg_vel_c6)
    push!(uy_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, uy_helm_apply_c1_residual_set_c8_mg_prs_c8)
    push!(uy_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, uy_helm_apply_c1_residual_set_c8_mg_vel_c5)
    push!(uy_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, uy_helm_apply_c1_residual_set_c8_mg_vel_c6)
    push!(uyx_conv_apply_c1_stack, uyx_conv_apply_c1)
    push!(uyy_conv_apply_c1_stack, uyy_conv_apply_c1)
    push!(w_div_apply_c7_stack, w_div_apply_c7)
    push!(w_grad_apply_c2_stack, w_grad_apply_c2)
    push!(w_grad_apply_c9_stack, w_grad_apply_c9)
    push!(w_helm_apply_c1_residual_set_c17_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c17_mg_prs_c8)
    push!(w_helm_apply_c1_residual_set_c17_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c17_mg_vel_c5)
    push!(w_helm_apply_c1_residual_set_c17_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c17_mg_vel_c6)
    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
    push!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
    push!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
    push!(w_helm_apply_c1_residual_set_c5_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c5_mg_prs_c8)
    push!(w_helm_apply_c1_residual_set_c5_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c5_mg_vel_c5)
    push!(w_helm_apply_c1_residual_set_c5_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c5_mg_vel_c6)
    push!(w_helm_apply_c1_residual_set_c8_mg_prs_c8_stack, w_helm_apply_c1_residual_set_c8_mg_prs_c8)
    push!(w_helm_apply_c1_residual_set_c8_mg_vel_c5_stack, w_helm_apply_c1_residual_set_c8_mg_vel_c5)
    push!(w_helm_apply_c1_residual_set_c8_mg_vel_c6_stack, w_helm_apply_c1_residual_set_c8_mg_vel_c6)
    push!(wcx_conv_apply_c1_stack, wcx_conv_apply_c1)
    push!(wcy_conv_apply_c1_stack, wcy_conv_apply_c1)
    __inl_cheb_sweep_12_3_mg_prs_c8 = pop!(__inl_cheb_sweep_12_3_mg_prs_c8_stack)
    __inl_cheb_sweep_12_3_mg_vel_c5 = pop!(__inl_cheb_sweep_12_3_mg_vel_c5_stack)
    __inl_cheb_sweep_12_3_mg_vel_c6 = pop!(__inl_cheb_sweep_12_3_mg_vel_c6_stack)
    __inl_cheb_sweep_16_3_mg_prs_c8 = pop!(__inl_cheb_sweep_16_3_mg_prs_c8_stack)
    __inl_cheb_sweep_16_3_mg_vel_c5 = pop!(__inl_cheb_sweep_16_3_mg_vel_c5_stack)
    __inl_cheb_sweep_16_3_mg_vel_c6 = pop!(__inl_cheb_sweep_16_3_mg_vel_c6_stack)
    __inl_cheb_sweep_7_3_mg_prs_c8 = pop!(__inl_cheb_sweep_7_3_mg_prs_c8_stack)
    __inl_cheb_sweep_7_3_mg_vel_c5 = pop!(__inl_cheb_sweep_7_3_mg_vel_c5_stack)
    __inl_cheb_sweep_7_3_mg_vel_c6 = pop!(__inl_cheb_sweep_7_3_mg_vel_c6_stack)
    a_conv_apply_c1 = pop!(a_conv_apply_c1_stack)
    adx_conv_apply_c1 = pop!(adx_conv_apply_c1_stack)
    ady_conv_apply_c1 = pop!(ady_conv_apply_c1_stack)
    d_div_apply_c7 = pop!(d_div_apply_c7_stack)
    delta_cheb_sweep_c12_mg_prs_c8 = pop!(delta_cheb_sweep_c12_mg_prs_c8_stack)
    delta_cheb_sweep_c12_mg_vel_c5 = pop!(delta_cheb_sweep_c12_mg_vel_c5_stack)
    delta_cheb_sweep_c12_mg_vel_c6 = pop!(delta_cheb_sweep_c12_mg_vel_c6_stack)
    delta_cheb_sweep_c16_mg_prs_c8 = pop!(delta_cheb_sweep_c16_mg_prs_c8_stack)
    delta_cheb_sweep_c16_mg_vel_c5 = pop!(delta_cheb_sweep_c16_mg_vel_c5_stack)
    delta_cheb_sweep_c16_mg_vel_c6 = pop!(delta_cheb_sweep_c16_mg_vel_c6_stack)
    delta_cheb_sweep_c7_mg_prs_c8 = pop!(delta_cheb_sweep_c7_mg_prs_c8_stack)
    delta_cheb_sweep_c7_mg_vel_c5 = pop!(delta_cheb_sweep_c7_mg_vel_c5_stack)
    delta_cheb_sweep_c7_mg_vel_c6 = pop!(delta_cheb_sweep_c7_mg_vel_c6_stack)
    divw_conv_apply_c1 = pop!(divw_conv_apply_c1_stack)
    px_grad_apply_c2 = pop!(px_grad_apply_c2_stack)
    px_grad_apply_c9 = pop!(px_grad_apply_c9_stack)
    py_grad_apply_c2 = pop!(py_grad_apply_c2_stack)
    py_grad_apply_c9 = pop!(py_grad_apply_c9_stack)
    rho1_cheb_sweep_c12_mg_prs_c8 = pop!(rho1_cheb_sweep_c12_mg_prs_c8_stack)
    rho1_cheb_sweep_c12_mg_vel_c5 = pop!(rho1_cheb_sweep_c12_mg_vel_c5_stack)
    rho1_cheb_sweep_c12_mg_vel_c6 = pop!(rho1_cheb_sweep_c12_mg_vel_c6_stack)
    rho1_cheb_sweep_c16_mg_prs_c8 = pop!(rho1_cheb_sweep_c16_mg_prs_c8_stack)
    rho1_cheb_sweep_c16_mg_vel_c5 = pop!(rho1_cheb_sweep_c16_mg_vel_c5_stack)
    rho1_cheb_sweep_c16_mg_vel_c6 = pop!(rho1_cheb_sweep_c16_mg_vel_c6_stack)
    rho1_cheb_sweep_c7_mg_prs_c8 = pop!(rho1_cheb_sweep_c7_mg_prs_c8_stack)
    rho1_cheb_sweep_c7_mg_vel_c5 = pop!(rho1_cheb_sweep_c7_mg_vel_c5_stack)
    rho1_cheb_sweep_c7_mg_vel_c6 = pop!(rho1_cheb_sweep_c7_mg_vel_c6_stack)
    rn_mg_prs_c8 = pop!(rn_mg_prs_c8_stack)
    rn_mg_vel_c5 = pop!(rn_mg_vel_c5_stack)
    rn_mg_vel_c6 = pop!(rn_mg_vel_c6_stack)
    sig_cheb_sweep_c12_mg_prs_c8 = pop!(sig_cheb_sweep_c12_mg_prs_c8_stack)
    sig_cheb_sweep_c12_mg_vel_c5 = pop!(sig_cheb_sweep_c12_mg_vel_c5_stack)
    sig_cheb_sweep_c12_mg_vel_c6 = pop!(sig_cheb_sweep_c12_mg_vel_c6_stack)
    sig_cheb_sweep_c16_mg_prs_c8 = pop!(sig_cheb_sweep_c16_mg_prs_c8_stack)
    sig_cheb_sweep_c16_mg_vel_c5 = pop!(sig_cheb_sweep_c16_mg_vel_c5_stack)
    sig_cheb_sweep_c16_mg_vel_c6 = pop!(sig_cheb_sweep_c16_mg_vel_c6_stack)
    sig_cheb_sweep_c7_mg_prs_c8 = pop!(sig_cheb_sweep_c7_mg_prs_c8_stack)
    sig_cheb_sweep_c7_mg_vel_c5 = pop!(sig_cheb_sweep_c7_mg_vel_c5_stack)
    sig_cheb_sweep_c7_mg_vel_c6 = pop!(sig_cheb_sweep_c7_mg_vel_c6_stack)
    sx_conv_apply_c1 = pop!(sx_conv_apply_c1_stack)
    sy_conv_apply_c1 = pop!(sy_conv_apply_c1_stack)
    tau_conv_apply_c1 = pop!(tau_conv_apply_c1_stack)
    theta_cheb_sweep_c12_mg_prs_c8 = pop!(theta_cheb_sweep_c12_mg_prs_c8_stack)
    theta_cheb_sweep_c12_mg_vel_c5 = pop!(theta_cheb_sweep_c12_mg_vel_c5_stack)
    theta_cheb_sweep_c12_mg_vel_c6 = pop!(theta_cheb_sweep_c12_mg_vel_c6_stack)
    theta_cheb_sweep_c16_mg_prs_c8 = pop!(theta_cheb_sweep_c16_mg_prs_c8_stack)
    theta_cheb_sweep_c16_mg_vel_c5 = pop!(theta_cheb_sweep_c16_mg_vel_c5_stack)
    theta_cheb_sweep_c16_mg_vel_c6 = pop!(theta_cheb_sweep_c16_mg_vel_c6_stack)
    theta_cheb_sweep_c7_mg_prs_c8 = pop!(theta_cheb_sweep_c7_mg_prs_c8_stack)
    theta_cheb_sweep_c7_mg_vel_c5 = pop!(theta_cheb_sweep_c7_mg_vel_c5_stack)
    theta_cheb_sweep_c7_mg_vel_c6 = pop!(theta_cheb_sweep_c7_mg_vel_c6_stack)
    ucx_conv_apply_c1 = pop!(ucx_conv_apply_c1_stack)
    ucy_conv_apply_c1 = pop!(ucy_conv_apply_c1_stack)
    ux_helm_apply_c1_residual_set_c17_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c17_mg_prs_c8_stack)
    ux_helm_apply_c1_residual_set_c17_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c17_mg_vel_c5_stack)
    ux_helm_apply_c1_residual_set_c17_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c17_mg_vel_c6_stack)
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack)
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack)
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack)
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack)
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack)
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack)
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack)
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack)
    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack)
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
    ux_helm_apply_c1_residual_set_c5_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c5_mg_prs_c8_stack)
    ux_helm_apply_c1_residual_set_c5_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c5_mg_vel_c5_stack)
    ux_helm_apply_c1_residual_set_c5_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c5_mg_vel_c6_stack)
    ux_helm_apply_c1_residual_set_c8_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c8_mg_prs_c8_stack)
    ux_helm_apply_c1_residual_set_c8_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c8_mg_vel_c5_stack)
    ux_helm_apply_c1_residual_set_c8_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c8_mg_vel_c6_stack)
    uxx_conv_apply_c1 = pop!(uxx_conv_apply_c1_stack)
    uxy_conv_apply_c1 = pop!(uxy_conv_apply_c1_stack)
    uy_helm_apply_c1_residual_set_c17_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c17_mg_prs_c8_stack)
    uy_helm_apply_c1_residual_set_c17_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c17_mg_vel_c5_stack)
    uy_helm_apply_c1_residual_set_c17_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c17_mg_vel_c6_stack)
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack)
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack)
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack)
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack)
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack)
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack)
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack)
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack)
    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack)
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
    uy_helm_apply_c1_residual_set_c5_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c5_mg_prs_c8_stack)
    uy_helm_apply_c1_residual_set_c5_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c5_mg_vel_c5_stack)
    uy_helm_apply_c1_residual_set_c5_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c5_mg_vel_c6_stack)
    uy_helm_apply_c1_residual_set_c8_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c8_mg_prs_c8_stack)
    uy_helm_apply_c1_residual_set_c8_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c8_mg_vel_c5_stack)
    uy_helm_apply_c1_residual_set_c8_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c8_mg_vel_c6_stack)
    uyx_conv_apply_c1 = pop!(uyx_conv_apply_c1_stack)
    uyy_conv_apply_c1 = pop!(uyy_conv_apply_c1_stack)
    w_div_apply_c7 = pop!(w_div_apply_c7_stack)
    w_grad_apply_c2 = pop!(w_grad_apply_c2_stack)
    w_grad_apply_c9 = pop!(w_grad_apply_c9_stack)
    w_helm_apply_c1_residual_set_c17_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c17_mg_prs_c8_stack)
    w_helm_apply_c1_residual_set_c17_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c17_mg_vel_c5_stack)
    w_helm_apply_c1_residual_set_c17_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c17_mg_vel_c6_stack)
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack)
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack)
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack)
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack)
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack)
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack)
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack)
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack)
    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack)
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
    w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
    w_helm_apply_c1_residual_set_c5_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c5_mg_prs_c8_stack)
    w_helm_apply_c1_residual_set_c5_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c5_mg_vel_c5_stack)
    w_helm_apply_c1_residual_set_c5_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c5_mg_vel_c6_stack)
    w_helm_apply_c1_residual_set_c8_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c8_mg_prs_c8_stack)
    w_helm_apply_c1_residual_set_c8_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c8_mg_vel_c5_stack)
    w_helm_apply_c1_residual_set_c8_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c8_mg_vel_c6_stack)
    wcx_conv_apply_c1 = pop!(wcx_conv_apply_c1_stack)
    wcy_conv_apply_c1 = pop!(wcy_conv_apply_c1_stack)
    __inl_conv_apply_1_11 = 512
    __inl_conv_apply_1_12 = 297
    __inl_grad_apply_2_6 = 512
    __inl_grad_apply_2_7 = 297
    __inl_set_at_3_5 = 72
    __inl_set_at_4_5 = 72
    __inl_diag_set_1_5_mg_vel_c5 = 85
    __inl_diag_set_2_5_mg_vel_c5 = 297
    __inl_zero_at_3_3_mg_vel_c5 = 72
    __inl_sqnorm_set_4_2_mg_vel_c5 = 297
    __inl_residual_set_5_11_mg_vel_c5 = 72
    __inl_residual_set_5_12_mg_vel_c5 = 512
    __inl_residual_set_5_13_mg_vel_c5 = 297
    __inl_sqnorm_set_6_2_mg_vel_c5 = 297
    __inl_diag_set_1_5_mg_vel_c6 = 85
    __inl_diag_set_2_5_mg_vel_c6 = 297
    __inl_zero_at_3_3_mg_vel_c6 = 72
    __inl_sqnorm_set_4_2_mg_vel_c6 = 297
    __inl_residual_set_5_11_mg_vel_c6 = 72
    __inl_residual_set_5_12_mg_vel_c6 = 512
    __inl_residual_set_5_13_mg_vel_c6 = 297
    __inl_sqnorm_set_6_2_mg_vel_c6 = 297
    __inl_div_apply_7_7 = 512
    __inl_div_apply_7_8 = 297
    __inl_diag_set_1_5_mg_prs_c8 = 85
    __inl_diag_set_2_5_mg_prs_c8 = 297
    __inl_zero_at_3_3_mg_prs_c8 = 8
    __inl_sqnorm_set_4_2_mg_prs_c8 = 297
    __inl_residual_set_5_11_mg_prs_c8 = 8
    __inl_residual_set_5_12_mg_prs_c8 = 512
    __inl_residual_set_5_13_mg_prs_c8 = 297
    __inl_sqnorm_set_6_2_mg_prs_c8 = 297
    __inl_grad_apply_9_6 = 512
    __inl_grad_apply_9_7 = 297
    __inl_set_at_10_5 = 72
    __inl_set_at_11_5 = 72
    for k_set_at_c11 = __inl_set_at_11_5:-1:1
        v_set_at_c11 = lv1[k_set_at_c11]
        __oldb_0 = unyb[v_set_at_c11]
        unyb[v_set_at_c11] = 0.0
        ampb = ampb + vby[k_set_at_c11] * __oldb_0
        vbyb[k_set_at_c11] = vbyb[k_set_at_c11] + amp * __oldb_0
    end
    for k_set_at_c10 = __inl_set_at_10_5:-1:1
        v_set_at_c10 = lv1[k_set_at_c10]
        __oldb_0 = unxb[v_set_at_c10]
        unxb[v_set_at_c10] = 0.0
        ampb = ampb + vbx[k_set_at_c10] * __oldb_0
        vbxb[k_set_at_c10] = vbxb[k_set_at_c10] + amp * __oldb_0
    end
    for i4 = 297:-1:1
        __oldb_0 = pnb[i4]
        pnb[i4] = 0.0
        pb[i4] = pb[i4] + __oldb_0
        phib[i4] = phib[i4] + __oldb_0
        __cse_23 = dv[i4]
        __cse_24 = m1[i4]
        __cse_25 = 1.0 / __cse_24
        __cse_26 = -__oldb_0
        __cse_27 = __cse_25 * __cse_26
        chib = chib + (nu * __cse_23) * __cse_27
        nub = nub + (chi * __cse_23) * __cse_27
        dvb[i4] = dvb[i4] + (chi * nu) * __cse_27
        __cse_28 = __cse_24 ^ 2
        m1b[i4] = m1b[i4] + -((chi * nu * __cse_23) / __cse_28) * __cse_26
        __oldb_0 = unyb[i4]
        unyb[i4] = 0.0
        syb[i4] = syb[i4] + __oldb_0
        __cse_29 = 1.0 / bd0
        __cse_30 = qy[i4]
        __cse_31 = -__oldb_0
        __cse_32 = __cse_25 * __cse_31
        __cse_33 = __cse_30 * __cse_32
        dtb = dtb + __cse_29 * __cse_33
        __cse_34 = -(dt / bd0 ^ 2)
        bd0b = bd0b + __cse_34 * __cse_33
        __cse_35 = dt / bd0
        qyb[i4] = qyb[i4] + __cse_35 * __cse_32
        m1b[i4] = m1b[i4] + -((__cse_35 * __cse_30) / __cse_28) * __cse_31
        __oldb_0 = unxb[i4]
        unxb[i4] = 0.0
        sxb[i4] = sxb[i4] + __oldb_0
        __cse_36 = qx[i4]
        __cse_37 = -__oldb_0
        __cse_38 = __cse_25 * __cse_37
        __cse_39 = __cse_36 * __cse_38
        dtb = dtb + __cse_29 * __cse_39
        bd0b = bd0b + __cse_34 * __cse_39
        qxb[i4] = qxb[i4] + __cse_35 * __cse_38
        m1b[i4] = m1b[i4] + -((__cse_35 * __cse_36) / __cse_28) * __cse_37
    end
    for c_grad_apply_c9 = __inl_grad_apply_9_6:-1:1
        n1_grad_apply_c9 = c2v1[c_grad_apply_c9, 1]
        n2_grad_apply_c9 = c2v1[c_grad_apply_c9, 2]
        n3_grad_apply_c9 = c2v1[c_grad_apply_c9, 3]
        __cse_40 = qyb[n3_grad_apply_c9]
        w_grad_apply_c9b = w_grad_apply_c9b + py_grad_apply_c9 * __cse_40
        py_grad_apply_c9b = py_grad_apply_c9b + w_grad_apply_c9 * __cse_40
        __cse_41 = qyb[n2_grad_apply_c9]
        w_grad_apply_c9b = w_grad_apply_c9b + py_grad_apply_c9 * __cse_41
        py_grad_apply_c9b = py_grad_apply_c9b + w_grad_apply_c9 * __cse_41
        __cse_42 = qyb[n1_grad_apply_c9]
        w_grad_apply_c9b = w_grad_apply_c9b + py_grad_apply_c9 * __cse_42
        py_grad_apply_c9b = py_grad_apply_c9b + w_grad_apply_c9 * __cse_42
        __cse_43 = qxb[n3_grad_apply_c9]
        w_grad_apply_c9b = w_grad_apply_c9b + px_grad_apply_c9 * __cse_43
        px_grad_apply_c9b = px_grad_apply_c9b + w_grad_apply_c9 * __cse_43
        __cse_44 = qxb[n2_grad_apply_c9]
        w_grad_apply_c9b = w_grad_apply_c9b + px_grad_apply_c9 * __cse_44
        px_grad_apply_c9b = px_grad_apply_c9b + w_grad_apply_c9 * __cse_44
        __cse_45 = qxb[n1_grad_apply_c9]
        w_grad_apply_c9b = w_grad_apply_c9b + px_grad_apply_c9 * __cse_45
        px_grad_apply_c9b = px_grad_apply_c9b + w_grad_apply_c9 * __cse_45
        py_grad_apply_c9 = pop!(py_grad_apply_c9_stack)
        __oldb_1 = py_grad_apply_c9b
        py_grad_apply_c9b = 0.0
        __cse_46 = phi[n1_grad_apply_c9]
        gy1b[c_grad_apply_c9, 1] = gy1b[c_grad_apply_c9, 1] + __cse_46 * __oldb_1
        phib[n1_grad_apply_c9] = phib[n1_grad_apply_c9] + gy1[c_grad_apply_c9, 1] * __oldb_1
        __cse_47 = phi[n2_grad_apply_c9]
        gy1b[c_grad_apply_c9, 2] = gy1b[c_grad_apply_c9, 2] + __cse_47 * __oldb_1
        phib[n2_grad_apply_c9] = phib[n2_grad_apply_c9] + gy1[c_grad_apply_c9, 2] * __oldb_1
        __cse_48 = phi[n3_grad_apply_c9]
        gy1b[c_grad_apply_c9, 3] = gy1b[c_grad_apply_c9, 3] + __cse_48 * __oldb_1
        phib[n3_grad_apply_c9] = phib[n3_grad_apply_c9] + gy1[c_grad_apply_c9, 3] * __oldb_1
        px_grad_apply_c9 = pop!(px_grad_apply_c9_stack)
        __oldb_1 = px_grad_apply_c9b
        px_grad_apply_c9b = 0.0
        gx1b[c_grad_apply_c9, 1] = gx1b[c_grad_apply_c9, 1] + __cse_46 * __oldb_1
        phib[n1_grad_apply_c9] = phib[n1_grad_apply_c9] + gx1[c_grad_apply_c9, 1] * __oldb_1
        gx1b[c_grad_apply_c9, 2] = gx1b[c_grad_apply_c9, 2] + __cse_47 * __oldb_1
        phib[n2_grad_apply_c9] = phib[n2_grad_apply_c9] + gx1[c_grad_apply_c9, 2] * __oldb_1
        gx1b[c_grad_apply_c9, 3] = gx1b[c_grad_apply_c9, 3] + __cse_48 * __oldb_1
        phib[n3_grad_apply_c9] = phib[n3_grad_apply_c9] + gx1[c_grad_apply_c9, 3] * __oldb_1
        w_grad_apply_c9 = pop!(w_grad_apply_c9_stack)
        __oldb_1 = w_grad_apply_c9b
        w_grad_apply_c9b = 0.0
        area1b[c_grad_apply_c9] = area1b[c_grad_apply_c9] + 0.3333333333333333__oldb_1
    end
    for i_grad_apply_c9 = __inl_grad_apply_9_7:-1:1
        qyb[i_grad_apply_c9] = 0.0
        qxb[i_grad_apply_c9] = 0.0
    end
    for kk_mg_prs_c8 = maxit:-1:1
        __inl_cheb_sweep_12_3_mg_prs_c8 = pop!(__inl_cheb_sweep_12_3_mg_prs_c8_stack)
        __inl_cheb_sweep_16_3_mg_prs_c8 = pop!(__inl_cheb_sweep_16_3_mg_prs_c8_stack)
        __inl_cheb_sweep_7_3_mg_prs_c8 = pop!(__inl_cheb_sweep_7_3_mg_prs_c8_stack)
        delta_cheb_sweep_c12_mg_prs_c8 = pop!(delta_cheb_sweep_c12_mg_prs_c8_stack)
        delta_cheb_sweep_c16_mg_prs_c8 = pop!(delta_cheb_sweep_c16_mg_prs_c8_stack)
        delta_cheb_sweep_c7_mg_prs_c8 = pop!(delta_cheb_sweep_c7_mg_prs_c8_stack)
        rho1_cheb_sweep_c12_mg_prs_c8 = pop!(rho1_cheb_sweep_c12_mg_prs_c8_stack)
        rho1_cheb_sweep_c16_mg_prs_c8 = pop!(rho1_cheb_sweep_c16_mg_prs_c8_stack)
        rho1_cheb_sweep_c7_mg_prs_c8 = pop!(rho1_cheb_sweep_c7_mg_prs_c8_stack)
        rn_mg_prs_c8 = pop!(rn_mg_prs_c8_stack)
        sig_cheb_sweep_c12_mg_prs_c8 = pop!(sig_cheb_sweep_c12_mg_prs_c8_stack)
        sig_cheb_sweep_c16_mg_prs_c8 = pop!(sig_cheb_sweep_c16_mg_prs_c8_stack)
        sig_cheb_sweep_c7_mg_prs_c8 = pop!(sig_cheb_sweep_c7_mg_prs_c8_stack)
        theta_cheb_sweep_c12_mg_prs_c8 = pop!(theta_cheb_sweep_c12_mg_prs_c8_stack)
        theta_cheb_sweep_c16_mg_prs_c8 = pop!(theta_cheb_sweep_c16_mg_prs_c8_stack)
        theta_cheb_sweep_c7_mg_prs_c8 = pop!(theta_cheb_sweep_c7_mg_prs_c8_stack)
        ux_helm_apply_c1_residual_set_c17_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c17_mg_prs_c8_stack)
        ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack)
        ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack)
        ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack)
        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
        ux_helm_apply_c1_residual_set_c8_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c8_mg_prs_c8_stack)
        uy_helm_apply_c1_residual_set_c17_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c17_mg_prs_c8_stack)
        uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack)
        uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack)
        uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack)
        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
        uy_helm_apply_c1_residual_set_c8_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c8_mg_prs_c8_stack)
        w_helm_apply_c1_residual_set_c17_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c17_mg_prs_c8_stack)
        w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack)
        w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack)
        w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack)
        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
        w_helm_apply_c1_residual_set_c8_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c8_mg_prs_c8_stack)
        __branch = pop!(branch_stack)
        if __branch == 1
            __inl_cheb_sweep_12_3_mg_prs_c8 = pop!(__inl_cheb_sweep_12_3_mg_prs_c8_stack)
            __inl_cheb_sweep_16_3_mg_prs_c8 = pop!(__inl_cheb_sweep_16_3_mg_prs_c8_stack)
            __inl_cheb_sweep_7_3_mg_prs_c8 = pop!(__inl_cheb_sweep_7_3_mg_prs_c8_stack)
            delta_cheb_sweep_c12_mg_prs_c8 = pop!(delta_cheb_sweep_c12_mg_prs_c8_stack)
            delta_cheb_sweep_c16_mg_prs_c8 = pop!(delta_cheb_sweep_c16_mg_prs_c8_stack)
            delta_cheb_sweep_c7_mg_prs_c8 = pop!(delta_cheb_sweep_c7_mg_prs_c8_stack)
            rho1_cheb_sweep_c12_mg_prs_c8 = pop!(rho1_cheb_sweep_c12_mg_prs_c8_stack)
            rho1_cheb_sweep_c16_mg_prs_c8 = pop!(rho1_cheb_sweep_c16_mg_prs_c8_stack)
            rho1_cheb_sweep_c7_mg_prs_c8 = pop!(rho1_cheb_sweep_c7_mg_prs_c8_stack)
            sig_cheb_sweep_c12_mg_prs_c8 = pop!(sig_cheb_sweep_c12_mg_prs_c8_stack)
            sig_cheb_sweep_c16_mg_prs_c8 = pop!(sig_cheb_sweep_c16_mg_prs_c8_stack)
            sig_cheb_sweep_c7_mg_prs_c8 = pop!(sig_cheb_sweep_c7_mg_prs_c8_stack)
            theta_cheb_sweep_c12_mg_prs_c8 = pop!(theta_cheb_sweep_c12_mg_prs_c8_stack)
            theta_cheb_sweep_c16_mg_prs_c8 = pop!(theta_cheb_sweep_c16_mg_prs_c8_stack)
            theta_cheb_sweep_c7_mg_prs_c8 = pop!(theta_cheb_sweep_c7_mg_prs_c8_stack)
            ux_helm_apply_c1_residual_set_c17_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c17_mg_prs_c8_stack)
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack)
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack)
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack)
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
            ux_helm_apply_c1_residual_set_c8_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c8_mg_prs_c8_stack)
            uy_helm_apply_c1_residual_set_c17_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c17_mg_prs_c8_stack)
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack)
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack)
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack)
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
            uy_helm_apply_c1_residual_set_c8_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c8_mg_prs_c8_stack)
            w_helm_apply_c1_residual_set_c17_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c17_mg_prs_c8_stack)
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack)
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack)
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack)
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
            w_helm_apply_c1_residual_set_c8_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c8_mg_prs_c8_stack)
            __inl_residual_set_8_11_mg_prs_c8 = 8
            __inl_residual_set_8_12_mg_prs_c8 = 512
            __inl_residual_set_8_13_mg_prs_c8 = 297
            __inl_restrict_to_9_3_mg_prs_c8 = 297
            __inl_restrict_to_9_4_mg_prs_c8 = 85
            __inl_zero_at_10_3_mg_prs_c8 = 4
            __inl_fill_zero_11_2_mg_prs_c8 = 85
            __inl_prolong_set_13_3_mg_prs_c8 = 297
            __inl_zero_at_14_3_mg_prs_c8 = 8
            __inl_add_to_15_3_mg_prs_c8 = 297
            __inl_residual_set_17_11_mg_prs_c8 = 8
            __inl_residual_set_17_12_mg_prs_c8 = 512
            __inl_residual_set_17_13_mg_prs_c8 = 297
            __inl_sqnorm_set_18_2_mg_prs_c8 = 297
            rn_mg_prs_c8b = 0.0
            __inl_sqnorm_set_18_2_mg_prs_c8 = pop!(tripcount_stack)
            for i_sqnorm_set_c18_mg_prs_c8 = __inl_sqnorm_set_18_2_mg_prs_c8:-1:1
                __cse_49 = r1[i_sqnorm_set_c18_mg_prs_c8] * rnvb[1]
                r1b[i_sqnorm_set_c18_mg_prs_c8] = r1b[i_sqnorm_set_c18_mg_prs_c8] + __cse_49
                r1b[i_sqnorm_set_c18_mg_prs_c8] = r1b[i_sqnorm_set_c18_mg_prs_c8] + __cse_49
            end
            rnvb[1] = 0.0
            __inl_residual_set_17_11_mg_prs_c8 = pop!(tripcount_stack)
            for k_zero_at_c2_residual_set_c17_mg_prs_c8 = __inl_residual_set_17_11_mg_prs_c8:-1:1
                v_zero_at_c2_residual_set_c17_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c17_mg_prs_c8]
                r1[v_zero_at_c2_residual_set_c17_mg_prs_c8] = pop!(r1_stack)
                r1b[v_zero_at_c2_residual_set_c17_mg_prs_c8] = 0.0
            end
            __inl_residual_set_17_13_mg_prs_c8 = pop!(tripcount_stack)
            for i_residual_set_c17_mg_prs_c8 = __inl_residual_set_17_13_mg_prs_c8:-1:1
                r1[i_residual_set_c17_mg_prs_c8] = pop!(r1_stack)
                __oldb_1 = r1b[i_residual_set_c17_mg_prs_c8]
                r1b[i_residual_set_c17_mg_prs_c8] = 0.0
                fpb[i_residual_set_c17_mg_prs_c8] = fpb[i_residual_set_c17_mg_prs_c8] + __oldb_1
                r1b[i_residual_set_c17_mg_prs_c8] = r1b[i_residual_set_c17_mg_prs_c8] + -__oldb_1
            end
            __inl_residual_set_17_12_mg_prs_c8 = pop!(tripcount_stack)
            for c_helm_apply_c1_residual_set_c17_mg_prs_c8 = __inl_residual_set_17_12_mg_prs_c8:-1:1
                n1_helm_apply_c1_residual_set_c17_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1]
                n2_helm_apply_c1_residual_set_c17_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2]
                n3_helm_apply_c1_residual_set_c17_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3]
                r1[n3_helm_apply_c1_residual_set_c17_mg_prs_c8] = pop!(r1_stack)
                __cse_50 = gx1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3]
                __cse_51 = gy1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3]
                __cse_52 = r1b[n3_helm_apply_c1_residual_set_c17_mg_prs_c8]
                w_helm_apply_c1_residual_set_c17_mg_prs_c8b = w_helm_apply_c1_residual_set_c17_mg_prs_c8b + (__cse_50 * ux_helm_apply_c1_residual_set_c17_mg_prs_c8 + __cse_51 * uy_helm_apply_c1_residual_set_c17_mg_prs_c8) * __cse_52
                __cse_53 = w_helm_apply_c1_residual_set_c17_mg_prs_c8 * __cse_52
                gx1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3] = gx1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3] + ux_helm_apply_c1_residual_set_c17_mg_prs_c8 * __cse_53
                ux_helm_apply_c1_residual_set_c17_mg_prs_c8b = ux_helm_apply_c1_residual_set_c17_mg_prs_c8b + __cse_50 * __cse_53
                gy1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3] = gy1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3] + uy_helm_apply_c1_residual_set_c17_mg_prs_c8 * __cse_53
                uy_helm_apply_c1_residual_set_c17_mg_prs_c8b = uy_helm_apply_c1_residual_set_c17_mg_prs_c8b + __cse_51 * __cse_53
                r1[n2_helm_apply_c1_residual_set_c17_mg_prs_c8] = pop!(r1_stack)
                __cse_54 = gx1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2]
                __cse_55 = gy1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2]
                __cse_56 = r1b[n2_helm_apply_c1_residual_set_c17_mg_prs_c8]
                w_helm_apply_c1_residual_set_c17_mg_prs_c8b = w_helm_apply_c1_residual_set_c17_mg_prs_c8b + (__cse_54 * ux_helm_apply_c1_residual_set_c17_mg_prs_c8 + __cse_55 * uy_helm_apply_c1_residual_set_c17_mg_prs_c8) * __cse_56
                __cse_57 = w_helm_apply_c1_residual_set_c17_mg_prs_c8 * __cse_56
                gx1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2] = gx1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2] + ux_helm_apply_c1_residual_set_c17_mg_prs_c8 * __cse_57
                ux_helm_apply_c1_residual_set_c17_mg_prs_c8b = ux_helm_apply_c1_residual_set_c17_mg_prs_c8b + __cse_54 * __cse_57
                gy1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2] = gy1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2] + uy_helm_apply_c1_residual_set_c17_mg_prs_c8 * __cse_57
                uy_helm_apply_c1_residual_set_c17_mg_prs_c8b = uy_helm_apply_c1_residual_set_c17_mg_prs_c8b + __cse_55 * __cse_57
                r1[n1_helm_apply_c1_residual_set_c17_mg_prs_c8] = pop!(r1_stack)
                __cse_58 = gx1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1]
                __cse_59 = gy1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1]
                __cse_60 = r1b[n1_helm_apply_c1_residual_set_c17_mg_prs_c8]
                w_helm_apply_c1_residual_set_c17_mg_prs_c8b = w_helm_apply_c1_residual_set_c17_mg_prs_c8b + (__cse_58 * ux_helm_apply_c1_residual_set_c17_mg_prs_c8 + __cse_59 * uy_helm_apply_c1_residual_set_c17_mg_prs_c8) * __cse_60
                __cse_61 = w_helm_apply_c1_residual_set_c17_mg_prs_c8 * __cse_60
                gx1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1] = gx1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1] + ux_helm_apply_c1_residual_set_c17_mg_prs_c8 * __cse_61
                ux_helm_apply_c1_residual_set_c17_mg_prs_c8b = ux_helm_apply_c1_residual_set_c17_mg_prs_c8b + __cse_58 * __cse_61
                gy1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1] = gy1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1] + uy_helm_apply_c1_residual_set_c17_mg_prs_c8 * __cse_61
                uy_helm_apply_c1_residual_set_c17_mg_prs_c8b = uy_helm_apply_c1_residual_set_c17_mg_prs_c8b + __cse_59 * __cse_61
                w_helm_apply_c1_residual_set_c17_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c17_mg_prs_c8_stack)
                __oldb_1 = w_helm_apply_c1_residual_set_c17_mg_prs_c8b
                w_helm_apply_c1_residual_set_c17_mg_prs_c8b = 0.0
                area1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8] = area1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8] + __inl_mg_prs_8_2 * __oldb_1
                uy_helm_apply_c1_residual_set_c17_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c17_mg_prs_c8_stack)
                __oldb_1 = uy_helm_apply_c1_residual_set_c17_mg_prs_c8b
                uy_helm_apply_c1_residual_set_c17_mg_prs_c8b = 0.0
                __cse_62 = phi[n1_helm_apply_c1_residual_set_c17_mg_prs_c8]
                gy1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1] = gy1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1] + __cse_62 * __oldb_1
                phib[n1_helm_apply_c1_residual_set_c17_mg_prs_c8] = phib[n1_helm_apply_c1_residual_set_c17_mg_prs_c8] + __cse_59 * __oldb_1
                __cse_63 = phi[n2_helm_apply_c1_residual_set_c17_mg_prs_c8]
                gy1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2] = gy1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2] + __cse_63 * __oldb_1
                phib[n2_helm_apply_c1_residual_set_c17_mg_prs_c8] = phib[n2_helm_apply_c1_residual_set_c17_mg_prs_c8] + __cse_55 * __oldb_1
                __cse_64 = phi[n3_helm_apply_c1_residual_set_c17_mg_prs_c8]
                gy1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3] = gy1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3] + __cse_64 * __oldb_1
                phib[n3_helm_apply_c1_residual_set_c17_mg_prs_c8] = phib[n3_helm_apply_c1_residual_set_c17_mg_prs_c8] + __cse_51 * __oldb_1
                ux_helm_apply_c1_residual_set_c17_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c17_mg_prs_c8_stack)
                __oldb_1 = ux_helm_apply_c1_residual_set_c17_mg_prs_c8b
                ux_helm_apply_c1_residual_set_c17_mg_prs_c8b = 0.0
                gx1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1] = gx1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1] + __cse_62 * __oldb_1
                phib[n1_helm_apply_c1_residual_set_c17_mg_prs_c8] = phib[n1_helm_apply_c1_residual_set_c17_mg_prs_c8] + __cse_58 * __oldb_1
                gx1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2] = gx1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2] + __cse_63 * __oldb_1
                phib[n2_helm_apply_c1_residual_set_c17_mg_prs_c8] = phib[n2_helm_apply_c1_residual_set_c17_mg_prs_c8] + __cse_54 * __oldb_1
                gx1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3] = gx1b[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3] + __cse_64 * __oldb_1
                phib[n3_helm_apply_c1_residual_set_c17_mg_prs_c8] = phib[n3_helm_apply_c1_residual_set_c17_mg_prs_c8] + __cse_50 * __oldb_1
            end
            __inl_residual_set_17_13_mg_prs_c8 = pop!(tripcount_stack)
            for i_helm_apply_c1_residual_set_c17_mg_prs_c8 = __inl_residual_set_17_13_mg_prs_c8:-1:1
                r1[i_helm_apply_c1_residual_set_c17_mg_prs_c8] = pop!(r1_stack)
                __oldb_1 = r1b[i_helm_apply_c1_residual_set_c17_mg_prs_c8]
                r1b[i_helm_apply_c1_residual_set_c17_mg_prs_c8] = 0.0
                m1b[i_helm_apply_c1_residual_set_c17_mg_prs_c8] = m1b[i_helm_apply_c1_residual_set_c17_mg_prs_c8] + (__inl_mg_prs_8_1 * phi[i_helm_apply_c1_residual_set_c17_mg_prs_c8]) * __oldb_1
                phib[i_helm_apply_c1_residual_set_c17_mg_prs_c8] = phib[i_helm_apply_c1_residual_set_c17_mg_prs_c8] + (__inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c17_mg_prs_c8]) * __oldb_1
            end
            for sc3_mg_prs_c8 = nu2:-1:1
                rho1_cheb_sweep_c16_mg_prs_c8 = pop!(rho1_cheb_sweep_c16_mg_prs_c8_stack)
                rho_cheb_sweep_c16_mg_prs_c8 = pop!(rho_cheb_sweep_c16_mg_prs_c8_stack)
                ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack)
                ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
                uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack)
                uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
                w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack)
                w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
                __inl_cheb_sweep_16_17_mg_prs_c8 = 8
                __inl_cheb_sweep_16_18_mg_prs_c8 = 512
                __inl_cheb_sweep_16_19_mg_prs_c8 = 297
                for j_cheb_sweep_c16_mg_prs_c8 = cdeg:-1:2
                    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
                    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
                    w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
                    rho_cheb_sweep_c16_mg_prs_c8 = pop!(rho_cheb_sweep_c16_mg_prs_c8_stack)
                    __oldb_1 = rho_cheb_sweep_c16_mg_prs_c8b
                    rho_cheb_sweep_c16_mg_prs_c8b = 0.0
                    rho1_cheb_sweep_c16_mg_prs_c8b = rho1_cheb_sweep_c16_mg_prs_c8b + __oldb_1
                    __inl_cheb_sweep_16_19_mg_prs_c8 = pop!(tripcount_stack)
                    for i2_cheb_sweep_c16_mg_prs_c8 = __inl_cheb_sweep_16_19_mg_prs_c8:-1:1
                        phi[i2_cheb_sweep_c16_mg_prs_c8] = pop!(phi_stack)
                        e1b[i2_cheb_sweep_c16_mg_prs_c8] = e1b[i2_cheb_sweep_c16_mg_prs_c8] + phib[i2_cheb_sweep_c16_mg_prs_c8]
                        e1[i2_cheb_sweep_c16_mg_prs_c8] = pop!(e1_stack)
                        __oldb_1 = e1b[i2_cheb_sweep_c16_mg_prs_c8]
                        e1b[i2_cheb_sweep_c16_mg_prs_c8] = 0.0
                        __cse_65 = e1[i2_cheb_sweep_c16_mg_prs_c8]
                        rho1_cheb_sweep_c16_mg_prs_c8b = rho1_cheb_sweep_c16_mg_prs_c8b + (rho_cheb_sweep_c16_mg_prs_c8 * __cse_65) * __oldb_1
                        rho_cheb_sweep_c16_mg_prs_c8b = rho_cheb_sweep_c16_mg_prs_c8b + (rho1_cheb_sweep_c16_mg_prs_c8 * __cse_65) * __oldb_1
                        e1b[i2_cheb_sweep_c16_mg_prs_c8] = e1b[i2_cheb_sweep_c16_mg_prs_c8] + (rho1_cheb_sweep_c16_mg_prs_c8 * rho_cheb_sweep_c16_mg_prs_c8) * __oldb_1
                        __cse_66 = r1[i2_cheb_sweep_c16_mg_prs_c8]
                        __cse_67 = dg1[i2_cheb_sweep_c16_mg_prs_c8]
                        __cse_68 = (1.0 / __cse_67) * __oldb_1
                        __cse_69 = __cse_66 * __cse_68
                        rho1_cheb_sweep_c16_mg_prs_c8b = rho1_cheb_sweep_c16_mg_prs_c8b + 2.0 * ((1.0 / delta_cheb_sweep_c16_mg_prs_c8) * __cse_69)
                        __cse_70 = 2.0rho1_cheb_sweep_c16_mg_prs_c8
                        delta_cheb_sweep_c16_mg_prs_c8b = delta_cheb_sweep_c16_mg_prs_c8b + -(__cse_70 / delta_cheb_sweep_c16_mg_prs_c8 ^ 2) * __cse_69
                        __cse_71 = __cse_70 / delta_cheb_sweep_c16_mg_prs_c8
                        r1b[i2_cheb_sweep_c16_mg_prs_c8] = r1b[i2_cheb_sweep_c16_mg_prs_c8] + __cse_71 * __cse_68
                        dg1b[i2_cheb_sweep_c16_mg_prs_c8] = dg1b[i2_cheb_sweep_c16_mg_prs_c8] + -((__cse_71 * __cse_66) / __cse_67 ^ 2) * __oldb_1
                    end
                    __inl_cheb_sweep_16_17_mg_prs_c8 = pop!(tripcount_stack)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = __inl_cheb_sweep_16_17_mg_prs_c8:-1:1
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = pop!(r1_stack)
                        r1b[v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = 0.0
                    end
                    __inl_cheb_sweep_16_19_mg_prs_c8 = pop!(tripcount_stack)
                    for i_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = __inl_cheb_sweep_16_19_mg_prs_c8:-1:1
                        r1[i_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = pop!(r1_stack)
                        __oldb_1 = r1b[i_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                        r1b[i_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = 0.0
                        fpb[i_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = fpb[i_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + __oldb_1
                        r1b[i_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = r1b[i_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + -__oldb_1
                    end
                    __inl_cheb_sweep_16_18_mg_prs_c8 = pop!(tripcount_stack)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = __inl_cheb_sweep_16_18_mg_prs_c8:-1:1
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3]
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = pop!(r1_stack)
                        __cse_72 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3]
                        __cse_73 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3]
                        __cse_74 = r1b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b + (__cse_72 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 + __cse_73 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8) * __cse_74
                        __cse_75 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 * __cse_74
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 * __cse_75
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b + __cse_72 * __cse_75
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 * __cse_75
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b + __cse_73 * __cse_75
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = pop!(r1_stack)
                        __cse_76 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2]
                        __cse_77 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2]
                        __cse_78 = r1b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b + (__cse_76 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 + __cse_77 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8) * __cse_78
                        __cse_79 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 * __cse_78
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 * __cse_79
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b + __cse_76 * __cse_79
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 * __cse_79
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b + __cse_77 * __cse_79
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = pop!(r1_stack)
                        __cse_80 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1]
                        __cse_81 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1]
                        __cse_82 = r1b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b + (__cse_80 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 + __cse_81 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8) * __cse_82
                        __cse_83 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 * __cse_82
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 * __cse_83
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b + __cse_80 * __cse_83
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 * __cse_83
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b + __cse_81 * __cse_83
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
                        __oldb_1 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b = 0.0
                        area1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = area1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + __inl_mg_prs_8_2 * __oldb_1
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
                        __oldb_1 = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b = 0.0
                        __cse_84 = phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1] + __cse_84 * __oldb_1
                        phib[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = phib[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + __cse_81 * __oldb_1
                        __cse_85 = phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2] + __cse_85 * __oldb_1
                        phib[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = phib[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + __cse_77 * __oldb_1
                        __cse_86 = phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3] + __cse_86 * __oldb_1
                        phib[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = phib[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + __cse_73 * __oldb_1
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8_stack)
                        __oldb_1 = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8b = 0.0
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1] + __cse_84 * __oldb_1
                        phib[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = phib[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + __cse_80 * __oldb_1
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2] + __cse_85 * __oldb_1
                        phib[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = phib[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + __cse_76 * __oldb_1
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3] + __cse_86 * __oldb_1
                        phib[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = phib[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + __cse_72 * __oldb_1
                    end
                    __inl_cheb_sweep_16_19_mg_prs_c8 = pop!(tripcount_stack)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = __inl_cheb_sweep_16_19_mg_prs_c8:-1:1
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = pop!(r1_stack)
                        __oldb_1 = r1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                        r1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = 0.0
                        m1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = m1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + (__inl_mg_prs_8_1 * phi[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8]) * __oldb_1
                        phib[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = phib[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + (__inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8]) * __oldb_1
                    end
                    rho1_cheb_sweep_c16_mg_prs_c8 = pop!(rho1_cheb_sweep_c16_mg_prs_c8_stack)
                    __oldb_1 = rho1_cheb_sweep_c16_mg_prs_c8b
                    rho1_cheb_sweep_c16_mg_prs_c8b = 0.0
                    __cse_87 = -(1.0 / (2.0sig_cheb_sweep_c16_mg_prs_c8 - rho_cheb_sweep_c16_mg_prs_c8) ^ 2) * __oldb_1
                    sig_cheb_sweep_c16_mg_prs_c8b = sig_cheb_sweep_c16_mg_prs_c8b + 2.0__cse_87
                    rho_cheb_sweep_c16_mg_prs_c8b = rho_cheb_sweep_c16_mg_prs_c8b + -__cse_87
                end
                __inl_cheb_sweep_16_19_mg_prs_c8 = pop!(tripcount_stack)
                for i_cheb_sweep_c16_mg_prs_c8 = __inl_cheb_sweep_16_19_mg_prs_c8:-1:1
                    phi[i_cheb_sweep_c16_mg_prs_c8] = pop!(phi_stack)
                    e1b[i_cheb_sweep_c16_mg_prs_c8] = e1b[i_cheb_sweep_c16_mg_prs_c8] + phib[i_cheb_sweep_c16_mg_prs_c8]
                    e1[i_cheb_sweep_c16_mg_prs_c8] = pop!(e1_stack)
                    __oldb_1 = e1b[i_cheb_sweep_c16_mg_prs_c8]
                    e1b[i_cheb_sweep_c16_mg_prs_c8] = 0.0
                    __cse_88 = dg1[i_cheb_sweep_c16_mg_prs_c8]
                    __cse_89 = __cse_88 * theta_cheb_sweep_c16_mg_prs_c8
                    r1b[i_cheb_sweep_c16_mg_prs_c8] = r1b[i_cheb_sweep_c16_mg_prs_c8] + (1.0 / __cse_89) * __oldb_1
                    __cse_90 = -(r1[i_cheb_sweep_c16_mg_prs_c8] / __cse_89 ^ 2) * __oldb_1
                    dg1b[i_cheb_sweep_c16_mg_prs_c8] = dg1b[i_cheb_sweep_c16_mg_prs_c8] + theta_cheb_sweep_c16_mg_prs_c8 * __cse_90
                    theta_cheb_sweep_c16_mg_prs_c8b = theta_cheb_sweep_c16_mg_prs_c8b + __cse_88 * __cse_90
                end
                __inl_cheb_sweep_16_17_mg_prs_c8 = pop!(tripcount_stack)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = __inl_cheb_sweep_16_17_mg_prs_c8:-1:1
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = pop!(r1_stack)
                    r1b[v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = 0.0
                end
                __inl_cheb_sweep_16_19_mg_prs_c8 = pop!(tripcount_stack)
                for i_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = __inl_cheb_sweep_16_19_mg_prs_c8:-1:1
                    r1[i_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = pop!(r1_stack)
                    __oldb_1 = r1b[i_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                    r1b[i_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = 0.0
                    fpb[i_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = fpb[i_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + __oldb_1
                    r1b[i_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = r1b[i_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + -__oldb_1
                end
                __inl_cheb_sweep_16_18_mg_prs_c8 = pop!(tripcount_stack)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = __inl_cheb_sweep_16_18_mg_prs_c8:-1:1
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3]
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = pop!(r1_stack)
                    __cse_91 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3]
                    __cse_92 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3]
                    __cse_93 = r1b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b + (__cse_91 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 + __cse_92 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8) * __cse_93
                    __cse_94 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 * __cse_93
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 * __cse_94
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b + __cse_91 * __cse_94
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 * __cse_94
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b + __cse_92 * __cse_94
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = pop!(r1_stack)
                    __cse_95 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2]
                    __cse_96 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2]
                    __cse_97 = r1b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b + (__cse_95 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 + __cse_96 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8) * __cse_97
                    __cse_98 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 * __cse_97
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 * __cse_98
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b + __cse_95 * __cse_98
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 * __cse_98
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b + __cse_96 * __cse_98
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = pop!(r1_stack)
                    __cse_99 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1]
                    __cse_100 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1]
                    __cse_101 = r1b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b + (__cse_99 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 + __cse_100 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8) * __cse_101
                    __cse_102 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 * __cse_101
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 * __cse_102
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b + __cse_99 * __cse_102
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 * __cse_102
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b + __cse_100 * __cse_102
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack)
                    __oldb_1 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b = 0.0
                    area1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = area1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + __inl_mg_prs_8_2 * __oldb_1
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack)
                    __oldb_1 = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b = 0.0
                    __cse_103 = phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1] + __cse_103 * __oldb_1
                    phib[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = phib[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + __cse_100 * __oldb_1
                    __cse_104 = phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2] + __cse_104 * __oldb_1
                    phib[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = phib[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + __cse_96 * __oldb_1
                    __cse_105 = phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3] + __cse_105 * __oldb_1
                    phib[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = phib[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + __cse_92 * __oldb_1
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8_stack)
                    __oldb_1 = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8b = 0.0
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1] + __cse_103 * __oldb_1
                    phib[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = phib[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + __cse_99 * __oldb_1
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2] + __cse_104 * __oldb_1
                    phib[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = phib[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + __cse_95 * __oldb_1
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3] + __cse_105 * __oldb_1
                    phib[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = phib[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + __cse_91 * __oldb_1
                end
                __inl_cheb_sweep_16_19_mg_prs_c8 = pop!(tripcount_stack)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = __inl_cheb_sweep_16_19_mg_prs_c8:-1:1
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = pop!(r1_stack)
                    __oldb_1 = r1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                    r1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = 0.0
                    m1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = m1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + (__inl_mg_prs_8_1 * phi[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8]) * __oldb_1
                    phib[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = phib[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + (__inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8]) * __oldb_1
                end
                __oldb_0 = rho_cheb_sweep_c16_mg_prs_c8b
                rho_cheb_sweep_c16_mg_prs_c8b = 0.0
                sig_cheb_sweep_c16_mg_prs_c8b = sig_cheb_sweep_c16_mg_prs_c8b + -(1.0 / sig_cheb_sweep_c16_mg_prs_c8 ^ 2) * __oldb_0
                sig_cheb_sweep_c16_mg_prs_c8 = pop!(sig_cheb_sweep_c16_mg_prs_c8_stack)
                __oldb_1 = sig_cheb_sweep_c16_mg_prs_c8b
                sig_cheb_sweep_c16_mg_prs_c8b = 0.0
                theta_cheb_sweep_c16_mg_prs_c8b = theta_cheb_sweep_c16_mg_prs_c8b + (1.0 / delta_cheb_sweep_c16_mg_prs_c8) * __oldb_1
                delta_cheb_sweep_c16_mg_prs_c8b = delta_cheb_sweep_c16_mg_prs_c8b + -(theta_cheb_sweep_c16_mg_prs_c8 / delta_cheb_sweep_c16_mg_prs_c8 ^ 2) * __oldb_1
                delta_cheb_sweep_c16_mg_prs_c8 = pop!(delta_cheb_sweep_c16_mg_prs_c8_stack)
                __oldb_1 = delta_cheb_sweep_c16_mg_prs_c8b
                delta_cheb_sweep_c16_mg_prs_c8b = 0.0
                __cse_106 = 0.5__oldb_1
                __inl_cheb_sweep_16_3_mg_prs_c8b = __inl_cheb_sweep_16_3_mg_prs_c8b + __cse_106
                lmin_cheb_sweep_c16_mg_prs_c8b = lmin_cheb_sweep_c16_mg_prs_c8b + -__cse_106
                theta_cheb_sweep_c16_mg_prs_c8 = pop!(theta_cheb_sweep_c16_mg_prs_c8_stack)
                __oldb_1 = theta_cheb_sweep_c16_mg_prs_c8b
                theta_cheb_sweep_c16_mg_prs_c8b = 0.0
                __cse_107 = 0.5__oldb_1
                __inl_cheb_sweep_16_3_mg_prs_c8b = __inl_cheb_sweep_16_3_mg_prs_c8b + __cse_107
                lmin_cheb_sweep_c16_mg_prs_c8b = lmin_cheb_sweep_c16_mg_prs_c8b + __cse_107
                __oldb_0 = lmin_cheb_sweep_c16_mg_prs_c8b
                lmin_cheb_sweep_c16_mg_prs_c8b = 0.0
                __inl_cheb_sweep_16_3_mg_prs_c8b = __inl_cheb_sweep_16_3_mg_prs_c8b + (1.0 / cratio) * __oldb_0
                cratiob = cratiob + -(__inl_cheb_sweep_16_3_mg_prs_c8 / cratio ^ 2) * __oldb_0
                __inl_cheb_sweep_16_3_mg_prs_c8 = pop!(__inl_cheb_sweep_16_3_mg_prs_c8_stack)
                __oldb_1 = __inl_cheb_sweep_16_3_mg_prs_c8b
                __inl_cheb_sweep_16_3_mg_prs_c8b = 0.0
                lmaxb[2] = lmaxb[2] + __oldb_1
            end
            __inl_add_to_15_3_mg_prs_c8 = pop!(tripcount_stack)
            for i_add_to_c15_mg_prs_c8 = __inl_add_to_15_3_mg_prs_c8:-1:1
                phi[i_add_to_c15_mg_prs_c8] = pop!(phi_stack)
                e1b[i_add_to_c15_mg_prs_c8] = e1b[i_add_to_c15_mg_prs_c8] + phib[i_add_to_c15_mg_prs_c8]
            end
            __inl_zero_at_14_3_mg_prs_c8 = pop!(tripcount_stack)
            for k_zero_at_c14_mg_prs_c8 = __inl_zero_at_14_3_mg_prs_c8:-1:1
                v_zero_at_c14_mg_prs_c8 = lp1[k_zero_at_c14_mg_prs_c8]
                e1[v_zero_at_c14_mg_prs_c8] = pop!(e1_stack)
                e1b[v_zero_at_c14_mg_prs_c8] = 0.0
            end
            __inl_prolong_set_13_3_mg_prs_c8 = pop!(tripcount_stack)
            for i_prolong_set_c13_mg_prs_c8 = __inl_prolong_set_13_3_mg_prs_c8:-1:1
                p1_prolong_set_c13_mg_prs_c8 = par1[i_prolong_set_c13_mg_prs_c8, 1]
                p2_prolong_set_c13_mg_prs_c8 = par1[i_prolong_set_c13_mg_prs_c8, 2]
                e1[i_prolong_set_c13_mg_prs_c8] = pop!(e1_stack)
                __oldb_1 = e1b[i_prolong_set_c13_mg_prs_c8]
                e1b[i_prolong_set_c13_mg_prs_c8] = 0.0
                __cse_108 = 0.5__oldb_1
                u0b[p1_prolong_set_c13_mg_prs_c8] = u0b[p1_prolong_set_c13_mg_prs_c8] + __cse_108
                u0b[p2_prolong_set_c13_mg_prs_c8] = u0b[p2_prolong_set_c13_mg_prs_c8] + __cse_108
            end
            for sb2_mg_prs_c8 = ncs:-1:1
                rho1_cheb_sweep_c12_mg_prs_c8 = pop!(rho1_cheb_sweep_c12_mg_prs_c8_stack)
                rho_cheb_sweep_c12_mg_prs_c8 = pop!(rho_cheb_sweep_c12_mg_prs_c8_stack)
                ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack)
                ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
                uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack)
                uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
                w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack)
                w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
                __inl_cheb_sweep_12_17_mg_prs_c8 = 4
                __inl_cheb_sweep_12_18_mg_prs_c8 = 128
                __inl_cheb_sweep_12_19_mg_prs_c8 = 85
                for j_cheb_sweep_c12_mg_prs_c8 = cdeg0:-1:2
                    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
                    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
                    w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
                    rho_cheb_sweep_c12_mg_prs_c8 = pop!(rho_cheb_sweep_c12_mg_prs_c8_stack)
                    __oldb_1 = rho_cheb_sweep_c12_mg_prs_c8b
                    rho_cheb_sweep_c12_mg_prs_c8b = 0.0
                    rho1_cheb_sweep_c12_mg_prs_c8b = rho1_cheb_sweep_c12_mg_prs_c8b + __oldb_1
                    __inl_cheb_sweep_12_19_mg_prs_c8 = pop!(tripcount_stack)
                    for i2_cheb_sweep_c12_mg_prs_c8 = __inl_cheb_sweep_12_19_mg_prs_c8:-1:1
                        u0[i2_cheb_sweep_c12_mg_prs_c8] = pop!(u0_stack)
                        e0b[i2_cheb_sweep_c12_mg_prs_c8] = e0b[i2_cheb_sweep_c12_mg_prs_c8] + u0b[i2_cheb_sweep_c12_mg_prs_c8]
                        e0[i2_cheb_sweep_c12_mg_prs_c8] = pop!(e0_stack)
                        __oldb_1 = e0b[i2_cheb_sweep_c12_mg_prs_c8]
                        e0b[i2_cheb_sweep_c12_mg_prs_c8] = 0.0
                        __cse_109 = e0[i2_cheb_sweep_c12_mg_prs_c8]
                        rho1_cheb_sweep_c12_mg_prs_c8b = rho1_cheb_sweep_c12_mg_prs_c8b + (rho_cheb_sweep_c12_mg_prs_c8 * __cse_109) * __oldb_1
                        rho_cheb_sweep_c12_mg_prs_c8b = rho_cheb_sweep_c12_mg_prs_c8b + (rho1_cheb_sweep_c12_mg_prs_c8 * __cse_109) * __oldb_1
                        e0b[i2_cheb_sweep_c12_mg_prs_c8] = e0b[i2_cheb_sweep_c12_mg_prs_c8] + (rho1_cheb_sweep_c12_mg_prs_c8 * rho_cheb_sweep_c12_mg_prs_c8) * __oldb_1
                        __cse_110 = r0[i2_cheb_sweep_c12_mg_prs_c8]
                        __cse_111 = dg0[i2_cheb_sweep_c12_mg_prs_c8]
                        __cse_112 = (1.0 / __cse_111) * __oldb_1
                        __cse_113 = __cse_110 * __cse_112
                        rho1_cheb_sweep_c12_mg_prs_c8b = rho1_cheb_sweep_c12_mg_prs_c8b + 2.0 * ((1.0 / delta_cheb_sweep_c12_mg_prs_c8) * __cse_113)
                        __cse_114 = 2.0rho1_cheb_sweep_c12_mg_prs_c8
                        delta_cheb_sweep_c12_mg_prs_c8b = delta_cheb_sweep_c12_mg_prs_c8b + -(__cse_114 / delta_cheb_sweep_c12_mg_prs_c8 ^ 2) * __cse_113
                        __cse_115 = __cse_114 / delta_cheb_sweep_c12_mg_prs_c8
                        r0b[i2_cheb_sweep_c12_mg_prs_c8] = r0b[i2_cheb_sweep_c12_mg_prs_c8] + __cse_115 * __cse_112
                        dg0b[i2_cheb_sweep_c12_mg_prs_c8] = dg0b[i2_cheb_sweep_c12_mg_prs_c8] + -((__cse_115 * __cse_110) / __cse_111 ^ 2) * __oldb_1
                    end
                    __inl_cheb_sweep_12_17_mg_prs_c8 = pop!(tripcount_stack)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = __inl_cheb_sweep_12_17_mg_prs_c8:-1:1
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = lp0[k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                        r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = pop!(r0_stack)
                        r0b[v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = 0.0
                    end
                    __inl_cheb_sweep_12_19_mg_prs_c8 = pop!(tripcount_stack)
                    for i_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = __inl_cheb_sweep_12_19_mg_prs_c8:-1:1
                        r0[i_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = pop!(r0_stack)
                        __oldb_1 = r0b[i_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                        r0b[i_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = 0.0
                        f0b[i_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = f0b[i_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + __oldb_1
                        r0b[i_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = r0b[i_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + -__oldb_1
                    end
                    __inl_cheb_sweep_12_18_mg_prs_c8 = pop!(tripcount_stack)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = __inl_cheb_sweep_12_18_mg_prs_c8:-1:1
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3]
                        r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = pop!(r0_stack)
                        __cse_116 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3]
                        __cse_117 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3]
                        __cse_118 = r0b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b + (__cse_116 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 + __cse_117 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8) * __cse_118
                        __cse_119 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 * __cse_118
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 * __cse_119
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b + __cse_116 * __cse_119
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 * __cse_119
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b + __cse_117 * __cse_119
                        r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = pop!(r0_stack)
                        __cse_120 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2]
                        __cse_121 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2]
                        __cse_122 = r0b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b + (__cse_120 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 + __cse_121 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8) * __cse_122
                        __cse_123 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 * __cse_122
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 * __cse_123
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b + __cse_120 * __cse_123
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 * __cse_123
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b + __cse_121 * __cse_123
                        r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = pop!(r0_stack)
                        __cse_124 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1]
                        __cse_125 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1]
                        __cse_126 = r0b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b + (__cse_124 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 + __cse_125 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8) * __cse_126
                        __cse_127 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 * __cse_126
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 * __cse_127
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b + __cse_124 * __cse_127
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 * __cse_127
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b + __cse_125 * __cse_127
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
                        __oldb_1 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b = 0.0
                        area0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = area0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + __inl_mg_prs_8_2 * __oldb_1
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
                        __oldb_1 = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b = 0.0
                        __cse_128 = u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1] + __cse_128 * __oldb_1
                        u0b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = u0b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + __cse_125 * __oldb_1
                        __cse_129 = u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2] + __cse_129 * __oldb_1
                        u0b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = u0b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + __cse_121 * __oldb_1
                        __cse_130 = u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3] + __cse_130 * __oldb_1
                        u0b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = u0b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + __cse_117 * __oldb_1
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8_stack)
                        __oldb_1 = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8b = 0.0
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1] + __cse_128 * __oldb_1
                        u0b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = u0b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + __cse_124 * __oldb_1
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2] + __cse_129 * __oldb_1
                        u0b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = u0b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + __cse_120 * __oldb_1
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3] + __cse_130 * __oldb_1
                        u0b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = u0b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + __cse_116 * __oldb_1
                    end
                    __inl_cheb_sweep_12_19_mg_prs_c8 = pop!(tripcount_stack)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = __inl_cheb_sweep_12_19_mg_prs_c8:-1:1
                        r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = pop!(r0_stack)
                        __oldb_1 = r0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                        r0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = 0.0
                        m0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = m0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + (__inl_mg_prs_8_1 * u0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8]) * __oldb_1
                        u0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = u0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + (__inl_mg_prs_8_1 * m0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8]) * __oldb_1
                    end
                    rho1_cheb_sweep_c12_mg_prs_c8 = pop!(rho1_cheb_sweep_c12_mg_prs_c8_stack)
                    __oldb_1 = rho1_cheb_sweep_c12_mg_prs_c8b
                    rho1_cheb_sweep_c12_mg_prs_c8b = 0.0
                    __cse_131 = -(1.0 / (2.0sig_cheb_sweep_c12_mg_prs_c8 - rho_cheb_sweep_c12_mg_prs_c8) ^ 2) * __oldb_1
                    sig_cheb_sweep_c12_mg_prs_c8b = sig_cheb_sweep_c12_mg_prs_c8b + 2.0__cse_131
                    rho_cheb_sweep_c12_mg_prs_c8b = rho_cheb_sweep_c12_mg_prs_c8b + -__cse_131
                end
                __inl_cheb_sweep_12_19_mg_prs_c8 = pop!(tripcount_stack)
                for i_cheb_sweep_c12_mg_prs_c8 = __inl_cheb_sweep_12_19_mg_prs_c8:-1:1
                    u0[i_cheb_sweep_c12_mg_prs_c8] = pop!(u0_stack)
                    e0b[i_cheb_sweep_c12_mg_prs_c8] = e0b[i_cheb_sweep_c12_mg_prs_c8] + u0b[i_cheb_sweep_c12_mg_prs_c8]
                    e0[i_cheb_sweep_c12_mg_prs_c8] = pop!(e0_stack)
                    __oldb_1 = e0b[i_cheb_sweep_c12_mg_prs_c8]
                    e0b[i_cheb_sweep_c12_mg_prs_c8] = 0.0
                    __cse_132 = dg0[i_cheb_sweep_c12_mg_prs_c8]
                    __cse_133 = __cse_132 * theta_cheb_sweep_c12_mg_prs_c8
                    r0b[i_cheb_sweep_c12_mg_prs_c8] = r0b[i_cheb_sweep_c12_mg_prs_c8] + (1.0 / __cse_133) * __oldb_1
                    __cse_134 = -(r0[i_cheb_sweep_c12_mg_prs_c8] / __cse_133 ^ 2) * __oldb_1
                    dg0b[i_cheb_sweep_c12_mg_prs_c8] = dg0b[i_cheb_sweep_c12_mg_prs_c8] + theta_cheb_sweep_c12_mg_prs_c8 * __cse_134
                    theta_cheb_sweep_c12_mg_prs_c8b = theta_cheb_sweep_c12_mg_prs_c8b + __cse_132 * __cse_134
                end
                __inl_cheb_sweep_12_17_mg_prs_c8 = pop!(tripcount_stack)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = __inl_cheb_sweep_12_17_mg_prs_c8:-1:1
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = lp0[k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                    r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = pop!(r0_stack)
                    r0b[v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = 0.0
                end
                __inl_cheb_sweep_12_19_mg_prs_c8 = pop!(tripcount_stack)
                for i_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = __inl_cheb_sweep_12_19_mg_prs_c8:-1:1
                    r0[i_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = pop!(r0_stack)
                    __oldb_1 = r0b[i_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                    r0b[i_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = 0.0
                    f0b[i_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = f0b[i_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + __oldb_1
                    r0b[i_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = r0b[i_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + -__oldb_1
                end
                __inl_cheb_sweep_12_18_mg_prs_c8 = pop!(tripcount_stack)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = __inl_cheb_sweep_12_18_mg_prs_c8:-1:1
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3]
                    r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = pop!(r0_stack)
                    __cse_135 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3]
                    __cse_136 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3]
                    __cse_137 = r0b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b + (__cse_135 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 + __cse_136 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8) * __cse_137
                    __cse_138 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 * __cse_137
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 * __cse_138
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b + __cse_135 * __cse_138
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 * __cse_138
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b + __cse_136 * __cse_138
                    r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = pop!(r0_stack)
                    __cse_139 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2]
                    __cse_140 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2]
                    __cse_141 = r0b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b + (__cse_139 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 + __cse_140 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8) * __cse_141
                    __cse_142 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 * __cse_141
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 * __cse_142
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b + __cse_139 * __cse_142
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 * __cse_142
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b + __cse_140 * __cse_142
                    r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = pop!(r0_stack)
                    __cse_143 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1]
                    __cse_144 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1]
                    __cse_145 = r0b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b + (__cse_143 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 + __cse_144 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8) * __cse_145
                    __cse_146 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 * __cse_145
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 * __cse_146
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b + __cse_143 * __cse_146
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 * __cse_146
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b + __cse_144 * __cse_146
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack)
                    __oldb_1 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b = 0.0
                    area0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = area0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + __inl_mg_prs_8_2 * __oldb_1
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack)
                    __oldb_1 = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b = 0.0
                    __cse_147 = u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1] + __cse_147 * __oldb_1
                    u0b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = u0b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + __cse_144 * __oldb_1
                    __cse_148 = u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2] + __cse_148 * __oldb_1
                    u0b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = u0b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + __cse_140 * __oldb_1
                    __cse_149 = u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3] + __cse_149 * __oldb_1
                    u0b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = u0b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + __cse_136 * __oldb_1
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8_stack)
                    __oldb_1 = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8b = 0.0
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1] + __cse_147 * __oldb_1
                    u0b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = u0b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + __cse_143 * __oldb_1
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2] + __cse_148 * __oldb_1
                    u0b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = u0b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + __cse_139 * __oldb_1
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3] + __cse_149 * __oldb_1
                    u0b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = u0b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + __cse_135 * __oldb_1
                end
                __inl_cheb_sweep_12_19_mg_prs_c8 = pop!(tripcount_stack)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = __inl_cheb_sweep_12_19_mg_prs_c8:-1:1
                    r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = pop!(r0_stack)
                    __oldb_1 = r0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                    r0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = 0.0
                    m0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = m0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + (__inl_mg_prs_8_1 * u0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8]) * __oldb_1
                    u0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = u0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + (__inl_mg_prs_8_1 * m0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8]) * __oldb_1
                end
                __oldb_0 = rho_cheb_sweep_c12_mg_prs_c8b
                rho_cheb_sweep_c12_mg_prs_c8b = 0.0
                sig_cheb_sweep_c12_mg_prs_c8b = sig_cheb_sweep_c12_mg_prs_c8b + -(1.0 / sig_cheb_sweep_c12_mg_prs_c8 ^ 2) * __oldb_0
                sig_cheb_sweep_c12_mg_prs_c8 = pop!(sig_cheb_sweep_c12_mg_prs_c8_stack)
                __oldb_1 = sig_cheb_sweep_c12_mg_prs_c8b
                sig_cheb_sweep_c12_mg_prs_c8b = 0.0
                theta_cheb_sweep_c12_mg_prs_c8b = theta_cheb_sweep_c12_mg_prs_c8b + (1.0 / delta_cheb_sweep_c12_mg_prs_c8) * __oldb_1
                delta_cheb_sweep_c12_mg_prs_c8b = delta_cheb_sweep_c12_mg_prs_c8b + -(theta_cheb_sweep_c12_mg_prs_c8 / delta_cheb_sweep_c12_mg_prs_c8 ^ 2) * __oldb_1
                delta_cheb_sweep_c12_mg_prs_c8 = pop!(delta_cheb_sweep_c12_mg_prs_c8_stack)
                __oldb_1 = delta_cheb_sweep_c12_mg_prs_c8b
                delta_cheb_sweep_c12_mg_prs_c8b = 0.0
                __cse_150 = 0.5__oldb_1
                __inl_cheb_sweep_12_3_mg_prs_c8b = __inl_cheb_sweep_12_3_mg_prs_c8b + __cse_150
                lmin_cheb_sweep_c12_mg_prs_c8b = lmin_cheb_sweep_c12_mg_prs_c8b + -__cse_150
                theta_cheb_sweep_c12_mg_prs_c8 = pop!(theta_cheb_sweep_c12_mg_prs_c8_stack)
                __oldb_1 = theta_cheb_sweep_c12_mg_prs_c8b
                theta_cheb_sweep_c12_mg_prs_c8b = 0.0
                __cse_151 = 0.5__oldb_1
                __inl_cheb_sweep_12_3_mg_prs_c8b = __inl_cheb_sweep_12_3_mg_prs_c8b + __cse_151
                lmin_cheb_sweep_c12_mg_prs_c8b = lmin_cheb_sweep_c12_mg_prs_c8b + __cse_151
                __oldb_0 = lmin_cheb_sweep_c12_mg_prs_c8b
                lmin_cheb_sweep_c12_mg_prs_c8b = 0.0
                __inl_cheb_sweep_12_3_mg_prs_c8b = __inl_cheb_sweep_12_3_mg_prs_c8b + (1.0 / cratio0) * __oldb_0
                cratio0b = cratio0b + -(__inl_cheb_sweep_12_3_mg_prs_c8 / cratio0 ^ 2) * __oldb_0
                __inl_cheb_sweep_12_3_mg_prs_c8 = pop!(__inl_cheb_sweep_12_3_mg_prs_c8_stack)
                __oldb_1 = __inl_cheb_sweep_12_3_mg_prs_c8b
                __inl_cheb_sweep_12_3_mg_prs_c8b = 0.0
                lmaxb[1] = lmaxb[1] + __oldb_1
            end
            __inl_fill_zero_11_2_mg_prs_c8 = pop!(tripcount_stack)
            for i_fill_zero_c11_mg_prs_c8 = __inl_fill_zero_11_2_mg_prs_c8:-1:1
                u0[i_fill_zero_c11_mg_prs_c8] = pop!(u0_stack)
                u0b[i_fill_zero_c11_mg_prs_c8] = 0.0
            end
            __inl_zero_at_10_3_mg_prs_c8 = pop!(tripcount_stack)
            for k_zero_at_c10_mg_prs_c8 = __inl_zero_at_10_3_mg_prs_c8:-1:1
                v_zero_at_c10_mg_prs_c8 = lp0[k_zero_at_c10_mg_prs_c8]
                f0b[v_zero_at_c10_mg_prs_c8] = 0.0
            end
            __inl_restrict_to_9_3_mg_prs_c8 = pop!(tripcount_stack)
            for i_restrict_to_c9_mg_prs_c8 = __inl_restrict_to_9_3_mg_prs_c8:-1:1
                p1_restrict_to_c9_mg_prs_c8 = par1[i_restrict_to_c9_mg_prs_c8, 1]
                p2_restrict_to_c9_mg_prs_c8 = par1[i_restrict_to_c9_mg_prs_c8, 2]
                h_restrict_to_c9_mg_prs_c8b = h_restrict_to_c9_mg_prs_c8b + f0b[p2_restrict_to_c9_mg_prs_c8]
                h_restrict_to_c9_mg_prs_c8b = h_restrict_to_c9_mg_prs_c8b + f0b[p1_restrict_to_c9_mg_prs_c8]
                __oldb_0 = h_restrict_to_c9_mg_prs_c8b
                h_restrict_to_c9_mg_prs_c8b = 0.0
                r1b[i_restrict_to_c9_mg_prs_c8] = r1b[i_restrict_to_c9_mg_prs_c8] + 0.5__oldb_0
            end
            __inl_restrict_to_9_4_mg_prs_c8 = pop!(tripcount_stack)
            for j_restrict_to_c9_mg_prs_c8 = __inl_restrict_to_9_4_mg_prs_c8:-1:1
                f0b[j_restrict_to_c9_mg_prs_c8] = 0.0
            end
            __inl_residual_set_8_11_mg_prs_c8 = pop!(tripcount_stack)
            for k_zero_at_c2_residual_set_c8_mg_prs_c8 = __inl_residual_set_8_11_mg_prs_c8:-1:1
                v_zero_at_c2_residual_set_c8_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c8_mg_prs_c8]
                r1[v_zero_at_c2_residual_set_c8_mg_prs_c8] = pop!(r1_stack)
                r1b[v_zero_at_c2_residual_set_c8_mg_prs_c8] = 0.0
            end
            __inl_residual_set_8_13_mg_prs_c8 = pop!(tripcount_stack)
            for i_residual_set_c8_mg_prs_c8 = __inl_residual_set_8_13_mg_prs_c8:-1:1
                r1[i_residual_set_c8_mg_prs_c8] = pop!(r1_stack)
                __oldb_1 = r1b[i_residual_set_c8_mg_prs_c8]
                r1b[i_residual_set_c8_mg_prs_c8] = 0.0
                fpb[i_residual_set_c8_mg_prs_c8] = fpb[i_residual_set_c8_mg_prs_c8] + __oldb_1
                r1b[i_residual_set_c8_mg_prs_c8] = r1b[i_residual_set_c8_mg_prs_c8] + -__oldb_1
            end
            __inl_residual_set_8_12_mg_prs_c8 = pop!(tripcount_stack)
            for c_helm_apply_c1_residual_set_c8_mg_prs_c8 = __inl_residual_set_8_12_mg_prs_c8:-1:1
                n1_helm_apply_c1_residual_set_c8_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1]
                n2_helm_apply_c1_residual_set_c8_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2]
                n3_helm_apply_c1_residual_set_c8_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3]
                r1[n3_helm_apply_c1_residual_set_c8_mg_prs_c8] = pop!(r1_stack)
                __cse_152 = gx1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3]
                __cse_153 = gy1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3]
                __cse_154 = r1b[n3_helm_apply_c1_residual_set_c8_mg_prs_c8]
                w_helm_apply_c1_residual_set_c8_mg_prs_c8b = w_helm_apply_c1_residual_set_c8_mg_prs_c8b + (__cse_152 * ux_helm_apply_c1_residual_set_c8_mg_prs_c8 + __cse_153 * uy_helm_apply_c1_residual_set_c8_mg_prs_c8) * __cse_154
                __cse_155 = w_helm_apply_c1_residual_set_c8_mg_prs_c8 * __cse_154
                gx1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3] = gx1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3] + ux_helm_apply_c1_residual_set_c8_mg_prs_c8 * __cse_155
                ux_helm_apply_c1_residual_set_c8_mg_prs_c8b = ux_helm_apply_c1_residual_set_c8_mg_prs_c8b + __cse_152 * __cse_155
                gy1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3] = gy1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3] + uy_helm_apply_c1_residual_set_c8_mg_prs_c8 * __cse_155
                uy_helm_apply_c1_residual_set_c8_mg_prs_c8b = uy_helm_apply_c1_residual_set_c8_mg_prs_c8b + __cse_153 * __cse_155
                r1[n2_helm_apply_c1_residual_set_c8_mg_prs_c8] = pop!(r1_stack)
                __cse_156 = gx1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2]
                __cse_157 = gy1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2]
                __cse_158 = r1b[n2_helm_apply_c1_residual_set_c8_mg_prs_c8]
                w_helm_apply_c1_residual_set_c8_mg_prs_c8b = w_helm_apply_c1_residual_set_c8_mg_prs_c8b + (__cse_156 * ux_helm_apply_c1_residual_set_c8_mg_prs_c8 + __cse_157 * uy_helm_apply_c1_residual_set_c8_mg_prs_c8) * __cse_158
                __cse_159 = w_helm_apply_c1_residual_set_c8_mg_prs_c8 * __cse_158
                gx1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2] = gx1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2] + ux_helm_apply_c1_residual_set_c8_mg_prs_c8 * __cse_159
                ux_helm_apply_c1_residual_set_c8_mg_prs_c8b = ux_helm_apply_c1_residual_set_c8_mg_prs_c8b + __cse_156 * __cse_159
                gy1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2] = gy1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2] + uy_helm_apply_c1_residual_set_c8_mg_prs_c8 * __cse_159
                uy_helm_apply_c1_residual_set_c8_mg_prs_c8b = uy_helm_apply_c1_residual_set_c8_mg_prs_c8b + __cse_157 * __cse_159
                r1[n1_helm_apply_c1_residual_set_c8_mg_prs_c8] = pop!(r1_stack)
                __cse_160 = gx1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1]
                __cse_161 = gy1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1]
                __cse_162 = r1b[n1_helm_apply_c1_residual_set_c8_mg_prs_c8]
                w_helm_apply_c1_residual_set_c8_mg_prs_c8b = w_helm_apply_c1_residual_set_c8_mg_prs_c8b + (__cse_160 * ux_helm_apply_c1_residual_set_c8_mg_prs_c8 + __cse_161 * uy_helm_apply_c1_residual_set_c8_mg_prs_c8) * __cse_162
                __cse_163 = w_helm_apply_c1_residual_set_c8_mg_prs_c8 * __cse_162
                gx1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1] = gx1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1] + ux_helm_apply_c1_residual_set_c8_mg_prs_c8 * __cse_163
                ux_helm_apply_c1_residual_set_c8_mg_prs_c8b = ux_helm_apply_c1_residual_set_c8_mg_prs_c8b + __cse_160 * __cse_163
                gy1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1] = gy1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1] + uy_helm_apply_c1_residual_set_c8_mg_prs_c8 * __cse_163
                uy_helm_apply_c1_residual_set_c8_mg_prs_c8b = uy_helm_apply_c1_residual_set_c8_mg_prs_c8b + __cse_161 * __cse_163
                w_helm_apply_c1_residual_set_c8_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c8_mg_prs_c8_stack)
                __oldb_1 = w_helm_apply_c1_residual_set_c8_mg_prs_c8b
                w_helm_apply_c1_residual_set_c8_mg_prs_c8b = 0.0
                area1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8] = area1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8] + __inl_mg_prs_8_2 * __oldb_1
                uy_helm_apply_c1_residual_set_c8_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c8_mg_prs_c8_stack)
                __oldb_1 = uy_helm_apply_c1_residual_set_c8_mg_prs_c8b
                uy_helm_apply_c1_residual_set_c8_mg_prs_c8b = 0.0
                __cse_164 = phi[n1_helm_apply_c1_residual_set_c8_mg_prs_c8]
                gy1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1] = gy1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1] + __cse_164 * __oldb_1
                phib[n1_helm_apply_c1_residual_set_c8_mg_prs_c8] = phib[n1_helm_apply_c1_residual_set_c8_mg_prs_c8] + __cse_161 * __oldb_1
                __cse_165 = phi[n2_helm_apply_c1_residual_set_c8_mg_prs_c8]
                gy1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2] = gy1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2] + __cse_165 * __oldb_1
                phib[n2_helm_apply_c1_residual_set_c8_mg_prs_c8] = phib[n2_helm_apply_c1_residual_set_c8_mg_prs_c8] + __cse_157 * __oldb_1
                __cse_166 = phi[n3_helm_apply_c1_residual_set_c8_mg_prs_c8]
                gy1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3] = gy1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3] + __cse_166 * __oldb_1
                phib[n3_helm_apply_c1_residual_set_c8_mg_prs_c8] = phib[n3_helm_apply_c1_residual_set_c8_mg_prs_c8] + __cse_153 * __oldb_1
                ux_helm_apply_c1_residual_set_c8_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c8_mg_prs_c8_stack)
                __oldb_1 = ux_helm_apply_c1_residual_set_c8_mg_prs_c8b
                ux_helm_apply_c1_residual_set_c8_mg_prs_c8b = 0.0
                gx1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1] = gx1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1] + __cse_164 * __oldb_1
                phib[n1_helm_apply_c1_residual_set_c8_mg_prs_c8] = phib[n1_helm_apply_c1_residual_set_c8_mg_prs_c8] + __cse_160 * __oldb_1
                gx1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2] = gx1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2] + __cse_165 * __oldb_1
                phib[n2_helm_apply_c1_residual_set_c8_mg_prs_c8] = phib[n2_helm_apply_c1_residual_set_c8_mg_prs_c8] + __cse_156 * __oldb_1
                gx1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3] = gx1b[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3] + __cse_166 * __oldb_1
                phib[n3_helm_apply_c1_residual_set_c8_mg_prs_c8] = phib[n3_helm_apply_c1_residual_set_c8_mg_prs_c8] + __cse_152 * __oldb_1
            end
            __inl_residual_set_8_13_mg_prs_c8 = pop!(tripcount_stack)
            for i_helm_apply_c1_residual_set_c8_mg_prs_c8 = __inl_residual_set_8_13_mg_prs_c8:-1:1
                r1[i_helm_apply_c1_residual_set_c8_mg_prs_c8] = pop!(r1_stack)
                __oldb_1 = r1b[i_helm_apply_c1_residual_set_c8_mg_prs_c8]
                r1b[i_helm_apply_c1_residual_set_c8_mg_prs_c8] = 0.0
                m1b[i_helm_apply_c1_residual_set_c8_mg_prs_c8] = m1b[i_helm_apply_c1_residual_set_c8_mg_prs_c8] + (__inl_mg_prs_8_1 * phi[i_helm_apply_c1_residual_set_c8_mg_prs_c8]) * __oldb_1
                phib[i_helm_apply_c1_residual_set_c8_mg_prs_c8] = phib[i_helm_apply_c1_residual_set_c8_mg_prs_c8] + (__inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c8_mg_prs_c8]) * __oldb_1
            end
            for sa1_mg_prs_c8 = nu1:-1:1
                rho1_cheb_sweep_c7_mg_prs_c8 = pop!(rho1_cheb_sweep_c7_mg_prs_c8_stack)
                rho_cheb_sweep_c7_mg_prs_c8 = pop!(rho_cheb_sweep_c7_mg_prs_c8_stack)
                ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack)
                ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
                uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack)
                uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
                w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack)
                w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
                __inl_cheb_sweep_7_17_mg_prs_c8 = 8
                __inl_cheb_sweep_7_18_mg_prs_c8 = 512
                __inl_cheb_sweep_7_19_mg_prs_c8 = 297
                for j_cheb_sweep_c7_mg_prs_c8 = cdeg:-1:2
                    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
                    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
                    w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
                    rho_cheb_sweep_c7_mg_prs_c8 = pop!(rho_cheb_sweep_c7_mg_prs_c8_stack)
                    __oldb_1 = rho_cheb_sweep_c7_mg_prs_c8b
                    rho_cheb_sweep_c7_mg_prs_c8b = 0.0
                    rho1_cheb_sweep_c7_mg_prs_c8b = rho1_cheb_sweep_c7_mg_prs_c8b + __oldb_1
                    __inl_cheb_sweep_7_19_mg_prs_c8 = pop!(tripcount_stack)
                    for i2_cheb_sweep_c7_mg_prs_c8 = __inl_cheb_sweep_7_19_mg_prs_c8:-1:1
                        phi[i2_cheb_sweep_c7_mg_prs_c8] = pop!(phi_stack)
                        e1b[i2_cheb_sweep_c7_mg_prs_c8] = e1b[i2_cheb_sweep_c7_mg_prs_c8] + phib[i2_cheb_sweep_c7_mg_prs_c8]
                        e1[i2_cheb_sweep_c7_mg_prs_c8] = pop!(e1_stack)
                        __oldb_1 = e1b[i2_cheb_sweep_c7_mg_prs_c8]
                        e1b[i2_cheb_sweep_c7_mg_prs_c8] = 0.0
                        __cse_167 = e1[i2_cheb_sweep_c7_mg_prs_c8]
                        rho1_cheb_sweep_c7_mg_prs_c8b = rho1_cheb_sweep_c7_mg_prs_c8b + (rho_cheb_sweep_c7_mg_prs_c8 * __cse_167) * __oldb_1
                        rho_cheb_sweep_c7_mg_prs_c8b = rho_cheb_sweep_c7_mg_prs_c8b + (rho1_cheb_sweep_c7_mg_prs_c8 * __cse_167) * __oldb_1
                        e1b[i2_cheb_sweep_c7_mg_prs_c8] = e1b[i2_cheb_sweep_c7_mg_prs_c8] + (rho1_cheb_sweep_c7_mg_prs_c8 * rho_cheb_sweep_c7_mg_prs_c8) * __oldb_1
                        __cse_168 = r1[i2_cheb_sweep_c7_mg_prs_c8]
                        __cse_169 = dg1[i2_cheb_sweep_c7_mg_prs_c8]
                        __cse_170 = (1.0 / __cse_169) * __oldb_1
                        __cse_171 = __cse_168 * __cse_170
                        rho1_cheb_sweep_c7_mg_prs_c8b = rho1_cheb_sweep_c7_mg_prs_c8b + 2.0 * ((1.0 / delta_cheb_sweep_c7_mg_prs_c8) * __cse_171)
                        __cse_172 = 2.0rho1_cheb_sweep_c7_mg_prs_c8
                        delta_cheb_sweep_c7_mg_prs_c8b = delta_cheb_sweep_c7_mg_prs_c8b + -(__cse_172 / delta_cheb_sweep_c7_mg_prs_c8 ^ 2) * __cse_171
                        __cse_173 = __cse_172 / delta_cheb_sweep_c7_mg_prs_c8
                        r1b[i2_cheb_sweep_c7_mg_prs_c8] = r1b[i2_cheb_sweep_c7_mg_prs_c8] + __cse_173 * __cse_170
                        dg1b[i2_cheb_sweep_c7_mg_prs_c8] = dg1b[i2_cheb_sweep_c7_mg_prs_c8] + -((__cse_173 * __cse_168) / __cse_169 ^ 2) * __oldb_1
                    end
                    __inl_cheb_sweep_7_17_mg_prs_c8 = pop!(tripcount_stack)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = __inl_cheb_sweep_7_17_mg_prs_c8:-1:1
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = pop!(r1_stack)
                        r1b[v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = 0.0
                    end
                    __inl_cheb_sweep_7_19_mg_prs_c8 = pop!(tripcount_stack)
                    for i_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = __inl_cheb_sweep_7_19_mg_prs_c8:-1:1
                        r1[i_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = pop!(r1_stack)
                        __oldb_1 = r1b[i_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                        r1b[i_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = 0.0
                        fpb[i_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = fpb[i_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + __oldb_1
                        r1b[i_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = r1b[i_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + -__oldb_1
                    end
                    __inl_cheb_sweep_7_18_mg_prs_c8 = pop!(tripcount_stack)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = __inl_cheb_sweep_7_18_mg_prs_c8:-1:1
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3]
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = pop!(r1_stack)
                        __cse_174 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3]
                        __cse_175 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3]
                        __cse_176 = r1b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b + (__cse_174 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 + __cse_175 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8) * __cse_176
                        __cse_177 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 * __cse_176
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 * __cse_177
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b + __cse_174 * __cse_177
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 * __cse_177
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b + __cse_175 * __cse_177
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = pop!(r1_stack)
                        __cse_178 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2]
                        __cse_179 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2]
                        __cse_180 = r1b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b + (__cse_178 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 + __cse_179 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8) * __cse_180
                        __cse_181 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 * __cse_180
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 * __cse_181
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b + __cse_178 * __cse_181
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 * __cse_181
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b + __cse_179 * __cse_181
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = pop!(r1_stack)
                        __cse_182 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1]
                        __cse_183 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1]
                        __cse_184 = r1b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b + (__cse_182 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 + __cse_183 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8) * __cse_184
                        __cse_185 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 * __cse_184
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 * __cse_185
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b + __cse_182 * __cse_185
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 * __cse_185
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b + __cse_183 * __cse_185
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
                        __oldb_1 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b = 0.0
                        area1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = area1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + __inl_mg_prs_8_2 * __oldb_1
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
                        __oldb_1 = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b = 0.0
                        __cse_186 = phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1] + __cse_186 * __oldb_1
                        phib[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = phib[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + __cse_183 * __oldb_1
                        __cse_187 = phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2] + __cse_187 * __oldb_1
                        phib[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = phib[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + __cse_179 * __oldb_1
                        __cse_188 = phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3] + __cse_188 * __oldb_1
                        phib[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = phib[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + __cse_175 * __oldb_1
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8_stack)
                        __oldb_1 = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8b = 0.0
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1] + __cse_186 * __oldb_1
                        phib[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = phib[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + __cse_182 * __oldb_1
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2] + __cse_187 * __oldb_1
                        phib[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = phib[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + __cse_178 * __oldb_1
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3] + __cse_188 * __oldb_1
                        phib[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = phib[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + __cse_174 * __oldb_1
                    end
                    __inl_cheb_sweep_7_19_mg_prs_c8 = pop!(tripcount_stack)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = __inl_cheb_sweep_7_19_mg_prs_c8:-1:1
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = pop!(r1_stack)
                        __oldb_1 = r1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                        r1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = 0.0
                        m1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = m1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + (__inl_mg_prs_8_1 * phi[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8]) * __oldb_1
                        phib[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = phib[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + (__inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8]) * __oldb_1
                    end
                    rho1_cheb_sweep_c7_mg_prs_c8 = pop!(rho1_cheb_sweep_c7_mg_prs_c8_stack)
                    __oldb_1 = rho1_cheb_sweep_c7_mg_prs_c8b
                    rho1_cheb_sweep_c7_mg_prs_c8b = 0.0
                    __cse_189 = -(1.0 / (2.0sig_cheb_sweep_c7_mg_prs_c8 - rho_cheb_sweep_c7_mg_prs_c8) ^ 2) * __oldb_1
                    sig_cheb_sweep_c7_mg_prs_c8b = sig_cheb_sweep_c7_mg_prs_c8b + 2.0__cse_189
                    rho_cheb_sweep_c7_mg_prs_c8b = rho_cheb_sweep_c7_mg_prs_c8b + -__cse_189
                end
                __inl_cheb_sweep_7_19_mg_prs_c8 = pop!(tripcount_stack)
                for i_cheb_sweep_c7_mg_prs_c8 = __inl_cheb_sweep_7_19_mg_prs_c8:-1:1
                    phi[i_cheb_sweep_c7_mg_prs_c8] = pop!(phi_stack)
                    e1b[i_cheb_sweep_c7_mg_prs_c8] = e1b[i_cheb_sweep_c7_mg_prs_c8] + phib[i_cheb_sweep_c7_mg_prs_c8]
                    e1[i_cheb_sweep_c7_mg_prs_c8] = pop!(e1_stack)
                    __oldb_1 = e1b[i_cheb_sweep_c7_mg_prs_c8]
                    e1b[i_cheb_sweep_c7_mg_prs_c8] = 0.0
                    __cse_190 = dg1[i_cheb_sweep_c7_mg_prs_c8]
                    __cse_191 = __cse_190 * theta_cheb_sweep_c7_mg_prs_c8
                    r1b[i_cheb_sweep_c7_mg_prs_c8] = r1b[i_cheb_sweep_c7_mg_prs_c8] + (1.0 / __cse_191) * __oldb_1
                    __cse_192 = -(r1[i_cheb_sweep_c7_mg_prs_c8] / __cse_191 ^ 2) * __oldb_1
                    dg1b[i_cheb_sweep_c7_mg_prs_c8] = dg1b[i_cheb_sweep_c7_mg_prs_c8] + theta_cheb_sweep_c7_mg_prs_c8 * __cse_192
                    theta_cheb_sweep_c7_mg_prs_c8b = theta_cheb_sweep_c7_mg_prs_c8b + __cse_190 * __cse_192
                end
                __inl_cheb_sweep_7_17_mg_prs_c8 = pop!(tripcount_stack)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = __inl_cheb_sweep_7_17_mg_prs_c8:-1:1
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = pop!(r1_stack)
                    r1b[v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = 0.0
                end
                __inl_cheb_sweep_7_19_mg_prs_c8 = pop!(tripcount_stack)
                for i_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = __inl_cheb_sweep_7_19_mg_prs_c8:-1:1
                    r1[i_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = pop!(r1_stack)
                    __oldb_1 = r1b[i_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                    r1b[i_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = 0.0
                    fpb[i_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = fpb[i_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + __oldb_1
                    r1b[i_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = r1b[i_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + -__oldb_1
                end
                __inl_cheb_sweep_7_18_mg_prs_c8 = pop!(tripcount_stack)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = __inl_cheb_sweep_7_18_mg_prs_c8:-1:1
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3]
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = pop!(r1_stack)
                    __cse_193 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3]
                    __cse_194 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3]
                    __cse_195 = r1b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b + (__cse_193 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 + __cse_194 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8) * __cse_195
                    __cse_196 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 * __cse_195
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 * __cse_196
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b + __cse_193 * __cse_196
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 * __cse_196
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b + __cse_194 * __cse_196
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = pop!(r1_stack)
                    __cse_197 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2]
                    __cse_198 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2]
                    __cse_199 = r1b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b + (__cse_197 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 + __cse_198 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8) * __cse_199
                    __cse_200 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 * __cse_199
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 * __cse_200
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b + __cse_197 * __cse_200
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 * __cse_200
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b + __cse_198 * __cse_200
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = pop!(r1_stack)
                    __cse_201 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1]
                    __cse_202 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1]
                    __cse_203 = r1b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b + (__cse_201 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 + __cse_202 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8) * __cse_203
                    __cse_204 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 * __cse_203
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 * __cse_204
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b + __cse_201 * __cse_204
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 * __cse_204
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b + __cse_202 * __cse_204
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack)
                    __oldb_1 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b = 0.0
                    area1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = area1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + __inl_mg_prs_8_2 * __oldb_1
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack)
                    __oldb_1 = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b = 0.0
                    __cse_205 = phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1] + __cse_205 * __oldb_1
                    phib[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = phib[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + __cse_202 * __oldb_1
                    __cse_206 = phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2] + __cse_206 * __oldb_1
                    phib[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = phib[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + __cse_198 * __oldb_1
                    __cse_207 = phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3] + __cse_207 * __oldb_1
                    phib[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = phib[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + __cse_194 * __oldb_1
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8_stack)
                    __oldb_1 = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8b = 0.0
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1] + __cse_205 * __oldb_1
                    phib[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = phib[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + __cse_201 * __oldb_1
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2] + __cse_206 * __oldb_1
                    phib[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = phib[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + __cse_197 * __oldb_1
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3] + __cse_207 * __oldb_1
                    phib[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = phib[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + __cse_193 * __oldb_1
                end
                __inl_cheb_sweep_7_19_mg_prs_c8 = pop!(tripcount_stack)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = __inl_cheb_sweep_7_19_mg_prs_c8:-1:1
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = pop!(r1_stack)
                    __oldb_1 = r1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                    r1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = 0.0
                    m1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = m1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + (__inl_mg_prs_8_1 * phi[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8]) * __oldb_1
                    phib[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = phib[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + (__inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8]) * __oldb_1
                end
                __oldb_0 = rho_cheb_sweep_c7_mg_prs_c8b
                rho_cheb_sweep_c7_mg_prs_c8b = 0.0
                sig_cheb_sweep_c7_mg_prs_c8b = sig_cheb_sweep_c7_mg_prs_c8b + -(1.0 / sig_cheb_sweep_c7_mg_prs_c8 ^ 2) * __oldb_0
                sig_cheb_sweep_c7_mg_prs_c8 = pop!(sig_cheb_sweep_c7_mg_prs_c8_stack)
                __oldb_1 = sig_cheb_sweep_c7_mg_prs_c8b
                sig_cheb_sweep_c7_mg_prs_c8b = 0.0
                theta_cheb_sweep_c7_mg_prs_c8b = theta_cheb_sweep_c7_mg_prs_c8b + (1.0 / delta_cheb_sweep_c7_mg_prs_c8) * __oldb_1
                delta_cheb_sweep_c7_mg_prs_c8b = delta_cheb_sweep_c7_mg_prs_c8b + -(theta_cheb_sweep_c7_mg_prs_c8 / delta_cheb_sweep_c7_mg_prs_c8 ^ 2) * __oldb_1
                delta_cheb_sweep_c7_mg_prs_c8 = pop!(delta_cheb_sweep_c7_mg_prs_c8_stack)
                __oldb_1 = delta_cheb_sweep_c7_mg_prs_c8b
                delta_cheb_sweep_c7_mg_prs_c8b = 0.0
                __cse_208 = 0.5__oldb_1
                __inl_cheb_sweep_7_3_mg_prs_c8b = __inl_cheb_sweep_7_3_mg_prs_c8b + __cse_208
                lmin_cheb_sweep_c7_mg_prs_c8b = lmin_cheb_sweep_c7_mg_prs_c8b + -__cse_208
                theta_cheb_sweep_c7_mg_prs_c8 = pop!(theta_cheb_sweep_c7_mg_prs_c8_stack)
                __oldb_1 = theta_cheb_sweep_c7_mg_prs_c8b
                theta_cheb_sweep_c7_mg_prs_c8b = 0.0
                __cse_209 = 0.5__oldb_1
                __inl_cheb_sweep_7_3_mg_prs_c8b = __inl_cheb_sweep_7_3_mg_prs_c8b + __cse_209
                lmin_cheb_sweep_c7_mg_prs_c8b = lmin_cheb_sweep_c7_mg_prs_c8b + __cse_209
                __oldb_0 = lmin_cheb_sweep_c7_mg_prs_c8b
                lmin_cheb_sweep_c7_mg_prs_c8b = 0.0
                __inl_cheb_sweep_7_3_mg_prs_c8b = __inl_cheb_sweep_7_3_mg_prs_c8b + (1.0 / cratio) * __oldb_0
                cratiob = cratiob + -(__inl_cheb_sweep_7_3_mg_prs_c8 / cratio ^ 2) * __oldb_0
                __inl_cheb_sweep_7_3_mg_prs_c8 = pop!(__inl_cheb_sweep_7_3_mg_prs_c8_stack)
                __oldb_1 = __inl_cheb_sweep_7_3_mg_prs_c8b
                __inl_cheb_sweep_7_3_mg_prs_c8b = 0.0
                lmaxb[2] = lmaxb[2] + __oldb_1
            end
        end
    end
    nitpb[1] = 0.0
    rn_mg_prs_c8b = 0.0
    for i_sqnorm_set_c6_mg_prs_c8 = __inl_sqnorm_set_6_2_mg_prs_c8:-1:1
        __cse_210 = r1[i_sqnorm_set_c6_mg_prs_c8] * rnvb[1]
        r1b[i_sqnorm_set_c6_mg_prs_c8] = r1b[i_sqnorm_set_c6_mg_prs_c8] + __cse_210
        r1b[i_sqnorm_set_c6_mg_prs_c8] = r1b[i_sqnorm_set_c6_mg_prs_c8] + __cse_210
    end
    rnvb[1] = 0.0
    for k_zero_at_c2_residual_set_c5_mg_prs_c8 = __inl_residual_set_5_11_mg_prs_c8:-1:1
        v_zero_at_c2_residual_set_c5_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c5_mg_prs_c8]
        r1[v_zero_at_c2_residual_set_c5_mg_prs_c8] = pop!(r1_stack)
        r1b[v_zero_at_c2_residual_set_c5_mg_prs_c8] = 0.0
    end
    for i_residual_set_c5_mg_prs_c8 = __inl_residual_set_5_13_mg_prs_c8:-1:1
        r1[i_residual_set_c5_mg_prs_c8] = pop!(r1_stack)
        __oldb_1 = r1b[i_residual_set_c5_mg_prs_c8]
        r1b[i_residual_set_c5_mg_prs_c8] = 0.0
        fpb[i_residual_set_c5_mg_prs_c8] = fpb[i_residual_set_c5_mg_prs_c8] + __oldb_1
        r1b[i_residual_set_c5_mg_prs_c8] = r1b[i_residual_set_c5_mg_prs_c8] + -__oldb_1
    end
    for c_helm_apply_c1_residual_set_c5_mg_prs_c8 = __inl_residual_set_5_12_mg_prs_c8:-1:1
        n1_helm_apply_c1_residual_set_c5_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1]
        n2_helm_apply_c1_residual_set_c5_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2]
        n3_helm_apply_c1_residual_set_c5_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3]
        r1[n3_helm_apply_c1_residual_set_c5_mg_prs_c8] = pop!(r1_stack)
        __cse_211 = gx1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3]
        __cse_212 = gy1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3]
        __cse_213 = r1b[n3_helm_apply_c1_residual_set_c5_mg_prs_c8]
        w_helm_apply_c1_residual_set_c5_mg_prs_c8b = w_helm_apply_c1_residual_set_c5_mg_prs_c8b + (__cse_211 * ux_helm_apply_c1_residual_set_c5_mg_prs_c8 + __cse_212 * uy_helm_apply_c1_residual_set_c5_mg_prs_c8) * __cse_213
        __cse_214 = w_helm_apply_c1_residual_set_c5_mg_prs_c8 * __cse_213
        gx1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3] = gx1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3] + ux_helm_apply_c1_residual_set_c5_mg_prs_c8 * __cse_214
        ux_helm_apply_c1_residual_set_c5_mg_prs_c8b = ux_helm_apply_c1_residual_set_c5_mg_prs_c8b + __cse_211 * __cse_214
        gy1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3] = gy1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3] + uy_helm_apply_c1_residual_set_c5_mg_prs_c8 * __cse_214
        uy_helm_apply_c1_residual_set_c5_mg_prs_c8b = uy_helm_apply_c1_residual_set_c5_mg_prs_c8b + __cse_212 * __cse_214
        r1[n2_helm_apply_c1_residual_set_c5_mg_prs_c8] = pop!(r1_stack)
        __cse_215 = gx1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2]
        __cse_216 = gy1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2]
        __cse_217 = r1b[n2_helm_apply_c1_residual_set_c5_mg_prs_c8]
        w_helm_apply_c1_residual_set_c5_mg_prs_c8b = w_helm_apply_c1_residual_set_c5_mg_prs_c8b + (__cse_215 * ux_helm_apply_c1_residual_set_c5_mg_prs_c8 + __cse_216 * uy_helm_apply_c1_residual_set_c5_mg_prs_c8) * __cse_217
        __cse_218 = w_helm_apply_c1_residual_set_c5_mg_prs_c8 * __cse_217
        gx1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2] = gx1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2] + ux_helm_apply_c1_residual_set_c5_mg_prs_c8 * __cse_218
        ux_helm_apply_c1_residual_set_c5_mg_prs_c8b = ux_helm_apply_c1_residual_set_c5_mg_prs_c8b + __cse_215 * __cse_218
        gy1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2] = gy1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2] + uy_helm_apply_c1_residual_set_c5_mg_prs_c8 * __cse_218
        uy_helm_apply_c1_residual_set_c5_mg_prs_c8b = uy_helm_apply_c1_residual_set_c5_mg_prs_c8b + __cse_216 * __cse_218
        r1[n1_helm_apply_c1_residual_set_c5_mg_prs_c8] = pop!(r1_stack)
        __cse_219 = gx1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1]
        __cse_220 = gy1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1]
        __cse_221 = r1b[n1_helm_apply_c1_residual_set_c5_mg_prs_c8]
        w_helm_apply_c1_residual_set_c5_mg_prs_c8b = w_helm_apply_c1_residual_set_c5_mg_prs_c8b + (__cse_219 * ux_helm_apply_c1_residual_set_c5_mg_prs_c8 + __cse_220 * uy_helm_apply_c1_residual_set_c5_mg_prs_c8) * __cse_221
        __cse_222 = w_helm_apply_c1_residual_set_c5_mg_prs_c8 * __cse_221
        gx1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1] = gx1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1] + ux_helm_apply_c1_residual_set_c5_mg_prs_c8 * __cse_222
        ux_helm_apply_c1_residual_set_c5_mg_prs_c8b = ux_helm_apply_c1_residual_set_c5_mg_prs_c8b + __cse_219 * __cse_222
        gy1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1] = gy1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1] + uy_helm_apply_c1_residual_set_c5_mg_prs_c8 * __cse_222
        uy_helm_apply_c1_residual_set_c5_mg_prs_c8b = uy_helm_apply_c1_residual_set_c5_mg_prs_c8b + __cse_220 * __cse_222
        w_helm_apply_c1_residual_set_c5_mg_prs_c8 = pop!(w_helm_apply_c1_residual_set_c5_mg_prs_c8_stack)
        __oldb_1 = w_helm_apply_c1_residual_set_c5_mg_prs_c8b
        w_helm_apply_c1_residual_set_c5_mg_prs_c8b = 0.0
        area1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8] = area1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8] + __inl_mg_prs_8_2 * __oldb_1
        uy_helm_apply_c1_residual_set_c5_mg_prs_c8 = pop!(uy_helm_apply_c1_residual_set_c5_mg_prs_c8_stack)
        __oldb_1 = uy_helm_apply_c1_residual_set_c5_mg_prs_c8b
        uy_helm_apply_c1_residual_set_c5_mg_prs_c8b = 0.0
        __cse_223 = phi[n1_helm_apply_c1_residual_set_c5_mg_prs_c8]
        gy1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1] = gy1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1] + __cse_223 * __oldb_1
        phib[n1_helm_apply_c1_residual_set_c5_mg_prs_c8] = phib[n1_helm_apply_c1_residual_set_c5_mg_prs_c8] + __cse_220 * __oldb_1
        __cse_224 = phi[n2_helm_apply_c1_residual_set_c5_mg_prs_c8]
        gy1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2] = gy1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2] + __cse_224 * __oldb_1
        phib[n2_helm_apply_c1_residual_set_c5_mg_prs_c8] = phib[n2_helm_apply_c1_residual_set_c5_mg_prs_c8] + __cse_216 * __oldb_1
        __cse_225 = phi[n3_helm_apply_c1_residual_set_c5_mg_prs_c8]
        gy1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3] = gy1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3] + __cse_225 * __oldb_1
        phib[n3_helm_apply_c1_residual_set_c5_mg_prs_c8] = phib[n3_helm_apply_c1_residual_set_c5_mg_prs_c8] + __cse_212 * __oldb_1
        ux_helm_apply_c1_residual_set_c5_mg_prs_c8 = pop!(ux_helm_apply_c1_residual_set_c5_mg_prs_c8_stack)
        __oldb_1 = ux_helm_apply_c1_residual_set_c5_mg_prs_c8b
        ux_helm_apply_c1_residual_set_c5_mg_prs_c8b = 0.0
        gx1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1] = gx1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1] + __cse_223 * __oldb_1
        phib[n1_helm_apply_c1_residual_set_c5_mg_prs_c8] = phib[n1_helm_apply_c1_residual_set_c5_mg_prs_c8] + __cse_219 * __oldb_1
        gx1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2] = gx1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2] + __cse_224 * __oldb_1
        phib[n2_helm_apply_c1_residual_set_c5_mg_prs_c8] = phib[n2_helm_apply_c1_residual_set_c5_mg_prs_c8] + __cse_215 * __oldb_1
        gx1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3] = gx1b[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3] + __cse_225 * __oldb_1
        phib[n3_helm_apply_c1_residual_set_c5_mg_prs_c8] = phib[n3_helm_apply_c1_residual_set_c5_mg_prs_c8] + __cse_211 * __oldb_1
    end
    for i_helm_apply_c1_residual_set_c5_mg_prs_c8 = __inl_residual_set_5_13_mg_prs_c8:-1:1
        r1[i_helm_apply_c1_residual_set_c5_mg_prs_c8] = pop!(r1_stack)
        __oldb_1 = r1b[i_helm_apply_c1_residual_set_c5_mg_prs_c8]
        r1b[i_helm_apply_c1_residual_set_c5_mg_prs_c8] = 0.0
        m1b[i_helm_apply_c1_residual_set_c5_mg_prs_c8] = m1b[i_helm_apply_c1_residual_set_c5_mg_prs_c8] + (__inl_mg_prs_8_1 * phi[i_helm_apply_c1_residual_set_c5_mg_prs_c8]) * __oldb_1
        phib[i_helm_apply_c1_residual_set_c5_mg_prs_c8] = phib[i_helm_apply_c1_residual_set_c5_mg_prs_c8] + (__inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c5_mg_prs_c8]) * __oldb_1
    end
    tolsq_mg_prs_c8b = 0.0
    for i_sqnorm_set_c4_mg_prs_c8 = __inl_sqnorm_set_4_2_mg_prs_c8:-1:1
        __cse_226 = fp[i_sqnorm_set_c4_mg_prs_c8] * rnvb[1]
        fpb[i_sqnorm_set_c4_mg_prs_c8] = fpb[i_sqnorm_set_c4_mg_prs_c8] + __cse_226
        fpb[i_sqnorm_set_c4_mg_prs_c8] = fpb[i_sqnorm_set_c4_mg_prs_c8] + __cse_226
    end
    rnvb[1] = 0.0
    for k_zero_at_c3_mg_prs_c8 = __inl_zero_at_3_3_mg_prs_c8:-1:1
        v_zero_at_c3_mg_prs_c8 = lp1[k_zero_at_c3_mg_prs_c8]
        fpb[v_zero_at_c3_mg_prs_c8] = 0.0
    end
    for i_diag_set_c2_mg_prs_c8 = __inl_diag_set_2_5_mg_prs_c8:-1:1
        dg1[i_diag_set_c2_mg_prs_c8] = pop!(dg1_stack)
        __oldb_1 = dg1b[i_diag_set_c2_mg_prs_c8]
        dg1b[i_diag_set_c2_mg_prs_c8] = 0.0
        m1b[i_diag_set_c2_mg_prs_c8] = m1b[i_diag_set_c2_mg_prs_c8] + __inl_mg_prs_8_1 * __oldb_1
        kd1b[i_diag_set_c2_mg_prs_c8] = kd1b[i_diag_set_c2_mg_prs_c8] + __inl_mg_prs_8_2 * __oldb_1
    end
    for i_diag_set_c1_mg_prs_c8 = __inl_diag_set_1_5_mg_prs_c8:-1:1
        dg0[i_diag_set_c1_mg_prs_c8] = pop!(dg0_stack)
        __oldb_1 = dg0b[i_diag_set_c1_mg_prs_c8]
        dg0b[i_diag_set_c1_mg_prs_c8] = 0.0
        m0b[i_diag_set_c1_mg_prs_c8] = m0b[i_diag_set_c1_mg_prs_c8] + __inl_mg_prs_8_1 * __oldb_1
        kd0b[i_diag_set_c1_mg_prs_c8] = kd0b[i_diag_set_c1_mg_prs_c8] + __inl_mg_prs_8_2 * __oldb_1
    end
    __inl_mg_prs_8_2b = 0.0
    __inl_mg_prs_8_1b = 0.0
    for i3 = 297:-1:1
        phib[i3] = 0.0
        __oldb_0 = fpb[i3]
        fpb[i3] = 0.0
        __cse_227 = dv[i3] * __oldb_0
        bd0b = bd0b + -((1.0 / dt) * __cse_227)
        __cse_228 = -bd0
        dtb = dtb + -(__cse_228 / dt ^ 2) * __cse_227
        dvb[i3] = dvb[i3] + (__cse_228 / dt) * __oldb_0
    end
    for c_div_apply_c7 = __inl_div_apply_7_7:-1:1
        n1_div_apply_c7 = c2v1[c_div_apply_c7, 1]
        n2_div_apply_c7 = c2v1[c_div_apply_c7, 2]
        n3_div_apply_c7 = c2v1[c_div_apply_c7, 3]
        __cse_229 = dvb[n3_div_apply_c7]
        w_div_apply_c7b = w_div_apply_c7b + d_div_apply_c7 * __cse_229
        d_div_apply_c7b = d_div_apply_c7b + w_div_apply_c7 * __cse_229
        __cse_230 = dvb[n2_div_apply_c7]
        w_div_apply_c7b = w_div_apply_c7b + d_div_apply_c7 * __cse_230
        d_div_apply_c7b = d_div_apply_c7b + w_div_apply_c7 * __cse_230
        __cse_231 = dvb[n1_div_apply_c7]
        w_div_apply_c7b = w_div_apply_c7b + d_div_apply_c7 * __cse_231
        d_div_apply_c7b = d_div_apply_c7b + w_div_apply_c7 * __cse_231
        d_div_apply_c7 = pop!(d_div_apply_c7_stack)
        __oldb_1 = d_div_apply_c7b
        d_div_apply_c7b = 0.0
        gx1b[c_div_apply_c7, 1] = gx1b[c_div_apply_c7, 1] + sx[n1_div_apply_c7] * __oldb_1
        sxb[n1_div_apply_c7] = sxb[n1_div_apply_c7] + gx1[c_div_apply_c7, 1] * __oldb_1
        gx1b[c_div_apply_c7, 2] = gx1b[c_div_apply_c7, 2] + sx[n2_div_apply_c7] * __oldb_1
        sxb[n2_div_apply_c7] = sxb[n2_div_apply_c7] + gx1[c_div_apply_c7, 2] * __oldb_1
        gx1b[c_div_apply_c7, 3] = gx1b[c_div_apply_c7, 3] + sx[n3_div_apply_c7] * __oldb_1
        sxb[n3_div_apply_c7] = sxb[n3_div_apply_c7] + gx1[c_div_apply_c7, 3] * __oldb_1
        gy1b[c_div_apply_c7, 1] = gy1b[c_div_apply_c7, 1] + sy[n1_div_apply_c7] * __oldb_1
        syb[n1_div_apply_c7] = syb[n1_div_apply_c7] + gy1[c_div_apply_c7, 1] * __oldb_1
        gy1b[c_div_apply_c7, 2] = gy1b[c_div_apply_c7, 2] + sy[n2_div_apply_c7] * __oldb_1
        syb[n2_div_apply_c7] = syb[n2_div_apply_c7] + gy1[c_div_apply_c7, 2] * __oldb_1
        gy1b[c_div_apply_c7, 3] = gy1b[c_div_apply_c7, 3] + sy[n3_div_apply_c7] * __oldb_1
        syb[n3_div_apply_c7] = syb[n3_div_apply_c7] + gy1[c_div_apply_c7, 3] * __oldb_1
        w_div_apply_c7 = pop!(w_div_apply_c7_stack)
        __oldb_1 = w_div_apply_c7b
        w_div_apply_c7b = 0.0
        area1b[c_div_apply_c7] = area1b[c_div_apply_c7] + 0.3333333333333333__oldb_1
    end
    for i_div_apply_c7 = __inl_div_apply_7_8:-1:1
        dvb[i_div_apply_c7] = 0.0
    end
    for kk_mg_vel_c6 = maxit:-1:1
        __inl_cheb_sweep_12_3_mg_vel_c6 = pop!(__inl_cheb_sweep_12_3_mg_vel_c6_stack)
        __inl_cheb_sweep_16_3_mg_vel_c6 = pop!(__inl_cheb_sweep_16_3_mg_vel_c6_stack)
        __inl_cheb_sweep_7_3_mg_vel_c6 = pop!(__inl_cheb_sweep_7_3_mg_vel_c6_stack)
        delta_cheb_sweep_c12_mg_vel_c6 = pop!(delta_cheb_sweep_c12_mg_vel_c6_stack)
        delta_cheb_sweep_c16_mg_vel_c6 = pop!(delta_cheb_sweep_c16_mg_vel_c6_stack)
        delta_cheb_sweep_c7_mg_vel_c6 = pop!(delta_cheb_sweep_c7_mg_vel_c6_stack)
        rho1_cheb_sweep_c12_mg_vel_c6 = pop!(rho1_cheb_sweep_c12_mg_vel_c6_stack)
        rho1_cheb_sweep_c16_mg_vel_c6 = pop!(rho1_cheb_sweep_c16_mg_vel_c6_stack)
        rho1_cheb_sweep_c7_mg_vel_c6 = pop!(rho1_cheb_sweep_c7_mg_vel_c6_stack)
        rn_mg_vel_c6 = pop!(rn_mg_vel_c6_stack)
        sig_cheb_sweep_c12_mg_vel_c6 = pop!(sig_cheb_sweep_c12_mg_vel_c6_stack)
        sig_cheb_sweep_c16_mg_vel_c6 = pop!(sig_cheb_sweep_c16_mg_vel_c6_stack)
        sig_cheb_sweep_c7_mg_vel_c6 = pop!(sig_cheb_sweep_c7_mg_vel_c6_stack)
        theta_cheb_sweep_c12_mg_vel_c6 = pop!(theta_cheb_sweep_c12_mg_vel_c6_stack)
        theta_cheb_sweep_c16_mg_vel_c6 = pop!(theta_cheb_sweep_c16_mg_vel_c6_stack)
        theta_cheb_sweep_c7_mg_vel_c6 = pop!(theta_cheb_sweep_c7_mg_vel_c6_stack)
        ux_helm_apply_c1_residual_set_c17_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c17_mg_vel_c6_stack)
        ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack)
        ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack)
        ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack)
        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
        ux_helm_apply_c1_residual_set_c8_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c8_mg_vel_c6_stack)
        uy_helm_apply_c1_residual_set_c17_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c17_mg_vel_c6_stack)
        uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack)
        uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack)
        uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack)
        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
        uy_helm_apply_c1_residual_set_c8_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c8_mg_vel_c6_stack)
        w_helm_apply_c1_residual_set_c17_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c17_mg_vel_c6_stack)
        w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack)
        w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack)
        w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack)
        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
        w_helm_apply_c1_residual_set_c8_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c8_mg_vel_c6_stack)
        __branch = pop!(branch_stack)
        if __branch == 1
            __inl_cheb_sweep_12_3_mg_vel_c6 = pop!(__inl_cheb_sweep_12_3_mg_vel_c6_stack)
            __inl_cheb_sweep_16_3_mg_vel_c6 = pop!(__inl_cheb_sweep_16_3_mg_vel_c6_stack)
            __inl_cheb_sweep_7_3_mg_vel_c6 = pop!(__inl_cheb_sweep_7_3_mg_vel_c6_stack)
            delta_cheb_sweep_c12_mg_vel_c6 = pop!(delta_cheb_sweep_c12_mg_vel_c6_stack)
            delta_cheb_sweep_c16_mg_vel_c6 = pop!(delta_cheb_sweep_c16_mg_vel_c6_stack)
            delta_cheb_sweep_c7_mg_vel_c6 = pop!(delta_cheb_sweep_c7_mg_vel_c6_stack)
            rho1_cheb_sweep_c12_mg_vel_c6 = pop!(rho1_cheb_sweep_c12_mg_vel_c6_stack)
            rho1_cheb_sweep_c16_mg_vel_c6 = pop!(rho1_cheb_sweep_c16_mg_vel_c6_stack)
            rho1_cheb_sweep_c7_mg_vel_c6 = pop!(rho1_cheb_sweep_c7_mg_vel_c6_stack)
            sig_cheb_sweep_c12_mg_vel_c6 = pop!(sig_cheb_sweep_c12_mg_vel_c6_stack)
            sig_cheb_sweep_c16_mg_vel_c6 = pop!(sig_cheb_sweep_c16_mg_vel_c6_stack)
            sig_cheb_sweep_c7_mg_vel_c6 = pop!(sig_cheb_sweep_c7_mg_vel_c6_stack)
            theta_cheb_sweep_c12_mg_vel_c6 = pop!(theta_cheb_sweep_c12_mg_vel_c6_stack)
            theta_cheb_sweep_c16_mg_vel_c6 = pop!(theta_cheb_sweep_c16_mg_vel_c6_stack)
            theta_cheb_sweep_c7_mg_vel_c6 = pop!(theta_cheb_sweep_c7_mg_vel_c6_stack)
            ux_helm_apply_c1_residual_set_c17_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c17_mg_vel_c6_stack)
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack)
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack)
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack)
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
            ux_helm_apply_c1_residual_set_c8_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c8_mg_vel_c6_stack)
            uy_helm_apply_c1_residual_set_c17_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c17_mg_vel_c6_stack)
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack)
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack)
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack)
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
            uy_helm_apply_c1_residual_set_c8_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c8_mg_vel_c6_stack)
            w_helm_apply_c1_residual_set_c17_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c17_mg_vel_c6_stack)
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack)
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack)
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack)
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
            w_helm_apply_c1_residual_set_c8_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c8_mg_vel_c6_stack)
            __inl_residual_set_8_11_mg_vel_c6 = 72
            __inl_residual_set_8_12_mg_vel_c6 = 512
            __inl_residual_set_8_13_mg_vel_c6 = 297
            __inl_restrict_to_9_3_mg_vel_c6 = 297
            __inl_restrict_to_9_4_mg_vel_c6 = 85
            __inl_zero_at_10_3_mg_vel_c6 = 36
            __inl_fill_zero_11_2_mg_vel_c6 = 85
            __inl_prolong_set_13_3_mg_vel_c6 = 297
            __inl_zero_at_14_3_mg_vel_c6 = 72
            __inl_add_to_15_3_mg_vel_c6 = 297
            __inl_residual_set_17_11_mg_vel_c6 = 72
            __inl_residual_set_17_12_mg_vel_c6 = 512
            __inl_residual_set_17_13_mg_vel_c6 = 297
            __inl_sqnorm_set_18_2_mg_vel_c6 = 297
            rn_mg_vel_c6b = 0.0
            __inl_sqnorm_set_18_2_mg_vel_c6 = pop!(tripcount_stack)
            for i_sqnorm_set_c18_mg_vel_c6 = __inl_sqnorm_set_18_2_mg_vel_c6:-1:1
                __cse_232 = r1[i_sqnorm_set_c18_mg_vel_c6] * rnvb[1]
                r1b[i_sqnorm_set_c18_mg_vel_c6] = r1b[i_sqnorm_set_c18_mg_vel_c6] + __cse_232
                r1b[i_sqnorm_set_c18_mg_vel_c6] = r1b[i_sqnorm_set_c18_mg_vel_c6] + __cse_232
            end
            rnvb[1] = 0.0
            __inl_residual_set_17_11_mg_vel_c6 = pop!(tripcount_stack)
            for k_zero_at_c2_residual_set_c17_mg_vel_c6 = __inl_residual_set_17_11_mg_vel_c6:-1:1
                v_zero_at_c2_residual_set_c17_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c17_mg_vel_c6]
                r1[v_zero_at_c2_residual_set_c17_mg_vel_c6] = pop!(r1_stack)
                r1b[v_zero_at_c2_residual_set_c17_mg_vel_c6] = 0.0
            end
            __inl_residual_set_17_13_mg_vel_c6 = pop!(tripcount_stack)
            for i_residual_set_c17_mg_vel_c6 = __inl_residual_set_17_13_mg_vel_c6:-1:1
                r1[i_residual_set_c17_mg_vel_c6] = pop!(r1_stack)
                __oldb_1 = r1b[i_residual_set_c17_mg_vel_c6]
                r1b[i_residual_set_c17_mg_vel_c6] = 0.0
                fyb[i_residual_set_c17_mg_vel_c6] = fyb[i_residual_set_c17_mg_vel_c6] + __oldb_1
                r1b[i_residual_set_c17_mg_vel_c6] = r1b[i_residual_set_c17_mg_vel_c6] + -__oldb_1
            end
            __inl_residual_set_17_12_mg_vel_c6 = pop!(tripcount_stack)
            for c_helm_apply_c1_residual_set_c17_mg_vel_c6 = __inl_residual_set_17_12_mg_vel_c6:-1:1
                n1_helm_apply_c1_residual_set_c17_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1]
                n2_helm_apply_c1_residual_set_c17_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2]
                n3_helm_apply_c1_residual_set_c17_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3]
                r1[n3_helm_apply_c1_residual_set_c17_mg_vel_c6] = pop!(r1_stack)
                __cse_233 = gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3]
                __cse_234 = gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3]
                __cse_235 = r1b[n3_helm_apply_c1_residual_set_c17_mg_vel_c6]
                w_helm_apply_c1_residual_set_c17_mg_vel_c6b = w_helm_apply_c1_residual_set_c17_mg_vel_c6b + (__cse_233 * ux_helm_apply_c1_residual_set_c17_mg_vel_c6 + __cse_234 * uy_helm_apply_c1_residual_set_c17_mg_vel_c6) * __cse_235
                __cse_236 = w_helm_apply_c1_residual_set_c17_mg_vel_c6 * __cse_235
                gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3] = gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3] + ux_helm_apply_c1_residual_set_c17_mg_vel_c6 * __cse_236
                ux_helm_apply_c1_residual_set_c17_mg_vel_c6b = ux_helm_apply_c1_residual_set_c17_mg_vel_c6b + __cse_233 * __cse_236
                gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3] = gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3] + uy_helm_apply_c1_residual_set_c17_mg_vel_c6 * __cse_236
                uy_helm_apply_c1_residual_set_c17_mg_vel_c6b = uy_helm_apply_c1_residual_set_c17_mg_vel_c6b + __cse_234 * __cse_236
                r1[n2_helm_apply_c1_residual_set_c17_mg_vel_c6] = pop!(r1_stack)
                __cse_237 = gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2]
                __cse_238 = gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2]
                __cse_239 = r1b[n2_helm_apply_c1_residual_set_c17_mg_vel_c6]
                w_helm_apply_c1_residual_set_c17_mg_vel_c6b = w_helm_apply_c1_residual_set_c17_mg_vel_c6b + (__cse_237 * ux_helm_apply_c1_residual_set_c17_mg_vel_c6 + __cse_238 * uy_helm_apply_c1_residual_set_c17_mg_vel_c6) * __cse_239
                __cse_240 = w_helm_apply_c1_residual_set_c17_mg_vel_c6 * __cse_239
                gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2] = gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2] + ux_helm_apply_c1_residual_set_c17_mg_vel_c6 * __cse_240
                ux_helm_apply_c1_residual_set_c17_mg_vel_c6b = ux_helm_apply_c1_residual_set_c17_mg_vel_c6b + __cse_237 * __cse_240
                gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2] = gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2] + uy_helm_apply_c1_residual_set_c17_mg_vel_c6 * __cse_240
                uy_helm_apply_c1_residual_set_c17_mg_vel_c6b = uy_helm_apply_c1_residual_set_c17_mg_vel_c6b + __cse_238 * __cse_240
                r1[n1_helm_apply_c1_residual_set_c17_mg_vel_c6] = pop!(r1_stack)
                __cse_241 = gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1]
                __cse_242 = gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1]
                __cse_243 = r1b[n1_helm_apply_c1_residual_set_c17_mg_vel_c6]
                w_helm_apply_c1_residual_set_c17_mg_vel_c6b = w_helm_apply_c1_residual_set_c17_mg_vel_c6b + (__cse_241 * ux_helm_apply_c1_residual_set_c17_mg_vel_c6 + __cse_242 * uy_helm_apply_c1_residual_set_c17_mg_vel_c6) * __cse_243
                __cse_244 = w_helm_apply_c1_residual_set_c17_mg_vel_c6 * __cse_243
                gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1] = gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1] + ux_helm_apply_c1_residual_set_c17_mg_vel_c6 * __cse_244
                ux_helm_apply_c1_residual_set_c17_mg_vel_c6b = ux_helm_apply_c1_residual_set_c17_mg_vel_c6b + __cse_241 * __cse_244
                gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1] = gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1] + uy_helm_apply_c1_residual_set_c17_mg_vel_c6 * __cse_244
                uy_helm_apply_c1_residual_set_c17_mg_vel_c6b = uy_helm_apply_c1_residual_set_c17_mg_vel_c6b + __cse_242 * __cse_244
                w_helm_apply_c1_residual_set_c17_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c17_mg_vel_c6_stack)
                __oldb_1 = w_helm_apply_c1_residual_set_c17_mg_vel_c6b
                w_helm_apply_c1_residual_set_c17_mg_vel_c6b = 0.0
                b_vb = b_vb + area1[c_helm_apply_c1_residual_set_c17_mg_vel_c6] * __oldb_1
                area1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6] = area1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6] + b_v * __oldb_1
                uy_helm_apply_c1_residual_set_c17_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c17_mg_vel_c6_stack)
                __oldb_1 = uy_helm_apply_c1_residual_set_c17_mg_vel_c6b
                uy_helm_apply_c1_residual_set_c17_mg_vel_c6b = 0.0
                __cse_245 = sy[n1_helm_apply_c1_residual_set_c17_mg_vel_c6]
                gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1] = gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1] + __cse_245 * __oldb_1
                syb[n1_helm_apply_c1_residual_set_c17_mg_vel_c6] = syb[n1_helm_apply_c1_residual_set_c17_mg_vel_c6] + __cse_242 * __oldb_1
                __cse_246 = sy[n2_helm_apply_c1_residual_set_c17_mg_vel_c6]
                gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2] = gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2] + __cse_246 * __oldb_1
                syb[n2_helm_apply_c1_residual_set_c17_mg_vel_c6] = syb[n2_helm_apply_c1_residual_set_c17_mg_vel_c6] + __cse_238 * __oldb_1
                __cse_247 = sy[n3_helm_apply_c1_residual_set_c17_mg_vel_c6]
                gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3] = gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3] + __cse_247 * __oldb_1
                syb[n3_helm_apply_c1_residual_set_c17_mg_vel_c6] = syb[n3_helm_apply_c1_residual_set_c17_mg_vel_c6] + __cse_234 * __oldb_1
                ux_helm_apply_c1_residual_set_c17_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c17_mg_vel_c6_stack)
                __oldb_1 = ux_helm_apply_c1_residual_set_c17_mg_vel_c6b
                ux_helm_apply_c1_residual_set_c17_mg_vel_c6b = 0.0
                gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1] = gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1] + __cse_245 * __oldb_1
                syb[n1_helm_apply_c1_residual_set_c17_mg_vel_c6] = syb[n1_helm_apply_c1_residual_set_c17_mg_vel_c6] + __cse_241 * __oldb_1
                gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2] = gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2] + __cse_246 * __oldb_1
                syb[n2_helm_apply_c1_residual_set_c17_mg_vel_c6] = syb[n2_helm_apply_c1_residual_set_c17_mg_vel_c6] + __cse_237 * __oldb_1
                gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3] = gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3] + __cse_247 * __oldb_1
                syb[n3_helm_apply_c1_residual_set_c17_mg_vel_c6] = syb[n3_helm_apply_c1_residual_set_c17_mg_vel_c6] + __cse_233 * __oldb_1
            end
            __inl_residual_set_17_13_mg_vel_c6 = pop!(tripcount_stack)
            for i_helm_apply_c1_residual_set_c17_mg_vel_c6 = __inl_residual_set_17_13_mg_vel_c6:-1:1
                r1[i_helm_apply_c1_residual_set_c17_mg_vel_c6] = pop!(r1_stack)
                __oldb_1 = r1b[i_helm_apply_c1_residual_set_c17_mg_vel_c6]
                r1b[i_helm_apply_c1_residual_set_c17_mg_vel_c6] = 0.0
                __cse_248 = m1[i_helm_apply_c1_residual_set_c17_mg_vel_c6]
                __cse_249 = sy[i_helm_apply_c1_residual_set_c17_mg_vel_c6]
                a_vb = a_vb + (__cse_248 * __cse_249) * __oldb_1
                m1b[i_helm_apply_c1_residual_set_c17_mg_vel_c6] = m1b[i_helm_apply_c1_residual_set_c17_mg_vel_c6] + (a_v * __cse_249) * __oldb_1
                syb[i_helm_apply_c1_residual_set_c17_mg_vel_c6] = syb[i_helm_apply_c1_residual_set_c17_mg_vel_c6] + (a_v * __cse_248) * __oldb_1
            end
            for sc3_mg_vel_c6 = nu2:-1:1
                rho1_cheb_sweep_c16_mg_vel_c6 = pop!(rho1_cheb_sweep_c16_mg_vel_c6_stack)
                rho_cheb_sweep_c16_mg_vel_c6 = pop!(rho_cheb_sweep_c16_mg_vel_c6_stack)
                ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack)
                ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
                uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack)
                uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
                w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack)
                w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
                __inl_cheb_sweep_16_17_mg_vel_c6 = 72
                __inl_cheb_sweep_16_18_mg_vel_c6 = 512
                __inl_cheb_sweep_16_19_mg_vel_c6 = 297
                for j_cheb_sweep_c16_mg_vel_c6 = cdeg:-1:2
                    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
                    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
                    w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
                    rho_cheb_sweep_c16_mg_vel_c6 = pop!(rho_cheb_sweep_c16_mg_vel_c6_stack)
                    __oldb_1 = rho_cheb_sweep_c16_mg_vel_c6b
                    rho_cheb_sweep_c16_mg_vel_c6b = 0.0
                    rho1_cheb_sweep_c16_mg_vel_c6b = rho1_cheb_sweep_c16_mg_vel_c6b + __oldb_1
                    __inl_cheb_sweep_16_19_mg_vel_c6 = pop!(tripcount_stack)
                    for i2_cheb_sweep_c16_mg_vel_c6 = __inl_cheb_sweep_16_19_mg_vel_c6:-1:1
                        sy[i2_cheb_sweep_c16_mg_vel_c6] = pop!(sy_stack)
                        e1b[i2_cheb_sweep_c16_mg_vel_c6] = e1b[i2_cheb_sweep_c16_mg_vel_c6] + syb[i2_cheb_sweep_c16_mg_vel_c6]
                        e1[i2_cheb_sweep_c16_mg_vel_c6] = pop!(e1_stack)
                        __oldb_1 = e1b[i2_cheb_sweep_c16_mg_vel_c6]
                        e1b[i2_cheb_sweep_c16_mg_vel_c6] = 0.0
                        __cse_250 = e1[i2_cheb_sweep_c16_mg_vel_c6]
                        rho1_cheb_sweep_c16_mg_vel_c6b = rho1_cheb_sweep_c16_mg_vel_c6b + (rho_cheb_sweep_c16_mg_vel_c6 * __cse_250) * __oldb_1
                        rho_cheb_sweep_c16_mg_vel_c6b = rho_cheb_sweep_c16_mg_vel_c6b + (rho1_cheb_sweep_c16_mg_vel_c6 * __cse_250) * __oldb_1
                        e1b[i2_cheb_sweep_c16_mg_vel_c6] = e1b[i2_cheb_sweep_c16_mg_vel_c6] + (rho1_cheb_sweep_c16_mg_vel_c6 * rho_cheb_sweep_c16_mg_vel_c6) * __oldb_1
                        __cse_251 = r1[i2_cheb_sweep_c16_mg_vel_c6]
                        __cse_252 = dg1[i2_cheb_sweep_c16_mg_vel_c6]
                        __cse_253 = (1.0 / __cse_252) * __oldb_1
                        __cse_254 = __cse_251 * __cse_253
                        rho1_cheb_sweep_c16_mg_vel_c6b = rho1_cheb_sweep_c16_mg_vel_c6b + 2.0 * ((1.0 / delta_cheb_sweep_c16_mg_vel_c6) * __cse_254)
                        __cse_255 = 2.0rho1_cheb_sweep_c16_mg_vel_c6
                        delta_cheb_sweep_c16_mg_vel_c6b = delta_cheb_sweep_c16_mg_vel_c6b + -(__cse_255 / delta_cheb_sweep_c16_mg_vel_c6 ^ 2) * __cse_254
                        __cse_256 = __cse_255 / delta_cheb_sweep_c16_mg_vel_c6
                        r1b[i2_cheb_sweep_c16_mg_vel_c6] = r1b[i2_cheb_sweep_c16_mg_vel_c6] + __cse_256 * __cse_253
                        dg1b[i2_cheb_sweep_c16_mg_vel_c6] = dg1b[i2_cheb_sweep_c16_mg_vel_c6] + -((__cse_256 * __cse_251) / __cse_252 ^ 2) * __oldb_1
                    end
                    __inl_cheb_sweep_16_17_mg_vel_c6 = pop!(tripcount_stack)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = __inl_cheb_sweep_16_17_mg_vel_c6:-1:1
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = pop!(r1_stack)
                        r1b[v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = 0.0
                    end
                    __inl_cheb_sweep_16_19_mg_vel_c6 = pop!(tripcount_stack)
                    for i_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = __inl_cheb_sweep_16_19_mg_vel_c6:-1:1
                        r1[i_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = pop!(r1_stack)
                        __oldb_1 = r1b[i_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        r1b[i_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = 0.0
                        fyb[i_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = fyb[i_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + __oldb_1
                        r1b[i_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = r1b[i_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + -__oldb_1
                    end
                    __inl_cheb_sweep_16_18_mg_vel_c6 = pop!(tripcount_stack)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = __inl_cheb_sweep_16_18_mg_vel_c6:-1:1
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3]
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = pop!(r1_stack)
                        __cse_257 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3]
                        __cse_258 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3]
                        __cse_259 = r1b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b + (__cse_257 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 + __cse_258 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6) * __cse_259
                        __cse_260 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 * __cse_259
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 * __cse_260
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b + __cse_257 * __cse_260
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 * __cse_260
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b + __cse_258 * __cse_260
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = pop!(r1_stack)
                        __cse_261 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2]
                        __cse_262 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2]
                        __cse_263 = r1b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b + (__cse_261 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 + __cse_262 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6) * __cse_263
                        __cse_264 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 * __cse_263
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 * __cse_264
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b + __cse_261 * __cse_264
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 * __cse_264
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b + __cse_262 * __cse_264
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = pop!(r1_stack)
                        __cse_265 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1]
                        __cse_266 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1]
                        __cse_267 = r1b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b + (__cse_265 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 + __cse_266 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6) * __cse_267
                        __cse_268 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 * __cse_267
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 * __cse_268
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b + __cse_265 * __cse_268
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 * __cse_268
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b + __cse_266 * __cse_268
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
                        __oldb_1 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b = 0.0
                        b_vb = b_vb + area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] * __oldb_1
                        area1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = area1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + b_v * __oldb_1
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
                        __oldb_1 = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b = 0.0
                        __cse_269 = sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1] + __cse_269 * __oldb_1
                        syb[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = syb[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + __cse_266 * __oldb_1
                        __cse_270 = sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2] + __cse_270 * __oldb_1
                        syb[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = syb[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + __cse_262 * __oldb_1
                        __cse_271 = sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3] + __cse_271 * __oldb_1
                        syb[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = syb[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + __cse_258 * __oldb_1
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6_stack)
                        __oldb_1 = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6b = 0.0
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1] + __cse_269 * __oldb_1
                        syb[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = syb[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + __cse_265 * __oldb_1
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2] + __cse_270 * __oldb_1
                        syb[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = syb[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + __cse_261 * __oldb_1
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3] + __cse_271 * __oldb_1
                        syb[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = syb[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + __cse_257 * __oldb_1
                    end
                    __inl_cheb_sweep_16_19_mg_vel_c6 = pop!(tripcount_stack)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = __inl_cheb_sweep_16_19_mg_vel_c6:-1:1
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = pop!(r1_stack)
                        __oldb_1 = r1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        r1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = 0.0
                        __cse_272 = m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        __cse_273 = sy[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        a_vb = a_vb + (__cse_272 * __cse_273) * __oldb_1
                        m1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = m1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + (a_v * __cse_273) * __oldb_1
                        syb[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = syb[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + (a_v * __cse_272) * __oldb_1
                    end
                    rho1_cheb_sweep_c16_mg_vel_c6 = pop!(rho1_cheb_sweep_c16_mg_vel_c6_stack)
                    __oldb_1 = rho1_cheb_sweep_c16_mg_vel_c6b
                    rho1_cheb_sweep_c16_mg_vel_c6b = 0.0
                    __cse_274 = -(1.0 / (2.0sig_cheb_sweep_c16_mg_vel_c6 - rho_cheb_sweep_c16_mg_vel_c6) ^ 2) * __oldb_1
                    sig_cheb_sweep_c16_mg_vel_c6b = sig_cheb_sweep_c16_mg_vel_c6b + 2.0__cse_274
                    rho_cheb_sweep_c16_mg_vel_c6b = rho_cheb_sweep_c16_mg_vel_c6b + -__cse_274
                end
                __inl_cheb_sweep_16_19_mg_vel_c6 = pop!(tripcount_stack)
                for i_cheb_sweep_c16_mg_vel_c6 = __inl_cheb_sweep_16_19_mg_vel_c6:-1:1
                    sy[i_cheb_sweep_c16_mg_vel_c6] = pop!(sy_stack)
                    e1b[i_cheb_sweep_c16_mg_vel_c6] = e1b[i_cheb_sweep_c16_mg_vel_c6] + syb[i_cheb_sweep_c16_mg_vel_c6]
                    e1[i_cheb_sweep_c16_mg_vel_c6] = pop!(e1_stack)
                    __oldb_1 = e1b[i_cheb_sweep_c16_mg_vel_c6]
                    e1b[i_cheb_sweep_c16_mg_vel_c6] = 0.0
                    __cse_275 = dg1[i_cheb_sweep_c16_mg_vel_c6]
                    __cse_276 = __cse_275 * theta_cheb_sweep_c16_mg_vel_c6
                    r1b[i_cheb_sweep_c16_mg_vel_c6] = r1b[i_cheb_sweep_c16_mg_vel_c6] + (1.0 / __cse_276) * __oldb_1
                    __cse_277 = -(r1[i_cheb_sweep_c16_mg_vel_c6] / __cse_276 ^ 2) * __oldb_1
                    dg1b[i_cheb_sweep_c16_mg_vel_c6] = dg1b[i_cheb_sweep_c16_mg_vel_c6] + theta_cheb_sweep_c16_mg_vel_c6 * __cse_277
                    theta_cheb_sweep_c16_mg_vel_c6b = theta_cheb_sweep_c16_mg_vel_c6b + __cse_275 * __cse_277
                end
                __inl_cheb_sweep_16_17_mg_vel_c6 = pop!(tripcount_stack)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = __inl_cheb_sweep_16_17_mg_vel_c6:-1:1
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = pop!(r1_stack)
                    r1b[v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = 0.0
                end
                __inl_cheb_sweep_16_19_mg_vel_c6 = pop!(tripcount_stack)
                for i_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = __inl_cheb_sweep_16_19_mg_vel_c6:-1:1
                    r1[i_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = pop!(r1_stack)
                    __oldb_1 = r1b[i_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    r1b[i_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = 0.0
                    fyb[i_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = fyb[i_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + __oldb_1
                    r1b[i_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = r1b[i_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + -__oldb_1
                end
                __inl_cheb_sweep_16_18_mg_vel_c6 = pop!(tripcount_stack)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = __inl_cheb_sweep_16_18_mg_vel_c6:-1:1
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3]
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = pop!(r1_stack)
                    __cse_278 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3]
                    __cse_279 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3]
                    __cse_280 = r1b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b + (__cse_278 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 + __cse_279 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6) * __cse_280
                    __cse_281 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 * __cse_280
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 * __cse_281
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b + __cse_278 * __cse_281
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 * __cse_281
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b + __cse_279 * __cse_281
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = pop!(r1_stack)
                    __cse_282 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2]
                    __cse_283 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2]
                    __cse_284 = r1b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b + (__cse_282 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 + __cse_283 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6) * __cse_284
                    __cse_285 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 * __cse_284
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 * __cse_285
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b + __cse_282 * __cse_285
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 * __cse_285
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b + __cse_283 * __cse_285
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = pop!(r1_stack)
                    __cse_286 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1]
                    __cse_287 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1]
                    __cse_288 = r1b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b + (__cse_286 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 + __cse_287 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6) * __cse_288
                    __cse_289 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 * __cse_288
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 * __cse_289
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b + __cse_286 * __cse_289
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 * __cse_289
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b + __cse_287 * __cse_289
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack)
                    __oldb_1 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b = 0.0
                    b_vb = b_vb + area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] * __oldb_1
                    area1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = area1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + b_v * __oldb_1
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack)
                    __oldb_1 = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b = 0.0
                    __cse_290 = sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1] + __cse_290 * __oldb_1
                    syb[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = syb[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + __cse_287 * __oldb_1
                    __cse_291 = sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2] + __cse_291 * __oldb_1
                    syb[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = syb[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + __cse_283 * __oldb_1
                    __cse_292 = sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3] + __cse_292 * __oldb_1
                    syb[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = syb[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + __cse_279 * __oldb_1
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6_stack)
                    __oldb_1 = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6b = 0.0
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1] + __cse_290 * __oldb_1
                    syb[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = syb[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + __cse_286 * __oldb_1
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2] + __cse_291 * __oldb_1
                    syb[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = syb[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + __cse_282 * __oldb_1
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3] + __cse_292 * __oldb_1
                    syb[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = syb[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + __cse_278 * __oldb_1
                end
                __inl_cheb_sweep_16_19_mg_vel_c6 = pop!(tripcount_stack)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = __inl_cheb_sweep_16_19_mg_vel_c6:-1:1
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = pop!(r1_stack)
                    __oldb_1 = r1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    r1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = 0.0
                    __cse_293 = m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    __cse_294 = sy[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    a_vb = a_vb + (__cse_293 * __cse_294) * __oldb_1
                    m1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = m1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + (a_v * __cse_294) * __oldb_1
                    syb[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = syb[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + (a_v * __cse_293) * __oldb_1
                end
                __oldb_0 = rho_cheb_sweep_c16_mg_vel_c6b
                rho_cheb_sweep_c16_mg_vel_c6b = 0.0
                sig_cheb_sweep_c16_mg_vel_c6b = sig_cheb_sweep_c16_mg_vel_c6b + -(1.0 / sig_cheb_sweep_c16_mg_vel_c6 ^ 2) * __oldb_0
                sig_cheb_sweep_c16_mg_vel_c6 = pop!(sig_cheb_sweep_c16_mg_vel_c6_stack)
                __oldb_1 = sig_cheb_sweep_c16_mg_vel_c6b
                sig_cheb_sweep_c16_mg_vel_c6b = 0.0
                theta_cheb_sweep_c16_mg_vel_c6b = theta_cheb_sweep_c16_mg_vel_c6b + (1.0 / delta_cheb_sweep_c16_mg_vel_c6) * __oldb_1
                delta_cheb_sweep_c16_mg_vel_c6b = delta_cheb_sweep_c16_mg_vel_c6b + -(theta_cheb_sweep_c16_mg_vel_c6 / delta_cheb_sweep_c16_mg_vel_c6 ^ 2) * __oldb_1
                delta_cheb_sweep_c16_mg_vel_c6 = pop!(delta_cheb_sweep_c16_mg_vel_c6_stack)
                __oldb_1 = delta_cheb_sweep_c16_mg_vel_c6b
                delta_cheb_sweep_c16_mg_vel_c6b = 0.0
                __cse_295 = 0.5__oldb_1
                __inl_cheb_sweep_16_3_mg_vel_c6b = __inl_cheb_sweep_16_3_mg_vel_c6b + __cse_295
                lmin_cheb_sweep_c16_mg_vel_c6b = lmin_cheb_sweep_c16_mg_vel_c6b + -__cse_295
                theta_cheb_sweep_c16_mg_vel_c6 = pop!(theta_cheb_sweep_c16_mg_vel_c6_stack)
                __oldb_1 = theta_cheb_sweep_c16_mg_vel_c6b
                theta_cheb_sweep_c16_mg_vel_c6b = 0.0
                __cse_296 = 0.5__oldb_1
                __inl_cheb_sweep_16_3_mg_vel_c6b = __inl_cheb_sweep_16_3_mg_vel_c6b + __cse_296
                lmin_cheb_sweep_c16_mg_vel_c6b = lmin_cheb_sweep_c16_mg_vel_c6b + __cse_296
                __oldb_0 = lmin_cheb_sweep_c16_mg_vel_c6b
                lmin_cheb_sweep_c16_mg_vel_c6b = 0.0
                __inl_cheb_sweep_16_3_mg_vel_c6b = __inl_cheb_sweep_16_3_mg_vel_c6b + (1.0 / cratio) * __oldb_0
                cratiob = cratiob + -(__inl_cheb_sweep_16_3_mg_vel_c6 / cratio ^ 2) * __oldb_0
                __inl_cheb_sweep_16_3_mg_vel_c6 = pop!(__inl_cheb_sweep_16_3_mg_vel_c6_stack)
                __oldb_1 = __inl_cheb_sweep_16_3_mg_vel_c6b
                __inl_cheb_sweep_16_3_mg_vel_c6b = 0.0
                lmaxb[2] = lmaxb[2] + __oldb_1
            end
            __inl_add_to_15_3_mg_vel_c6 = pop!(tripcount_stack)
            for i_add_to_c15_mg_vel_c6 = __inl_add_to_15_3_mg_vel_c6:-1:1
                sy[i_add_to_c15_mg_vel_c6] = pop!(sy_stack)
                e1b[i_add_to_c15_mg_vel_c6] = e1b[i_add_to_c15_mg_vel_c6] + syb[i_add_to_c15_mg_vel_c6]
            end
            __inl_zero_at_14_3_mg_vel_c6 = pop!(tripcount_stack)
            for k_zero_at_c14_mg_vel_c6 = __inl_zero_at_14_3_mg_vel_c6:-1:1
                v_zero_at_c14_mg_vel_c6 = lv1[k_zero_at_c14_mg_vel_c6]
                e1[v_zero_at_c14_mg_vel_c6] = pop!(e1_stack)
                e1b[v_zero_at_c14_mg_vel_c6] = 0.0
            end
            __inl_prolong_set_13_3_mg_vel_c6 = pop!(tripcount_stack)
            for i_prolong_set_c13_mg_vel_c6 = __inl_prolong_set_13_3_mg_vel_c6:-1:1
                p1_prolong_set_c13_mg_vel_c6 = par1[i_prolong_set_c13_mg_vel_c6, 1]
                p2_prolong_set_c13_mg_vel_c6 = par1[i_prolong_set_c13_mg_vel_c6, 2]
                e1[i_prolong_set_c13_mg_vel_c6] = pop!(e1_stack)
                __oldb_1 = e1b[i_prolong_set_c13_mg_vel_c6]
                e1b[i_prolong_set_c13_mg_vel_c6] = 0.0
                __cse_297 = 0.5__oldb_1
                u0b[p1_prolong_set_c13_mg_vel_c6] = u0b[p1_prolong_set_c13_mg_vel_c6] + __cse_297
                u0b[p2_prolong_set_c13_mg_vel_c6] = u0b[p2_prolong_set_c13_mg_vel_c6] + __cse_297
            end
            for sb2_mg_vel_c6 = ncs:-1:1
                rho1_cheb_sweep_c12_mg_vel_c6 = pop!(rho1_cheb_sweep_c12_mg_vel_c6_stack)
                rho_cheb_sweep_c12_mg_vel_c6 = pop!(rho_cheb_sweep_c12_mg_vel_c6_stack)
                ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack)
                ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
                uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack)
                uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
                w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack)
                w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
                __inl_cheb_sweep_12_17_mg_vel_c6 = 36
                __inl_cheb_sweep_12_18_mg_vel_c6 = 128
                __inl_cheb_sweep_12_19_mg_vel_c6 = 85
                for j_cheb_sweep_c12_mg_vel_c6 = cdeg0:-1:2
                    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
                    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
                    w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
                    rho_cheb_sweep_c12_mg_vel_c6 = pop!(rho_cheb_sweep_c12_mg_vel_c6_stack)
                    __oldb_1 = rho_cheb_sweep_c12_mg_vel_c6b
                    rho_cheb_sweep_c12_mg_vel_c6b = 0.0
                    rho1_cheb_sweep_c12_mg_vel_c6b = rho1_cheb_sweep_c12_mg_vel_c6b + __oldb_1
                    __inl_cheb_sweep_12_19_mg_vel_c6 = pop!(tripcount_stack)
                    for i2_cheb_sweep_c12_mg_vel_c6 = __inl_cheb_sweep_12_19_mg_vel_c6:-1:1
                        u0[i2_cheb_sweep_c12_mg_vel_c6] = pop!(u0_stack)
                        e0b[i2_cheb_sweep_c12_mg_vel_c6] = e0b[i2_cheb_sweep_c12_mg_vel_c6] + u0b[i2_cheb_sweep_c12_mg_vel_c6]
                        e0[i2_cheb_sweep_c12_mg_vel_c6] = pop!(e0_stack)
                        __oldb_1 = e0b[i2_cheb_sweep_c12_mg_vel_c6]
                        e0b[i2_cheb_sweep_c12_mg_vel_c6] = 0.0
                        __cse_298 = e0[i2_cheb_sweep_c12_mg_vel_c6]
                        rho1_cheb_sweep_c12_mg_vel_c6b = rho1_cheb_sweep_c12_mg_vel_c6b + (rho_cheb_sweep_c12_mg_vel_c6 * __cse_298) * __oldb_1
                        rho_cheb_sweep_c12_mg_vel_c6b = rho_cheb_sweep_c12_mg_vel_c6b + (rho1_cheb_sweep_c12_mg_vel_c6 * __cse_298) * __oldb_1
                        e0b[i2_cheb_sweep_c12_mg_vel_c6] = e0b[i2_cheb_sweep_c12_mg_vel_c6] + (rho1_cheb_sweep_c12_mg_vel_c6 * rho_cheb_sweep_c12_mg_vel_c6) * __oldb_1
                        __cse_299 = r0[i2_cheb_sweep_c12_mg_vel_c6]
                        __cse_300 = dg0[i2_cheb_sweep_c12_mg_vel_c6]
                        __cse_301 = (1.0 / __cse_300) * __oldb_1
                        __cse_302 = __cse_299 * __cse_301
                        rho1_cheb_sweep_c12_mg_vel_c6b = rho1_cheb_sweep_c12_mg_vel_c6b + 2.0 * ((1.0 / delta_cheb_sweep_c12_mg_vel_c6) * __cse_302)
                        __cse_303 = 2.0rho1_cheb_sweep_c12_mg_vel_c6
                        delta_cheb_sweep_c12_mg_vel_c6b = delta_cheb_sweep_c12_mg_vel_c6b + -(__cse_303 / delta_cheb_sweep_c12_mg_vel_c6 ^ 2) * __cse_302
                        __cse_304 = __cse_303 / delta_cheb_sweep_c12_mg_vel_c6
                        r0b[i2_cheb_sweep_c12_mg_vel_c6] = r0b[i2_cheb_sweep_c12_mg_vel_c6] + __cse_304 * __cse_301
                        dg0b[i2_cheb_sweep_c12_mg_vel_c6] = dg0b[i2_cheb_sweep_c12_mg_vel_c6] + -((__cse_304 * __cse_299) / __cse_300 ^ 2) * __oldb_1
                    end
                    __inl_cheb_sweep_12_17_mg_vel_c6 = pop!(tripcount_stack)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = __inl_cheb_sweep_12_17_mg_vel_c6:-1:1
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = lv0[k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = pop!(r0_stack)
                        r0b[v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = 0.0
                    end
                    __inl_cheb_sweep_12_19_mg_vel_c6 = pop!(tripcount_stack)
                    for i_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = __inl_cheb_sweep_12_19_mg_vel_c6:-1:1
                        r0[i_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = pop!(r0_stack)
                        __oldb_1 = r0b[i_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        r0b[i_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = 0.0
                        f0b[i_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = f0b[i_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + __oldb_1
                        r0b[i_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = r0b[i_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + -__oldb_1
                    end
                    __inl_cheb_sweep_12_18_mg_vel_c6 = pop!(tripcount_stack)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = __inl_cheb_sweep_12_18_mg_vel_c6:-1:1
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3]
                        r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = pop!(r0_stack)
                        __cse_305 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3]
                        __cse_306 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3]
                        __cse_307 = r0b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b + (__cse_305 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 + __cse_306 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6) * __cse_307
                        __cse_308 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 * __cse_307
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 * __cse_308
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b + __cse_305 * __cse_308
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 * __cse_308
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b + __cse_306 * __cse_308
                        r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = pop!(r0_stack)
                        __cse_309 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2]
                        __cse_310 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2]
                        __cse_311 = r0b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b + (__cse_309 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 + __cse_310 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6) * __cse_311
                        __cse_312 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 * __cse_311
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 * __cse_312
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b + __cse_309 * __cse_312
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 * __cse_312
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b + __cse_310 * __cse_312
                        r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = pop!(r0_stack)
                        __cse_313 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1]
                        __cse_314 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1]
                        __cse_315 = r0b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b + (__cse_313 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 + __cse_314 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6) * __cse_315
                        __cse_316 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 * __cse_315
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 * __cse_316
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b + __cse_313 * __cse_316
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 * __cse_316
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b + __cse_314 * __cse_316
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
                        __oldb_1 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b = 0.0
                        b_vb = b_vb + area0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] * __oldb_1
                        area0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = area0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + b_v * __oldb_1
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
                        __oldb_1 = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b = 0.0
                        __cse_317 = u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1] + __cse_317 * __oldb_1
                        u0b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = u0b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + __cse_314 * __oldb_1
                        __cse_318 = u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2] + __cse_318 * __oldb_1
                        u0b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = u0b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + __cse_310 * __oldb_1
                        __cse_319 = u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3] + __cse_319 * __oldb_1
                        u0b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = u0b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + __cse_306 * __oldb_1
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6_stack)
                        __oldb_1 = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6b = 0.0
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1] + __cse_317 * __oldb_1
                        u0b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = u0b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + __cse_313 * __oldb_1
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2] + __cse_318 * __oldb_1
                        u0b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = u0b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + __cse_309 * __oldb_1
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3] + __cse_319 * __oldb_1
                        u0b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = u0b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + __cse_305 * __oldb_1
                    end
                    __inl_cheb_sweep_12_19_mg_vel_c6 = pop!(tripcount_stack)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = __inl_cheb_sweep_12_19_mg_vel_c6:-1:1
                        r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = pop!(r0_stack)
                        __oldb_1 = r0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        r0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = 0.0
                        __cse_320 = m0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        __cse_321 = u0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        a_vb = a_vb + (__cse_320 * __cse_321) * __oldb_1
                        m0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = m0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + (a_v * __cse_321) * __oldb_1
                        u0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = u0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + (a_v * __cse_320) * __oldb_1
                    end
                    rho1_cheb_sweep_c12_mg_vel_c6 = pop!(rho1_cheb_sweep_c12_mg_vel_c6_stack)
                    __oldb_1 = rho1_cheb_sweep_c12_mg_vel_c6b
                    rho1_cheb_sweep_c12_mg_vel_c6b = 0.0
                    __cse_322 = -(1.0 / (2.0sig_cheb_sweep_c12_mg_vel_c6 - rho_cheb_sweep_c12_mg_vel_c6) ^ 2) * __oldb_1
                    sig_cheb_sweep_c12_mg_vel_c6b = sig_cheb_sweep_c12_mg_vel_c6b + 2.0__cse_322
                    rho_cheb_sweep_c12_mg_vel_c6b = rho_cheb_sweep_c12_mg_vel_c6b + -__cse_322
                end
                __inl_cheb_sweep_12_19_mg_vel_c6 = pop!(tripcount_stack)
                for i_cheb_sweep_c12_mg_vel_c6 = __inl_cheb_sweep_12_19_mg_vel_c6:-1:1
                    u0[i_cheb_sweep_c12_mg_vel_c6] = pop!(u0_stack)
                    e0b[i_cheb_sweep_c12_mg_vel_c6] = e0b[i_cheb_sweep_c12_mg_vel_c6] + u0b[i_cheb_sweep_c12_mg_vel_c6]
                    e0[i_cheb_sweep_c12_mg_vel_c6] = pop!(e0_stack)
                    __oldb_1 = e0b[i_cheb_sweep_c12_mg_vel_c6]
                    e0b[i_cheb_sweep_c12_mg_vel_c6] = 0.0
                    __cse_323 = dg0[i_cheb_sweep_c12_mg_vel_c6]
                    __cse_324 = __cse_323 * theta_cheb_sweep_c12_mg_vel_c6
                    r0b[i_cheb_sweep_c12_mg_vel_c6] = r0b[i_cheb_sweep_c12_mg_vel_c6] + (1.0 / __cse_324) * __oldb_1
                    __cse_325 = -(r0[i_cheb_sweep_c12_mg_vel_c6] / __cse_324 ^ 2) * __oldb_1
                    dg0b[i_cheb_sweep_c12_mg_vel_c6] = dg0b[i_cheb_sweep_c12_mg_vel_c6] + theta_cheb_sweep_c12_mg_vel_c6 * __cse_325
                    theta_cheb_sweep_c12_mg_vel_c6b = theta_cheb_sweep_c12_mg_vel_c6b + __cse_323 * __cse_325
                end
                __inl_cheb_sweep_12_17_mg_vel_c6 = pop!(tripcount_stack)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = __inl_cheb_sweep_12_17_mg_vel_c6:-1:1
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = lv0[k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = pop!(r0_stack)
                    r0b[v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = 0.0
                end
                __inl_cheb_sweep_12_19_mg_vel_c6 = pop!(tripcount_stack)
                for i_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = __inl_cheb_sweep_12_19_mg_vel_c6:-1:1
                    r0[i_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = pop!(r0_stack)
                    __oldb_1 = r0b[i_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    r0b[i_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = 0.0
                    f0b[i_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = f0b[i_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + __oldb_1
                    r0b[i_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = r0b[i_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + -__oldb_1
                end
                __inl_cheb_sweep_12_18_mg_vel_c6 = pop!(tripcount_stack)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = __inl_cheb_sweep_12_18_mg_vel_c6:-1:1
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3]
                    r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = pop!(r0_stack)
                    __cse_326 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3]
                    __cse_327 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3]
                    __cse_328 = r0b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b + (__cse_326 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 + __cse_327 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6) * __cse_328
                    __cse_329 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 * __cse_328
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 * __cse_329
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b + __cse_326 * __cse_329
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 * __cse_329
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b + __cse_327 * __cse_329
                    r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = pop!(r0_stack)
                    __cse_330 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2]
                    __cse_331 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2]
                    __cse_332 = r0b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b + (__cse_330 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 + __cse_331 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6) * __cse_332
                    __cse_333 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 * __cse_332
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 * __cse_333
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b + __cse_330 * __cse_333
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 * __cse_333
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b + __cse_331 * __cse_333
                    r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = pop!(r0_stack)
                    __cse_334 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1]
                    __cse_335 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1]
                    __cse_336 = r0b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b + (__cse_334 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 + __cse_335 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6) * __cse_336
                    __cse_337 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 * __cse_336
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 * __cse_337
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b + __cse_334 * __cse_337
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 * __cse_337
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b + __cse_335 * __cse_337
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack)
                    __oldb_1 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b = 0.0
                    b_vb = b_vb + area0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] * __oldb_1
                    area0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = area0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + b_v * __oldb_1
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack)
                    __oldb_1 = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b = 0.0
                    __cse_338 = u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1] + __cse_338 * __oldb_1
                    u0b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = u0b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + __cse_335 * __oldb_1
                    __cse_339 = u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2] + __cse_339 * __oldb_1
                    u0b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = u0b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + __cse_331 * __oldb_1
                    __cse_340 = u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3] + __cse_340 * __oldb_1
                    u0b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = u0b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + __cse_327 * __oldb_1
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6_stack)
                    __oldb_1 = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6b = 0.0
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1] + __cse_338 * __oldb_1
                    u0b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = u0b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + __cse_334 * __oldb_1
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2] + __cse_339 * __oldb_1
                    u0b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = u0b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + __cse_330 * __oldb_1
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3] + __cse_340 * __oldb_1
                    u0b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = u0b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + __cse_326 * __oldb_1
                end
                __inl_cheb_sweep_12_19_mg_vel_c6 = pop!(tripcount_stack)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = __inl_cheb_sweep_12_19_mg_vel_c6:-1:1
                    r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = pop!(r0_stack)
                    __oldb_1 = r0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    r0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = 0.0
                    __cse_341 = m0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    __cse_342 = u0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    a_vb = a_vb + (__cse_341 * __cse_342) * __oldb_1
                    m0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = m0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + (a_v * __cse_342) * __oldb_1
                    u0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = u0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + (a_v * __cse_341) * __oldb_1
                end
                __oldb_0 = rho_cheb_sweep_c12_mg_vel_c6b
                rho_cheb_sweep_c12_mg_vel_c6b = 0.0
                sig_cheb_sweep_c12_mg_vel_c6b = sig_cheb_sweep_c12_mg_vel_c6b + -(1.0 / sig_cheb_sweep_c12_mg_vel_c6 ^ 2) * __oldb_0
                sig_cheb_sweep_c12_mg_vel_c6 = pop!(sig_cheb_sweep_c12_mg_vel_c6_stack)
                __oldb_1 = sig_cheb_sweep_c12_mg_vel_c6b
                sig_cheb_sweep_c12_mg_vel_c6b = 0.0
                theta_cheb_sweep_c12_mg_vel_c6b = theta_cheb_sweep_c12_mg_vel_c6b + (1.0 / delta_cheb_sweep_c12_mg_vel_c6) * __oldb_1
                delta_cheb_sweep_c12_mg_vel_c6b = delta_cheb_sweep_c12_mg_vel_c6b + -(theta_cheb_sweep_c12_mg_vel_c6 / delta_cheb_sweep_c12_mg_vel_c6 ^ 2) * __oldb_1
                delta_cheb_sweep_c12_mg_vel_c6 = pop!(delta_cheb_sweep_c12_mg_vel_c6_stack)
                __oldb_1 = delta_cheb_sweep_c12_mg_vel_c6b
                delta_cheb_sweep_c12_mg_vel_c6b = 0.0
                __cse_343 = 0.5__oldb_1
                __inl_cheb_sweep_12_3_mg_vel_c6b = __inl_cheb_sweep_12_3_mg_vel_c6b + __cse_343
                lmin_cheb_sweep_c12_mg_vel_c6b = lmin_cheb_sweep_c12_mg_vel_c6b + -__cse_343
                theta_cheb_sweep_c12_mg_vel_c6 = pop!(theta_cheb_sweep_c12_mg_vel_c6_stack)
                __oldb_1 = theta_cheb_sweep_c12_mg_vel_c6b
                theta_cheb_sweep_c12_mg_vel_c6b = 0.0
                __cse_344 = 0.5__oldb_1
                __inl_cheb_sweep_12_3_mg_vel_c6b = __inl_cheb_sweep_12_3_mg_vel_c6b + __cse_344
                lmin_cheb_sweep_c12_mg_vel_c6b = lmin_cheb_sweep_c12_mg_vel_c6b + __cse_344
                __oldb_0 = lmin_cheb_sweep_c12_mg_vel_c6b
                lmin_cheb_sweep_c12_mg_vel_c6b = 0.0
                __inl_cheb_sweep_12_3_mg_vel_c6b = __inl_cheb_sweep_12_3_mg_vel_c6b + (1.0 / cratio0) * __oldb_0
                cratio0b = cratio0b + -(__inl_cheb_sweep_12_3_mg_vel_c6 / cratio0 ^ 2) * __oldb_0
                __inl_cheb_sweep_12_3_mg_vel_c6 = pop!(__inl_cheb_sweep_12_3_mg_vel_c6_stack)
                __oldb_1 = __inl_cheb_sweep_12_3_mg_vel_c6b
                __inl_cheb_sweep_12_3_mg_vel_c6b = 0.0
                lmaxb[1] = lmaxb[1] + __oldb_1
            end
            __inl_fill_zero_11_2_mg_vel_c6 = pop!(tripcount_stack)
            for i_fill_zero_c11_mg_vel_c6 = __inl_fill_zero_11_2_mg_vel_c6:-1:1
                u0[i_fill_zero_c11_mg_vel_c6] = pop!(u0_stack)
                u0b[i_fill_zero_c11_mg_vel_c6] = 0.0
            end
            __inl_zero_at_10_3_mg_vel_c6 = pop!(tripcount_stack)
            for k_zero_at_c10_mg_vel_c6 = __inl_zero_at_10_3_mg_vel_c6:-1:1
                v_zero_at_c10_mg_vel_c6 = lv0[k_zero_at_c10_mg_vel_c6]
                f0b[v_zero_at_c10_mg_vel_c6] = 0.0
            end
            __inl_restrict_to_9_3_mg_vel_c6 = pop!(tripcount_stack)
            for i_restrict_to_c9_mg_vel_c6 = __inl_restrict_to_9_3_mg_vel_c6:-1:1
                p1_restrict_to_c9_mg_vel_c6 = par1[i_restrict_to_c9_mg_vel_c6, 1]
                p2_restrict_to_c9_mg_vel_c6 = par1[i_restrict_to_c9_mg_vel_c6, 2]
                h_restrict_to_c9_mg_vel_c6b = h_restrict_to_c9_mg_vel_c6b + f0b[p2_restrict_to_c9_mg_vel_c6]
                h_restrict_to_c9_mg_vel_c6b = h_restrict_to_c9_mg_vel_c6b + f0b[p1_restrict_to_c9_mg_vel_c6]
                __oldb_0 = h_restrict_to_c9_mg_vel_c6b
                h_restrict_to_c9_mg_vel_c6b = 0.0
                r1b[i_restrict_to_c9_mg_vel_c6] = r1b[i_restrict_to_c9_mg_vel_c6] + 0.5__oldb_0
            end
            __inl_restrict_to_9_4_mg_vel_c6 = pop!(tripcount_stack)
            for j_restrict_to_c9_mg_vel_c6 = __inl_restrict_to_9_4_mg_vel_c6:-1:1
                f0b[j_restrict_to_c9_mg_vel_c6] = 0.0
            end
            __inl_residual_set_8_11_mg_vel_c6 = pop!(tripcount_stack)
            for k_zero_at_c2_residual_set_c8_mg_vel_c6 = __inl_residual_set_8_11_mg_vel_c6:-1:1
                v_zero_at_c2_residual_set_c8_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c8_mg_vel_c6]
                r1[v_zero_at_c2_residual_set_c8_mg_vel_c6] = pop!(r1_stack)
                r1b[v_zero_at_c2_residual_set_c8_mg_vel_c6] = 0.0
            end
            __inl_residual_set_8_13_mg_vel_c6 = pop!(tripcount_stack)
            for i_residual_set_c8_mg_vel_c6 = __inl_residual_set_8_13_mg_vel_c6:-1:1
                r1[i_residual_set_c8_mg_vel_c6] = pop!(r1_stack)
                __oldb_1 = r1b[i_residual_set_c8_mg_vel_c6]
                r1b[i_residual_set_c8_mg_vel_c6] = 0.0
                fyb[i_residual_set_c8_mg_vel_c6] = fyb[i_residual_set_c8_mg_vel_c6] + __oldb_1
                r1b[i_residual_set_c8_mg_vel_c6] = r1b[i_residual_set_c8_mg_vel_c6] + -__oldb_1
            end
            __inl_residual_set_8_12_mg_vel_c6 = pop!(tripcount_stack)
            for c_helm_apply_c1_residual_set_c8_mg_vel_c6 = __inl_residual_set_8_12_mg_vel_c6:-1:1
                n1_helm_apply_c1_residual_set_c8_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1]
                n2_helm_apply_c1_residual_set_c8_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2]
                n3_helm_apply_c1_residual_set_c8_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3]
                r1[n3_helm_apply_c1_residual_set_c8_mg_vel_c6] = pop!(r1_stack)
                __cse_345 = gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3]
                __cse_346 = gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3]
                __cse_347 = r1b[n3_helm_apply_c1_residual_set_c8_mg_vel_c6]
                w_helm_apply_c1_residual_set_c8_mg_vel_c6b = w_helm_apply_c1_residual_set_c8_mg_vel_c6b + (__cse_345 * ux_helm_apply_c1_residual_set_c8_mg_vel_c6 + __cse_346 * uy_helm_apply_c1_residual_set_c8_mg_vel_c6) * __cse_347
                __cse_348 = w_helm_apply_c1_residual_set_c8_mg_vel_c6 * __cse_347
                gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3] = gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3] + ux_helm_apply_c1_residual_set_c8_mg_vel_c6 * __cse_348
                ux_helm_apply_c1_residual_set_c8_mg_vel_c6b = ux_helm_apply_c1_residual_set_c8_mg_vel_c6b + __cse_345 * __cse_348
                gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3] = gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3] + uy_helm_apply_c1_residual_set_c8_mg_vel_c6 * __cse_348
                uy_helm_apply_c1_residual_set_c8_mg_vel_c6b = uy_helm_apply_c1_residual_set_c8_mg_vel_c6b + __cse_346 * __cse_348
                r1[n2_helm_apply_c1_residual_set_c8_mg_vel_c6] = pop!(r1_stack)
                __cse_349 = gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2]
                __cse_350 = gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2]
                __cse_351 = r1b[n2_helm_apply_c1_residual_set_c8_mg_vel_c6]
                w_helm_apply_c1_residual_set_c8_mg_vel_c6b = w_helm_apply_c1_residual_set_c8_mg_vel_c6b + (__cse_349 * ux_helm_apply_c1_residual_set_c8_mg_vel_c6 + __cse_350 * uy_helm_apply_c1_residual_set_c8_mg_vel_c6) * __cse_351
                __cse_352 = w_helm_apply_c1_residual_set_c8_mg_vel_c6 * __cse_351
                gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2] = gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2] + ux_helm_apply_c1_residual_set_c8_mg_vel_c6 * __cse_352
                ux_helm_apply_c1_residual_set_c8_mg_vel_c6b = ux_helm_apply_c1_residual_set_c8_mg_vel_c6b + __cse_349 * __cse_352
                gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2] = gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2] + uy_helm_apply_c1_residual_set_c8_mg_vel_c6 * __cse_352
                uy_helm_apply_c1_residual_set_c8_mg_vel_c6b = uy_helm_apply_c1_residual_set_c8_mg_vel_c6b + __cse_350 * __cse_352
                r1[n1_helm_apply_c1_residual_set_c8_mg_vel_c6] = pop!(r1_stack)
                __cse_353 = gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1]
                __cse_354 = gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1]
                __cse_355 = r1b[n1_helm_apply_c1_residual_set_c8_mg_vel_c6]
                w_helm_apply_c1_residual_set_c8_mg_vel_c6b = w_helm_apply_c1_residual_set_c8_mg_vel_c6b + (__cse_353 * ux_helm_apply_c1_residual_set_c8_mg_vel_c6 + __cse_354 * uy_helm_apply_c1_residual_set_c8_mg_vel_c6) * __cse_355
                __cse_356 = w_helm_apply_c1_residual_set_c8_mg_vel_c6 * __cse_355
                gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1] = gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1] + ux_helm_apply_c1_residual_set_c8_mg_vel_c6 * __cse_356
                ux_helm_apply_c1_residual_set_c8_mg_vel_c6b = ux_helm_apply_c1_residual_set_c8_mg_vel_c6b + __cse_353 * __cse_356
                gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1] = gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1] + uy_helm_apply_c1_residual_set_c8_mg_vel_c6 * __cse_356
                uy_helm_apply_c1_residual_set_c8_mg_vel_c6b = uy_helm_apply_c1_residual_set_c8_mg_vel_c6b + __cse_354 * __cse_356
                w_helm_apply_c1_residual_set_c8_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c8_mg_vel_c6_stack)
                __oldb_1 = w_helm_apply_c1_residual_set_c8_mg_vel_c6b
                w_helm_apply_c1_residual_set_c8_mg_vel_c6b = 0.0
                b_vb = b_vb + area1[c_helm_apply_c1_residual_set_c8_mg_vel_c6] * __oldb_1
                area1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6] = area1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6] + b_v * __oldb_1
                uy_helm_apply_c1_residual_set_c8_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c8_mg_vel_c6_stack)
                __oldb_1 = uy_helm_apply_c1_residual_set_c8_mg_vel_c6b
                uy_helm_apply_c1_residual_set_c8_mg_vel_c6b = 0.0
                __cse_357 = sy[n1_helm_apply_c1_residual_set_c8_mg_vel_c6]
                gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1] = gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1] + __cse_357 * __oldb_1
                syb[n1_helm_apply_c1_residual_set_c8_mg_vel_c6] = syb[n1_helm_apply_c1_residual_set_c8_mg_vel_c6] + __cse_354 * __oldb_1
                __cse_358 = sy[n2_helm_apply_c1_residual_set_c8_mg_vel_c6]
                gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2] = gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2] + __cse_358 * __oldb_1
                syb[n2_helm_apply_c1_residual_set_c8_mg_vel_c6] = syb[n2_helm_apply_c1_residual_set_c8_mg_vel_c6] + __cse_350 * __oldb_1
                __cse_359 = sy[n3_helm_apply_c1_residual_set_c8_mg_vel_c6]
                gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3] = gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3] + __cse_359 * __oldb_1
                syb[n3_helm_apply_c1_residual_set_c8_mg_vel_c6] = syb[n3_helm_apply_c1_residual_set_c8_mg_vel_c6] + __cse_346 * __oldb_1
                ux_helm_apply_c1_residual_set_c8_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c8_mg_vel_c6_stack)
                __oldb_1 = ux_helm_apply_c1_residual_set_c8_mg_vel_c6b
                ux_helm_apply_c1_residual_set_c8_mg_vel_c6b = 0.0
                gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1] = gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1] + __cse_357 * __oldb_1
                syb[n1_helm_apply_c1_residual_set_c8_mg_vel_c6] = syb[n1_helm_apply_c1_residual_set_c8_mg_vel_c6] + __cse_353 * __oldb_1
                gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2] = gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2] + __cse_358 * __oldb_1
                syb[n2_helm_apply_c1_residual_set_c8_mg_vel_c6] = syb[n2_helm_apply_c1_residual_set_c8_mg_vel_c6] + __cse_349 * __oldb_1
                gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3] = gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3] + __cse_359 * __oldb_1
                syb[n3_helm_apply_c1_residual_set_c8_mg_vel_c6] = syb[n3_helm_apply_c1_residual_set_c8_mg_vel_c6] + __cse_345 * __oldb_1
            end
            __inl_residual_set_8_13_mg_vel_c6 = pop!(tripcount_stack)
            for i_helm_apply_c1_residual_set_c8_mg_vel_c6 = __inl_residual_set_8_13_mg_vel_c6:-1:1
                r1[i_helm_apply_c1_residual_set_c8_mg_vel_c6] = pop!(r1_stack)
                __oldb_1 = r1b[i_helm_apply_c1_residual_set_c8_mg_vel_c6]
                r1b[i_helm_apply_c1_residual_set_c8_mg_vel_c6] = 0.0
                __cse_360 = m1[i_helm_apply_c1_residual_set_c8_mg_vel_c6]
                __cse_361 = sy[i_helm_apply_c1_residual_set_c8_mg_vel_c6]
                a_vb = a_vb + (__cse_360 * __cse_361) * __oldb_1
                m1b[i_helm_apply_c1_residual_set_c8_mg_vel_c6] = m1b[i_helm_apply_c1_residual_set_c8_mg_vel_c6] + (a_v * __cse_361) * __oldb_1
                syb[i_helm_apply_c1_residual_set_c8_mg_vel_c6] = syb[i_helm_apply_c1_residual_set_c8_mg_vel_c6] + (a_v * __cse_360) * __oldb_1
            end
            for sa1_mg_vel_c6 = nu1:-1:1
                rho1_cheb_sweep_c7_mg_vel_c6 = pop!(rho1_cheb_sweep_c7_mg_vel_c6_stack)
                rho_cheb_sweep_c7_mg_vel_c6 = pop!(rho_cheb_sweep_c7_mg_vel_c6_stack)
                ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack)
                ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
                uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack)
                uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
                w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack)
                w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
                __inl_cheb_sweep_7_17_mg_vel_c6 = 72
                __inl_cheb_sweep_7_18_mg_vel_c6 = 512
                __inl_cheb_sweep_7_19_mg_vel_c6 = 297
                for j_cheb_sweep_c7_mg_vel_c6 = cdeg:-1:2
                    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
                    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
                    w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
                    rho_cheb_sweep_c7_mg_vel_c6 = pop!(rho_cheb_sweep_c7_mg_vel_c6_stack)
                    __oldb_1 = rho_cheb_sweep_c7_mg_vel_c6b
                    rho_cheb_sweep_c7_mg_vel_c6b = 0.0
                    rho1_cheb_sweep_c7_mg_vel_c6b = rho1_cheb_sweep_c7_mg_vel_c6b + __oldb_1
                    __inl_cheb_sweep_7_19_mg_vel_c6 = pop!(tripcount_stack)
                    for i2_cheb_sweep_c7_mg_vel_c6 = __inl_cheb_sweep_7_19_mg_vel_c6:-1:1
                        sy[i2_cheb_sweep_c7_mg_vel_c6] = pop!(sy_stack)
                        e1b[i2_cheb_sweep_c7_mg_vel_c6] = e1b[i2_cheb_sweep_c7_mg_vel_c6] + syb[i2_cheb_sweep_c7_mg_vel_c6]
                        e1[i2_cheb_sweep_c7_mg_vel_c6] = pop!(e1_stack)
                        __oldb_1 = e1b[i2_cheb_sweep_c7_mg_vel_c6]
                        e1b[i2_cheb_sweep_c7_mg_vel_c6] = 0.0
                        __cse_362 = e1[i2_cheb_sweep_c7_mg_vel_c6]
                        rho1_cheb_sweep_c7_mg_vel_c6b = rho1_cheb_sweep_c7_mg_vel_c6b + (rho_cheb_sweep_c7_mg_vel_c6 * __cse_362) * __oldb_1
                        rho_cheb_sweep_c7_mg_vel_c6b = rho_cheb_sweep_c7_mg_vel_c6b + (rho1_cheb_sweep_c7_mg_vel_c6 * __cse_362) * __oldb_1
                        e1b[i2_cheb_sweep_c7_mg_vel_c6] = e1b[i2_cheb_sweep_c7_mg_vel_c6] + (rho1_cheb_sweep_c7_mg_vel_c6 * rho_cheb_sweep_c7_mg_vel_c6) * __oldb_1
                        __cse_363 = r1[i2_cheb_sweep_c7_mg_vel_c6]
                        __cse_364 = dg1[i2_cheb_sweep_c7_mg_vel_c6]
                        __cse_365 = (1.0 / __cse_364) * __oldb_1
                        __cse_366 = __cse_363 * __cse_365
                        rho1_cheb_sweep_c7_mg_vel_c6b = rho1_cheb_sweep_c7_mg_vel_c6b + 2.0 * ((1.0 / delta_cheb_sweep_c7_mg_vel_c6) * __cse_366)
                        __cse_367 = 2.0rho1_cheb_sweep_c7_mg_vel_c6
                        delta_cheb_sweep_c7_mg_vel_c6b = delta_cheb_sweep_c7_mg_vel_c6b + -(__cse_367 / delta_cheb_sweep_c7_mg_vel_c6 ^ 2) * __cse_366
                        __cse_368 = __cse_367 / delta_cheb_sweep_c7_mg_vel_c6
                        r1b[i2_cheb_sweep_c7_mg_vel_c6] = r1b[i2_cheb_sweep_c7_mg_vel_c6] + __cse_368 * __cse_365
                        dg1b[i2_cheb_sweep_c7_mg_vel_c6] = dg1b[i2_cheb_sweep_c7_mg_vel_c6] + -((__cse_368 * __cse_363) / __cse_364 ^ 2) * __oldb_1
                    end
                    __inl_cheb_sweep_7_17_mg_vel_c6 = pop!(tripcount_stack)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = __inl_cheb_sweep_7_17_mg_vel_c6:-1:1
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = pop!(r1_stack)
                        r1b[v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = 0.0
                    end
                    __inl_cheb_sweep_7_19_mg_vel_c6 = pop!(tripcount_stack)
                    for i_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = __inl_cheb_sweep_7_19_mg_vel_c6:-1:1
                        r1[i_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = pop!(r1_stack)
                        __oldb_1 = r1b[i_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        r1b[i_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = 0.0
                        fyb[i_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = fyb[i_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + __oldb_1
                        r1b[i_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = r1b[i_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + -__oldb_1
                    end
                    __inl_cheb_sweep_7_18_mg_vel_c6 = pop!(tripcount_stack)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = __inl_cheb_sweep_7_18_mg_vel_c6:-1:1
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3]
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = pop!(r1_stack)
                        __cse_369 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3]
                        __cse_370 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3]
                        __cse_371 = r1b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b + (__cse_369 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 + __cse_370 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6) * __cse_371
                        __cse_372 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 * __cse_371
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 * __cse_372
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b + __cse_369 * __cse_372
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 * __cse_372
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b + __cse_370 * __cse_372
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = pop!(r1_stack)
                        __cse_373 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2]
                        __cse_374 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2]
                        __cse_375 = r1b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b + (__cse_373 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 + __cse_374 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6) * __cse_375
                        __cse_376 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 * __cse_375
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 * __cse_376
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b + __cse_373 * __cse_376
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 * __cse_376
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b + __cse_374 * __cse_376
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = pop!(r1_stack)
                        __cse_377 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1]
                        __cse_378 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1]
                        __cse_379 = r1b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b + (__cse_377 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 + __cse_378 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6) * __cse_379
                        __cse_380 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 * __cse_379
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 * __cse_380
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b + __cse_377 * __cse_380
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 * __cse_380
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b + __cse_378 * __cse_380
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
                        __oldb_1 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b = 0.0
                        b_vb = b_vb + area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] * __oldb_1
                        area1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = area1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + b_v * __oldb_1
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
                        __oldb_1 = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b = 0.0
                        __cse_381 = sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1] + __cse_381 * __oldb_1
                        syb[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = syb[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + __cse_378 * __oldb_1
                        __cse_382 = sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2] + __cse_382 * __oldb_1
                        syb[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = syb[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + __cse_374 * __oldb_1
                        __cse_383 = sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3] + __cse_383 * __oldb_1
                        syb[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = syb[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + __cse_370 * __oldb_1
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6_stack)
                        __oldb_1 = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6b = 0.0
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1] + __cse_381 * __oldb_1
                        syb[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = syb[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + __cse_377 * __oldb_1
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2] + __cse_382 * __oldb_1
                        syb[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = syb[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + __cse_373 * __oldb_1
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3] + __cse_383 * __oldb_1
                        syb[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = syb[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + __cse_369 * __oldb_1
                    end
                    __inl_cheb_sweep_7_19_mg_vel_c6 = pop!(tripcount_stack)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = __inl_cheb_sweep_7_19_mg_vel_c6:-1:1
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = pop!(r1_stack)
                        __oldb_1 = r1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        r1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = 0.0
                        __cse_384 = m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        __cse_385 = sy[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        a_vb = a_vb + (__cse_384 * __cse_385) * __oldb_1
                        m1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = m1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + (a_v * __cse_385) * __oldb_1
                        syb[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = syb[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + (a_v * __cse_384) * __oldb_1
                    end
                    rho1_cheb_sweep_c7_mg_vel_c6 = pop!(rho1_cheb_sweep_c7_mg_vel_c6_stack)
                    __oldb_1 = rho1_cheb_sweep_c7_mg_vel_c6b
                    rho1_cheb_sweep_c7_mg_vel_c6b = 0.0
                    __cse_386 = -(1.0 / (2.0sig_cheb_sweep_c7_mg_vel_c6 - rho_cheb_sweep_c7_mg_vel_c6) ^ 2) * __oldb_1
                    sig_cheb_sweep_c7_mg_vel_c6b = sig_cheb_sweep_c7_mg_vel_c6b + 2.0__cse_386
                    rho_cheb_sweep_c7_mg_vel_c6b = rho_cheb_sweep_c7_mg_vel_c6b + -__cse_386
                end
                __inl_cheb_sweep_7_19_mg_vel_c6 = pop!(tripcount_stack)
                for i_cheb_sweep_c7_mg_vel_c6 = __inl_cheb_sweep_7_19_mg_vel_c6:-1:1
                    sy[i_cheb_sweep_c7_mg_vel_c6] = pop!(sy_stack)
                    e1b[i_cheb_sweep_c7_mg_vel_c6] = e1b[i_cheb_sweep_c7_mg_vel_c6] + syb[i_cheb_sweep_c7_mg_vel_c6]
                    e1[i_cheb_sweep_c7_mg_vel_c6] = pop!(e1_stack)
                    __oldb_1 = e1b[i_cheb_sweep_c7_mg_vel_c6]
                    e1b[i_cheb_sweep_c7_mg_vel_c6] = 0.0
                    __cse_387 = dg1[i_cheb_sweep_c7_mg_vel_c6]
                    __cse_388 = __cse_387 * theta_cheb_sweep_c7_mg_vel_c6
                    r1b[i_cheb_sweep_c7_mg_vel_c6] = r1b[i_cheb_sweep_c7_mg_vel_c6] + (1.0 / __cse_388) * __oldb_1
                    __cse_389 = -(r1[i_cheb_sweep_c7_mg_vel_c6] / __cse_388 ^ 2) * __oldb_1
                    dg1b[i_cheb_sweep_c7_mg_vel_c6] = dg1b[i_cheb_sweep_c7_mg_vel_c6] + theta_cheb_sweep_c7_mg_vel_c6 * __cse_389
                    theta_cheb_sweep_c7_mg_vel_c6b = theta_cheb_sweep_c7_mg_vel_c6b + __cse_387 * __cse_389
                end
                __inl_cheb_sweep_7_17_mg_vel_c6 = pop!(tripcount_stack)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = __inl_cheb_sweep_7_17_mg_vel_c6:-1:1
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = pop!(r1_stack)
                    r1b[v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = 0.0
                end
                __inl_cheb_sweep_7_19_mg_vel_c6 = pop!(tripcount_stack)
                for i_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = __inl_cheb_sweep_7_19_mg_vel_c6:-1:1
                    r1[i_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = pop!(r1_stack)
                    __oldb_1 = r1b[i_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    r1b[i_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = 0.0
                    fyb[i_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = fyb[i_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + __oldb_1
                    r1b[i_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = r1b[i_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + -__oldb_1
                end
                __inl_cheb_sweep_7_18_mg_vel_c6 = pop!(tripcount_stack)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = __inl_cheb_sweep_7_18_mg_vel_c6:-1:1
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3]
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = pop!(r1_stack)
                    __cse_390 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3]
                    __cse_391 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3]
                    __cse_392 = r1b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b + (__cse_390 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 + __cse_391 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6) * __cse_392
                    __cse_393 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 * __cse_392
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 * __cse_393
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b + __cse_390 * __cse_393
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 * __cse_393
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b + __cse_391 * __cse_393
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = pop!(r1_stack)
                    __cse_394 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2]
                    __cse_395 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2]
                    __cse_396 = r1b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b + (__cse_394 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 + __cse_395 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6) * __cse_396
                    __cse_397 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 * __cse_396
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 * __cse_397
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b + __cse_394 * __cse_397
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 * __cse_397
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b + __cse_395 * __cse_397
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = pop!(r1_stack)
                    __cse_398 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1]
                    __cse_399 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1]
                    __cse_400 = r1b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b + (__cse_398 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 + __cse_399 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6) * __cse_400
                    __cse_401 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 * __cse_400
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 * __cse_401
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b + __cse_398 * __cse_401
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 * __cse_401
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b + __cse_399 * __cse_401
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack)
                    __oldb_1 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b = 0.0
                    b_vb = b_vb + area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] * __oldb_1
                    area1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = area1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + b_v * __oldb_1
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack)
                    __oldb_1 = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b = 0.0
                    __cse_402 = sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1] + __cse_402 * __oldb_1
                    syb[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = syb[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + __cse_399 * __oldb_1
                    __cse_403 = sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2] + __cse_403 * __oldb_1
                    syb[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = syb[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + __cse_395 * __oldb_1
                    __cse_404 = sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3] + __cse_404 * __oldb_1
                    syb[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = syb[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + __cse_391 * __oldb_1
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6_stack)
                    __oldb_1 = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6b = 0.0
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1] + __cse_402 * __oldb_1
                    syb[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = syb[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + __cse_398 * __oldb_1
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2] + __cse_403 * __oldb_1
                    syb[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = syb[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + __cse_394 * __oldb_1
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3] + __cse_404 * __oldb_1
                    syb[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = syb[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + __cse_390 * __oldb_1
                end
                __inl_cheb_sweep_7_19_mg_vel_c6 = pop!(tripcount_stack)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = __inl_cheb_sweep_7_19_mg_vel_c6:-1:1
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = pop!(r1_stack)
                    __oldb_1 = r1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    r1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = 0.0
                    __cse_405 = m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    __cse_406 = sy[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    a_vb = a_vb + (__cse_405 * __cse_406) * __oldb_1
                    m1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = m1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + (a_v * __cse_406) * __oldb_1
                    syb[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = syb[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + (a_v * __cse_405) * __oldb_1
                end
                __oldb_0 = rho_cheb_sweep_c7_mg_vel_c6b
                rho_cheb_sweep_c7_mg_vel_c6b = 0.0
                sig_cheb_sweep_c7_mg_vel_c6b = sig_cheb_sweep_c7_mg_vel_c6b + -(1.0 / sig_cheb_sweep_c7_mg_vel_c6 ^ 2) * __oldb_0
                sig_cheb_sweep_c7_mg_vel_c6 = pop!(sig_cheb_sweep_c7_mg_vel_c6_stack)
                __oldb_1 = sig_cheb_sweep_c7_mg_vel_c6b
                sig_cheb_sweep_c7_mg_vel_c6b = 0.0
                theta_cheb_sweep_c7_mg_vel_c6b = theta_cheb_sweep_c7_mg_vel_c6b + (1.0 / delta_cheb_sweep_c7_mg_vel_c6) * __oldb_1
                delta_cheb_sweep_c7_mg_vel_c6b = delta_cheb_sweep_c7_mg_vel_c6b + -(theta_cheb_sweep_c7_mg_vel_c6 / delta_cheb_sweep_c7_mg_vel_c6 ^ 2) * __oldb_1
                delta_cheb_sweep_c7_mg_vel_c6 = pop!(delta_cheb_sweep_c7_mg_vel_c6_stack)
                __oldb_1 = delta_cheb_sweep_c7_mg_vel_c6b
                delta_cheb_sweep_c7_mg_vel_c6b = 0.0
                __cse_407 = 0.5__oldb_1
                __inl_cheb_sweep_7_3_mg_vel_c6b = __inl_cheb_sweep_7_3_mg_vel_c6b + __cse_407
                lmin_cheb_sweep_c7_mg_vel_c6b = lmin_cheb_sweep_c7_mg_vel_c6b + -__cse_407
                theta_cheb_sweep_c7_mg_vel_c6 = pop!(theta_cheb_sweep_c7_mg_vel_c6_stack)
                __oldb_1 = theta_cheb_sweep_c7_mg_vel_c6b
                theta_cheb_sweep_c7_mg_vel_c6b = 0.0
                __cse_408 = 0.5__oldb_1
                __inl_cheb_sweep_7_3_mg_vel_c6b = __inl_cheb_sweep_7_3_mg_vel_c6b + __cse_408
                lmin_cheb_sweep_c7_mg_vel_c6b = lmin_cheb_sweep_c7_mg_vel_c6b + __cse_408
                __oldb_0 = lmin_cheb_sweep_c7_mg_vel_c6b
                lmin_cheb_sweep_c7_mg_vel_c6b = 0.0
                __inl_cheb_sweep_7_3_mg_vel_c6b = __inl_cheb_sweep_7_3_mg_vel_c6b + (1.0 / cratio) * __oldb_0
                cratiob = cratiob + -(__inl_cheb_sweep_7_3_mg_vel_c6 / cratio ^ 2) * __oldb_0
                __inl_cheb_sweep_7_3_mg_vel_c6 = pop!(__inl_cheb_sweep_7_3_mg_vel_c6_stack)
                __oldb_1 = __inl_cheb_sweep_7_3_mg_vel_c6b
                __inl_cheb_sweep_7_3_mg_vel_c6b = 0.0
                lmaxb[2] = lmaxb[2] + __oldb_1
            end
        end
    end
    nityb[1] = 0.0
    rn_mg_vel_c6b = 0.0
    for i_sqnorm_set_c6_mg_vel_c6 = __inl_sqnorm_set_6_2_mg_vel_c6:-1:1
        __cse_409 = r1[i_sqnorm_set_c6_mg_vel_c6] * rnvb[1]
        r1b[i_sqnorm_set_c6_mg_vel_c6] = r1b[i_sqnorm_set_c6_mg_vel_c6] + __cse_409
        r1b[i_sqnorm_set_c6_mg_vel_c6] = r1b[i_sqnorm_set_c6_mg_vel_c6] + __cse_409
    end
    rnvb[1] = 0.0
    for k_zero_at_c2_residual_set_c5_mg_vel_c6 = __inl_residual_set_5_11_mg_vel_c6:-1:1
        v_zero_at_c2_residual_set_c5_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c5_mg_vel_c6]
        r1[v_zero_at_c2_residual_set_c5_mg_vel_c6] = pop!(r1_stack)
        r1b[v_zero_at_c2_residual_set_c5_mg_vel_c6] = 0.0
    end
    for i_residual_set_c5_mg_vel_c6 = __inl_residual_set_5_13_mg_vel_c6:-1:1
        r1[i_residual_set_c5_mg_vel_c6] = pop!(r1_stack)
        __oldb_1 = r1b[i_residual_set_c5_mg_vel_c6]
        r1b[i_residual_set_c5_mg_vel_c6] = 0.0
        fyb[i_residual_set_c5_mg_vel_c6] = fyb[i_residual_set_c5_mg_vel_c6] + __oldb_1
        r1b[i_residual_set_c5_mg_vel_c6] = r1b[i_residual_set_c5_mg_vel_c6] + -__oldb_1
    end
    for c_helm_apply_c1_residual_set_c5_mg_vel_c6 = __inl_residual_set_5_12_mg_vel_c6:-1:1
        n1_helm_apply_c1_residual_set_c5_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1]
        n2_helm_apply_c1_residual_set_c5_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2]
        n3_helm_apply_c1_residual_set_c5_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3]
        r1[n3_helm_apply_c1_residual_set_c5_mg_vel_c6] = pop!(r1_stack)
        __cse_410 = gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3]
        __cse_411 = gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3]
        __cse_412 = r1b[n3_helm_apply_c1_residual_set_c5_mg_vel_c6]
        w_helm_apply_c1_residual_set_c5_mg_vel_c6b = w_helm_apply_c1_residual_set_c5_mg_vel_c6b + (__cse_410 * ux_helm_apply_c1_residual_set_c5_mg_vel_c6 + __cse_411 * uy_helm_apply_c1_residual_set_c5_mg_vel_c6) * __cse_412
        __cse_413 = w_helm_apply_c1_residual_set_c5_mg_vel_c6 * __cse_412
        gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3] = gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3] + ux_helm_apply_c1_residual_set_c5_mg_vel_c6 * __cse_413
        ux_helm_apply_c1_residual_set_c5_mg_vel_c6b = ux_helm_apply_c1_residual_set_c5_mg_vel_c6b + __cse_410 * __cse_413
        gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3] = gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3] + uy_helm_apply_c1_residual_set_c5_mg_vel_c6 * __cse_413
        uy_helm_apply_c1_residual_set_c5_mg_vel_c6b = uy_helm_apply_c1_residual_set_c5_mg_vel_c6b + __cse_411 * __cse_413
        r1[n2_helm_apply_c1_residual_set_c5_mg_vel_c6] = pop!(r1_stack)
        __cse_414 = gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2]
        __cse_415 = gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2]
        __cse_416 = r1b[n2_helm_apply_c1_residual_set_c5_mg_vel_c6]
        w_helm_apply_c1_residual_set_c5_mg_vel_c6b = w_helm_apply_c1_residual_set_c5_mg_vel_c6b + (__cse_414 * ux_helm_apply_c1_residual_set_c5_mg_vel_c6 + __cse_415 * uy_helm_apply_c1_residual_set_c5_mg_vel_c6) * __cse_416
        __cse_417 = w_helm_apply_c1_residual_set_c5_mg_vel_c6 * __cse_416
        gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2] = gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2] + ux_helm_apply_c1_residual_set_c5_mg_vel_c6 * __cse_417
        ux_helm_apply_c1_residual_set_c5_mg_vel_c6b = ux_helm_apply_c1_residual_set_c5_mg_vel_c6b + __cse_414 * __cse_417
        gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2] = gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2] + uy_helm_apply_c1_residual_set_c5_mg_vel_c6 * __cse_417
        uy_helm_apply_c1_residual_set_c5_mg_vel_c6b = uy_helm_apply_c1_residual_set_c5_mg_vel_c6b + __cse_415 * __cse_417
        r1[n1_helm_apply_c1_residual_set_c5_mg_vel_c6] = pop!(r1_stack)
        __cse_418 = gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1]
        __cse_419 = gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1]
        __cse_420 = r1b[n1_helm_apply_c1_residual_set_c5_mg_vel_c6]
        w_helm_apply_c1_residual_set_c5_mg_vel_c6b = w_helm_apply_c1_residual_set_c5_mg_vel_c6b + (__cse_418 * ux_helm_apply_c1_residual_set_c5_mg_vel_c6 + __cse_419 * uy_helm_apply_c1_residual_set_c5_mg_vel_c6) * __cse_420
        __cse_421 = w_helm_apply_c1_residual_set_c5_mg_vel_c6 * __cse_420
        gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1] = gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1] + ux_helm_apply_c1_residual_set_c5_mg_vel_c6 * __cse_421
        ux_helm_apply_c1_residual_set_c5_mg_vel_c6b = ux_helm_apply_c1_residual_set_c5_mg_vel_c6b + __cse_418 * __cse_421
        gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1] = gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1] + uy_helm_apply_c1_residual_set_c5_mg_vel_c6 * __cse_421
        uy_helm_apply_c1_residual_set_c5_mg_vel_c6b = uy_helm_apply_c1_residual_set_c5_mg_vel_c6b + __cse_419 * __cse_421
        w_helm_apply_c1_residual_set_c5_mg_vel_c6 = pop!(w_helm_apply_c1_residual_set_c5_mg_vel_c6_stack)
        __oldb_1 = w_helm_apply_c1_residual_set_c5_mg_vel_c6b
        w_helm_apply_c1_residual_set_c5_mg_vel_c6b = 0.0
        b_vb = b_vb + area1[c_helm_apply_c1_residual_set_c5_mg_vel_c6] * __oldb_1
        area1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6] = area1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6] + b_v * __oldb_1
        uy_helm_apply_c1_residual_set_c5_mg_vel_c6 = pop!(uy_helm_apply_c1_residual_set_c5_mg_vel_c6_stack)
        __oldb_1 = uy_helm_apply_c1_residual_set_c5_mg_vel_c6b
        uy_helm_apply_c1_residual_set_c5_mg_vel_c6b = 0.0
        __cse_422 = sy[n1_helm_apply_c1_residual_set_c5_mg_vel_c6]
        gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1] = gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1] + __cse_422 * __oldb_1
        syb[n1_helm_apply_c1_residual_set_c5_mg_vel_c6] = syb[n1_helm_apply_c1_residual_set_c5_mg_vel_c6] + __cse_419 * __oldb_1
        __cse_423 = sy[n2_helm_apply_c1_residual_set_c5_mg_vel_c6]
        gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2] = gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2] + __cse_423 * __oldb_1
        syb[n2_helm_apply_c1_residual_set_c5_mg_vel_c6] = syb[n2_helm_apply_c1_residual_set_c5_mg_vel_c6] + __cse_415 * __oldb_1
        __cse_424 = sy[n3_helm_apply_c1_residual_set_c5_mg_vel_c6]
        gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3] = gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3] + __cse_424 * __oldb_1
        syb[n3_helm_apply_c1_residual_set_c5_mg_vel_c6] = syb[n3_helm_apply_c1_residual_set_c5_mg_vel_c6] + __cse_411 * __oldb_1
        ux_helm_apply_c1_residual_set_c5_mg_vel_c6 = pop!(ux_helm_apply_c1_residual_set_c5_mg_vel_c6_stack)
        __oldb_1 = ux_helm_apply_c1_residual_set_c5_mg_vel_c6b
        ux_helm_apply_c1_residual_set_c5_mg_vel_c6b = 0.0
        gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1] = gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1] + __cse_422 * __oldb_1
        syb[n1_helm_apply_c1_residual_set_c5_mg_vel_c6] = syb[n1_helm_apply_c1_residual_set_c5_mg_vel_c6] + __cse_418 * __oldb_1
        gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2] = gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2] + __cse_423 * __oldb_1
        syb[n2_helm_apply_c1_residual_set_c5_mg_vel_c6] = syb[n2_helm_apply_c1_residual_set_c5_mg_vel_c6] + __cse_414 * __oldb_1
        gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3] = gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3] + __cse_424 * __oldb_1
        syb[n3_helm_apply_c1_residual_set_c5_mg_vel_c6] = syb[n3_helm_apply_c1_residual_set_c5_mg_vel_c6] + __cse_410 * __oldb_1
    end
    for i_helm_apply_c1_residual_set_c5_mg_vel_c6 = __inl_residual_set_5_13_mg_vel_c6:-1:1
        r1[i_helm_apply_c1_residual_set_c5_mg_vel_c6] = pop!(r1_stack)
        __oldb_1 = r1b[i_helm_apply_c1_residual_set_c5_mg_vel_c6]
        r1b[i_helm_apply_c1_residual_set_c5_mg_vel_c6] = 0.0
        __cse_425 = m1[i_helm_apply_c1_residual_set_c5_mg_vel_c6]
        __cse_426 = sy[i_helm_apply_c1_residual_set_c5_mg_vel_c6]
        a_vb = a_vb + (__cse_425 * __cse_426) * __oldb_1
        m1b[i_helm_apply_c1_residual_set_c5_mg_vel_c6] = m1b[i_helm_apply_c1_residual_set_c5_mg_vel_c6] + (a_v * __cse_426) * __oldb_1
        syb[i_helm_apply_c1_residual_set_c5_mg_vel_c6] = syb[i_helm_apply_c1_residual_set_c5_mg_vel_c6] + (a_v * __cse_425) * __oldb_1
    end
    tolsq_mg_vel_c6b = 0.0
    for i_sqnorm_set_c4_mg_vel_c6 = __inl_sqnorm_set_4_2_mg_vel_c6:-1:1
        __cse_427 = fy[i_sqnorm_set_c4_mg_vel_c6] * rnvb[1]
        fyb[i_sqnorm_set_c4_mg_vel_c6] = fyb[i_sqnorm_set_c4_mg_vel_c6] + __cse_427
        fyb[i_sqnorm_set_c4_mg_vel_c6] = fyb[i_sqnorm_set_c4_mg_vel_c6] + __cse_427
    end
    rnvb[1] = 0.0
    for k_zero_at_c3_mg_vel_c6 = __inl_zero_at_3_3_mg_vel_c6:-1:1
        v_zero_at_c3_mg_vel_c6 = lv1[k_zero_at_c3_mg_vel_c6]
        fyb[v_zero_at_c3_mg_vel_c6] = 0.0
    end
    for i_diag_set_c2_mg_vel_c6 = __inl_diag_set_2_5_mg_vel_c6:-1:1
        dg1[i_diag_set_c2_mg_vel_c6] = pop!(dg1_stack)
        __oldb_1 = dg1b[i_diag_set_c2_mg_vel_c6]
        dg1b[i_diag_set_c2_mg_vel_c6] = 0.0
        a_vb = a_vb + m1[i_diag_set_c2_mg_vel_c6] * __oldb_1
        m1b[i_diag_set_c2_mg_vel_c6] = m1b[i_diag_set_c2_mg_vel_c6] + a_v * __oldb_1
        b_vb = b_vb + kd1[i_diag_set_c2_mg_vel_c6] * __oldb_1
        kd1b[i_diag_set_c2_mg_vel_c6] = kd1b[i_diag_set_c2_mg_vel_c6] + b_v * __oldb_1
    end
    for i_diag_set_c1_mg_vel_c6 = __inl_diag_set_1_5_mg_vel_c6:-1:1
        dg0[i_diag_set_c1_mg_vel_c6] = pop!(dg0_stack)
        __oldb_1 = dg0b[i_diag_set_c1_mg_vel_c6]
        dg0b[i_diag_set_c1_mg_vel_c6] = 0.0
        a_vb = a_vb + m0[i_diag_set_c1_mg_vel_c6] * __oldb_1
        m0b[i_diag_set_c1_mg_vel_c6] = m0b[i_diag_set_c1_mg_vel_c6] + a_v * __oldb_1
        b_vb = b_vb + kd0[i_diag_set_c1_mg_vel_c6] * __oldb_1
        kd0b[i_diag_set_c1_mg_vel_c6] = kd0b[i_diag_set_c1_mg_vel_c6] + b_v * __oldb_1
    end
    for kk_mg_vel_c5 = maxit:-1:1
        __inl_cheb_sweep_12_3_mg_vel_c5 = pop!(__inl_cheb_sweep_12_3_mg_vel_c5_stack)
        __inl_cheb_sweep_16_3_mg_vel_c5 = pop!(__inl_cheb_sweep_16_3_mg_vel_c5_stack)
        __inl_cheb_sweep_7_3_mg_vel_c5 = pop!(__inl_cheb_sweep_7_3_mg_vel_c5_stack)
        delta_cheb_sweep_c12_mg_vel_c5 = pop!(delta_cheb_sweep_c12_mg_vel_c5_stack)
        delta_cheb_sweep_c16_mg_vel_c5 = pop!(delta_cheb_sweep_c16_mg_vel_c5_stack)
        delta_cheb_sweep_c7_mg_vel_c5 = pop!(delta_cheb_sweep_c7_mg_vel_c5_stack)
        rho1_cheb_sweep_c12_mg_vel_c5 = pop!(rho1_cheb_sweep_c12_mg_vel_c5_stack)
        rho1_cheb_sweep_c16_mg_vel_c5 = pop!(rho1_cheb_sweep_c16_mg_vel_c5_stack)
        rho1_cheb_sweep_c7_mg_vel_c5 = pop!(rho1_cheb_sweep_c7_mg_vel_c5_stack)
        rn_mg_vel_c5 = pop!(rn_mg_vel_c5_stack)
        sig_cheb_sweep_c12_mg_vel_c5 = pop!(sig_cheb_sweep_c12_mg_vel_c5_stack)
        sig_cheb_sweep_c16_mg_vel_c5 = pop!(sig_cheb_sweep_c16_mg_vel_c5_stack)
        sig_cheb_sweep_c7_mg_vel_c5 = pop!(sig_cheb_sweep_c7_mg_vel_c5_stack)
        theta_cheb_sweep_c12_mg_vel_c5 = pop!(theta_cheb_sweep_c12_mg_vel_c5_stack)
        theta_cheb_sweep_c16_mg_vel_c5 = pop!(theta_cheb_sweep_c16_mg_vel_c5_stack)
        theta_cheb_sweep_c7_mg_vel_c5 = pop!(theta_cheb_sweep_c7_mg_vel_c5_stack)
        ux_helm_apply_c1_residual_set_c17_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c17_mg_vel_c5_stack)
        ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack)
        ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack)
        ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack)
        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
        ux_helm_apply_c1_residual_set_c8_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c8_mg_vel_c5_stack)
        uy_helm_apply_c1_residual_set_c17_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c17_mg_vel_c5_stack)
        uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack)
        uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack)
        uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack)
        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
        uy_helm_apply_c1_residual_set_c8_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c8_mg_vel_c5_stack)
        w_helm_apply_c1_residual_set_c17_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c17_mg_vel_c5_stack)
        w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack)
        w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack)
        w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack)
        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
        w_helm_apply_c1_residual_set_c8_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c8_mg_vel_c5_stack)
        __branch = pop!(branch_stack)
        if __branch == 1
            __inl_cheb_sweep_12_3_mg_vel_c5 = pop!(__inl_cheb_sweep_12_3_mg_vel_c5_stack)
            __inl_cheb_sweep_16_3_mg_vel_c5 = pop!(__inl_cheb_sweep_16_3_mg_vel_c5_stack)
            __inl_cheb_sweep_7_3_mg_vel_c5 = pop!(__inl_cheb_sweep_7_3_mg_vel_c5_stack)
            delta_cheb_sweep_c12_mg_vel_c5 = pop!(delta_cheb_sweep_c12_mg_vel_c5_stack)
            delta_cheb_sweep_c16_mg_vel_c5 = pop!(delta_cheb_sweep_c16_mg_vel_c5_stack)
            delta_cheb_sweep_c7_mg_vel_c5 = pop!(delta_cheb_sweep_c7_mg_vel_c5_stack)
            rho1_cheb_sweep_c12_mg_vel_c5 = pop!(rho1_cheb_sweep_c12_mg_vel_c5_stack)
            rho1_cheb_sweep_c16_mg_vel_c5 = pop!(rho1_cheb_sweep_c16_mg_vel_c5_stack)
            rho1_cheb_sweep_c7_mg_vel_c5 = pop!(rho1_cheb_sweep_c7_mg_vel_c5_stack)
            sig_cheb_sweep_c12_mg_vel_c5 = pop!(sig_cheb_sweep_c12_mg_vel_c5_stack)
            sig_cheb_sweep_c16_mg_vel_c5 = pop!(sig_cheb_sweep_c16_mg_vel_c5_stack)
            sig_cheb_sweep_c7_mg_vel_c5 = pop!(sig_cheb_sweep_c7_mg_vel_c5_stack)
            theta_cheb_sweep_c12_mg_vel_c5 = pop!(theta_cheb_sweep_c12_mg_vel_c5_stack)
            theta_cheb_sweep_c16_mg_vel_c5 = pop!(theta_cheb_sweep_c16_mg_vel_c5_stack)
            theta_cheb_sweep_c7_mg_vel_c5 = pop!(theta_cheb_sweep_c7_mg_vel_c5_stack)
            ux_helm_apply_c1_residual_set_c17_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c17_mg_vel_c5_stack)
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack)
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack)
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack)
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
            ux_helm_apply_c1_residual_set_c8_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c8_mg_vel_c5_stack)
            uy_helm_apply_c1_residual_set_c17_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c17_mg_vel_c5_stack)
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack)
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack)
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack)
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
            uy_helm_apply_c1_residual_set_c8_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c8_mg_vel_c5_stack)
            w_helm_apply_c1_residual_set_c17_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c17_mg_vel_c5_stack)
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack)
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack)
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack)
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
            w_helm_apply_c1_residual_set_c8_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c8_mg_vel_c5_stack)
            __inl_residual_set_8_11_mg_vel_c5 = 72
            __inl_residual_set_8_12_mg_vel_c5 = 512
            __inl_residual_set_8_13_mg_vel_c5 = 297
            __inl_restrict_to_9_3_mg_vel_c5 = 297
            __inl_restrict_to_9_4_mg_vel_c5 = 85
            __inl_zero_at_10_3_mg_vel_c5 = 36
            __inl_fill_zero_11_2_mg_vel_c5 = 85
            __inl_prolong_set_13_3_mg_vel_c5 = 297
            __inl_zero_at_14_3_mg_vel_c5 = 72
            __inl_add_to_15_3_mg_vel_c5 = 297
            __inl_residual_set_17_11_mg_vel_c5 = 72
            __inl_residual_set_17_12_mg_vel_c5 = 512
            __inl_residual_set_17_13_mg_vel_c5 = 297
            __inl_sqnorm_set_18_2_mg_vel_c5 = 297
            rn_mg_vel_c5b = 0.0
            __inl_sqnorm_set_18_2_mg_vel_c5 = pop!(tripcount_stack)
            for i_sqnorm_set_c18_mg_vel_c5 = __inl_sqnorm_set_18_2_mg_vel_c5:-1:1
                __cse_428 = r1[i_sqnorm_set_c18_mg_vel_c5] * rnvb[1]
                r1b[i_sqnorm_set_c18_mg_vel_c5] = r1b[i_sqnorm_set_c18_mg_vel_c5] + __cse_428
                r1b[i_sqnorm_set_c18_mg_vel_c5] = r1b[i_sqnorm_set_c18_mg_vel_c5] + __cse_428
            end
            rnvb[1] = 0.0
            __inl_residual_set_17_11_mg_vel_c5 = pop!(tripcount_stack)
            for k_zero_at_c2_residual_set_c17_mg_vel_c5 = __inl_residual_set_17_11_mg_vel_c5:-1:1
                v_zero_at_c2_residual_set_c17_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c17_mg_vel_c5]
                r1[v_zero_at_c2_residual_set_c17_mg_vel_c5] = pop!(r1_stack)
                r1b[v_zero_at_c2_residual_set_c17_mg_vel_c5] = 0.0
            end
            __inl_residual_set_17_13_mg_vel_c5 = pop!(tripcount_stack)
            for i_residual_set_c17_mg_vel_c5 = __inl_residual_set_17_13_mg_vel_c5:-1:1
                r1[i_residual_set_c17_mg_vel_c5] = pop!(r1_stack)
                __oldb_1 = r1b[i_residual_set_c17_mg_vel_c5]
                r1b[i_residual_set_c17_mg_vel_c5] = 0.0
                fxb[i_residual_set_c17_mg_vel_c5] = fxb[i_residual_set_c17_mg_vel_c5] + __oldb_1
                r1b[i_residual_set_c17_mg_vel_c5] = r1b[i_residual_set_c17_mg_vel_c5] + -__oldb_1
            end
            __inl_residual_set_17_12_mg_vel_c5 = pop!(tripcount_stack)
            for c_helm_apply_c1_residual_set_c17_mg_vel_c5 = __inl_residual_set_17_12_mg_vel_c5:-1:1
                n1_helm_apply_c1_residual_set_c17_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1]
                n2_helm_apply_c1_residual_set_c17_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2]
                n3_helm_apply_c1_residual_set_c17_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3]
                r1[n3_helm_apply_c1_residual_set_c17_mg_vel_c5] = pop!(r1_stack)
                __cse_429 = gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3]
                __cse_430 = gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3]
                __cse_431 = r1b[n3_helm_apply_c1_residual_set_c17_mg_vel_c5]
                w_helm_apply_c1_residual_set_c17_mg_vel_c5b = w_helm_apply_c1_residual_set_c17_mg_vel_c5b + (__cse_429 * ux_helm_apply_c1_residual_set_c17_mg_vel_c5 + __cse_430 * uy_helm_apply_c1_residual_set_c17_mg_vel_c5) * __cse_431
                __cse_432 = w_helm_apply_c1_residual_set_c17_mg_vel_c5 * __cse_431
                gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3] = gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3] + ux_helm_apply_c1_residual_set_c17_mg_vel_c5 * __cse_432
                ux_helm_apply_c1_residual_set_c17_mg_vel_c5b = ux_helm_apply_c1_residual_set_c17_mg_vel_c5b + __cse_429 * __cse_432
                gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3] = gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3] + uy_helm_apply_c1_residual_set_c17_mg_vel_c5 * __cse_432
                uy_helm_apply_c1_residual_set_c17_mg_vel_c5b = uy_helm_apply_c1_residual_set_c17_mg_vel_c5b + __cse_430 * __cse_432
                r1[n2_helm_apply_c1_residual_set_c17_mg_vel_c5] = pop!(r1_stack)
                __cse_433 = gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2]
                __cse_434 = gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2]
                __cse_435 = r1b[n2_helm_apply_c1_residual_set_c17_mg_vel_c5]
                w_helm_apply_c1_residual_set_c17_mg_vel_c5b = w_helm_apply_c1_residual_set_c17_mg_vel_c5b + (__cse_433 * ux_helm_apply_c1_residual_set_c17_mg_vel_c5 + __cse_434 * uy_helm_apply_c1_residual_set_c17_mg_vel_c5) * __cse_435
                __cse_436 = w_helm_apply_c1_residual_set_c17_mg_vel_c5 * __cse_435
                gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2] = gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2] + ux_helm_apply_c1_residual_set_c17_mg_vel_c5 * __cse_436
                ux_helm_apply_c1_residual_set_c17_mg_vel_c5b = ux_helm_apply_c1_residual_set_c17_mg_vel_c5b + __cse_433 * __cse_436
                gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2] = gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2] + uy_helm_apply_c1_residual_set_c17_mg_vel_c5 * __cse_436
                uy_helm_apply_c1_residual_set_c17_mg_vel_c5b = uy_helm_apply_c1_residual_set_c17_mg_vel_c5b + __cse_434 * __cse_436
                r1[n1_helm_apply_c1_residual_set_c17_mg_vel_c5] = pop!(r1_stack)
                __cse_437 = gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1]
                __cse_438 = gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1]
                __cse_439 = r1b[n1_helm_apply_c1_residual_set_c17_mg_vel_c5]
                w_helm_apply_c1_residual_set_c17_mg_vel_c5b = w_helm_apply_c1_residual_set_c17_mg_vel_c5b + (__cse_437 * ux_helm_apply_c1_residual_set_c17_mg_vel_c5 + __cse_438 * uy_helm_apply_c1_residual_set_c17_mg_vel_c5) * __cse_439
                __cse_440 = w_helm_apply_c1_residual_set_c17_mg_vel_c5 * __cse_439
                gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1] = gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1] + ux_helm_apply_c1_residual_set_c17_mg_vel_c5 * __cse_440
                ux_helm_apply_c1_residual_set_c17_mg_vel_c5b = ux_helm_apply_c1_residual_set_c17_mg_vel_c5b + __cse_437 * __cse_440
                gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1] = gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1] + uy_helm_apply_c1_residual_set_c17_mg_vel_c5 * __cse_440
                uy_helm_apply_c1_residual_set_c17_mg_vel_c5b = uy_helm_apply_c1_residual_set_c17_mg_vel_c5b + __cse_438 * __cse_440
                w_helm_apply_c1_residual_set_c17_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c17_mg_vel_c5_stack)
                __oldb_1 = w_helm_apply_c1_residual_set_c17_mg_vel_c5b
                w_helm_apply_c1_residual_set_c17_mg_vel_c5b = 0.0
                b_vb = b_vb + area1[c_helm_apply_c1_residual_set_c17_mg_vel_c5] * __oldb_1
                area1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5] = area1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5] + b_v * __oldb_1
                uy_helm_apply_c1_residual_set_c17_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c17_mg_vel_c5_stack)
                __oldb_1 = uy_helm_apply_c1_residual_set_c17_mg_vel_c5b
                uy_helm_apply_c1_residual_set_c17_mg_vel_c5b = 0.0
                __cse_441 = sx[n1_helm_apply_c1_residual_set_c17_mg_vel_c5]
                gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1] = gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1] + __cse_441 * __oldb_1
                sxb[n1_helm_apply_c1_residual_set_c17_mg_vel_c5] = sxb[n1_helm_apply_c1_residual_set_c17_mg_vel_c5] + __cse_438 * __oldb_1
                __cse_442 = sx[n2_helm_apply_c1_residual_set_c17_mg_vel_c5]
                gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2] = gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2] + __cse_442 * __oldb_1
                sxb[n2_helm_apply_c1_residual_set_c17_mg_vel_c5] = sxb[n2_helm_apply_c1_residual_set_c17_mg_vel_c5] + __cse_434 * __oldb_1
                __cse_443 = sx[n3_helm_apply_c1_residual_set_c17_mg_vel_c5]
                gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3] = gy1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3] + __cse_443 * __oldb_1
                sxb[n3_helm_apply_c1_residual_set_c17_mg_vel_c5] = sxb[n3_helm_apply_c1_residual_set_c17_mg_vel_c5] + __cse_430 * __oldb_1
                ux_helm_apply_c1_residual_set_c17_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c17_mg_vel_c5_stack)
                __oldb_1 = ux_helm_apply_c1_residual_set_c17_mg_vel_c5b
                ux_helm_apply_c1_residual_set_c17_mg_vel_c5b = 0.0
                gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1] = gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1] + __cse_441 * __oldb_1
                sxb[n1_helm_apply_c1_residual_set_c17_mg_vel_c5] = sxb[n1_helm_apply_c1_residual_set_c17_mg_vel_c5] + __cse_437 * __oldb_1
                gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2] = gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2] + __cse_442 * __oldb_1
                sxb[n2_helm_apply_c1_residual_set_c17_mg_vel_c5] = sxb[n2_helm_apply_c1_residual_set_c17_mg_vel_c5] + __cse_433 * __oldb_1
                gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3] = gx1b[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3] + __cse_443 * __oldb_1
                sxb[n3_helm_apply_c1_residual_set_c17_mg_vel_c5] = sxb[n3_helm_apply_c1_residual_set_c17_mg_vel_c5] + __cse_429 * __oldb_1
            end
            __inl_residual_set_17_13_mg_vel_c5 = pop!(tripcount_stack)
            for i_helm_apply_c1_residual_set_c17_mg_vel_c5 = __inl_residual_set_17_13_mg_vel_c5:-1:1
                r1[i_helm_apply_c1_residual_set_c17_mg_vel_c5] = pop!(r1_stack)
                __oldb_1 = r1b[i_helm_apply_c1_residual_set_c17_mg_vel_c5]
                r1b[i_helm_apply_c1_residual_set_c17_mg_vel_c5] = 0.0
                __cse_444 = m1[i_helm_apply_c1_residual_set_c17_mg_vel_c5]
                __cse_445 = sx[i_helm_apply_c1_residual_set_c17_mg_vel_c5]
                a_vb = a_vb + (__cse_444 * __cse_445) * __oldb_1
                m1b[i_helm_apply_c1_residual_set_c17_mg_vel_c5] = m1b[i_helm_apply_c1_residual_set_c17_mg_vel_c5] + (a_v * __cse_445) * __oldb_1
                sxb[i_helm_apply_c1_residual_set_c17_mg_vel_c5] = sxb[i_helm_apply_c1_residual_set_c17_mg_vel_c5] + (a_v * __cse_444) * __oldb_1
            end
            for sc3_mg_vel_c5 = nu2:-1:1
                rho1_cheb_sweep_c16_mg_vel_c5 = pop!(rho1_cheb_sweep_c16_mg_vel_c5_stack)
                rho_cheb_sweep_c16_mg_vel_c5 = pop!(rho_cheb_sweep_c16_mg_vel_c5_stack)
                ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack)
                ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
                uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack)
                uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
                w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack)
                w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
                __inl_cheb_sweep_16_17_mg_vel_c5 = 72
                __inl_cheb_sweep_16_18_mg_vel_c5 = 512
                __inl_cheb_sweep_16_19_mg_vel_c5 = 297
                for j_cheb_sweep_c16_mg_vel_c5 = cdeg:-1:2
                    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
                    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
                    w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
                    rho_cheb_sweep_c16_mg_vel_c5 = pop!(rho_cheb_sweep_c16_mg_vel_c5_stack)
                    __oldb_1 = rho_cheb_sweep_c16_mg_vel_c5b
                    rho_cheb_sweep_c16_mg_vel_c5b = 0.0
                    rho1_cheb_sweep_c16_mg_vel_c5b = rho1_cheb_sweep_c16_mg_vel_c5b + __oldb_1
                    __inl_cheb_sweep_16_19_mg_vel_c5 = pop!(tripcount_stack)
                    for i2_cheb_sweep_c16_mg_vel_c5 = __inl_cheb_sweep_16_19_mg_vel_c5:-1:1
                        sx[i2_cheb_sweep_c16_mg_vel_c5] = pop!(sx_stack)
                        e1b[i2_cheb_sweep_c16_mg_vel_c5] = e1b[i2_cheb_sweep_c16_mg_vel_c5] + sxb[i2_cheb_sweep_c16_mg_vel_c5]
                        e1[i2_cheb_sweep_c16_mg_vel_c5] = pop!(e1_stack)
                        __oldb_1 = e1b[i2_cheb_sweep_c16_mg_vel_c5]
                        e1b[i2_cheb_sweep_c16_mg_vel_c5] = 0.0
                        __cse_446 = e1[i2_cheb_sweep_c16_mg_vel_c5]
                        rho1_cheb_sweep_c16_mg_vel_c5b = rho1_cheb_sweep_c16_mg_vel_c5b + (rho_cheb_sweep_c16_mg_vel_c5 * __cse_446) * __oldb_1
                        rho_cheb_sweep_c16_mg_vel_c5b = rho_cheb_sweep_c16_mg_vel_c5b + (rho1_cheb_sweep_c16_mg_vel_c5 * __cse_446) * __oldb_1
                        e1b[i2_cheb_sweep_c16_mg_vel_c5] = e1b[i2_cheb_sweep_c16_mg_vel_c5] + (rho1_cheb_sweep_c16_mg_vel_c5 * rho_cheb_sweep_c16_mg_vel_c5) * __oldb_1
                        __cse_447 = r1[i2_cheb_sweep_c16_mg_vel_c5]
                        __cse_448 = dg1[i2_cheb_sweep_c16_mg_vel_c5]
                        __cse_449 = (1.0 / __cse_448) * __oldb_1
                        __cse_450 = __cse_447 * __cse_449
                        rho1_cheb_sweep_c16_mg_vel_c5b = rho1_cheb_sweep_c16_mg_vel_c5b + 2.0 * ((1.0 / delta_cheb_sweep_c16_mg_vel_c5) * __cse_450)
                        __cse_451 = 2.0rho1_cheb_sweep_c16_mg_vel_c5
                        delta_cheb_sweep_c16_mg_vel_c5b = delta_cheb_sweep_c16_mg_vel_c5b + -(__cse_451 / delta_cheb_sweep_c16_mg_vel_c5 ^ 2) * __cse_450
                        __cse_452 = __cse_451 / delta_cheb_sweep_c16_mg_vel_c5
                        r1b[i2_cheb_sweep_c16_mg_vel_c5] = r1b[i2_cheb_sweep_c16_mg_vel_c5] + __cse_452 * __cse_449
                        dg1b[i2_cheb_sweep_c16_mg_vel_c5] = dg1b[i2_cheb_sweep_c16_mg_vel_c5] + -((__cse_452 * __cse_447) / __cse_448 ^ 2) * __oldb_1
                    end
                    __inl_cheb_sweep_16_17_mg_vel_c5 = pop!(tripcount_stack)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = __inl_cheb_sweep_16_17_mg_vel_c5:-1:1
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = pop!(r1_stack)
                        r1b[v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = 0.0
                    end
                    __inl_cheb_sweep_16_19_mg_vel_c5 = pop!(tripcount_stack)
                    for i_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = __inl_cheb_sweep_16_19_mg_vel_c5:-1:1
                        r1[i_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = pop!(r1_stack)
                        __oldb_1 = r1b[i_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        r1b[i_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = 0.0
                        fxb[i_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = fxb[i_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + __oldb_1
                        r1b[i_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = r1b[i_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + -__oldb_1
                    end
                    __inl_cheb_sweep_16_18_mg_vel_c5 = pop!(tripcount_stack)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = __inl_cheb_sweep_16_18_mg_vel_c5:-1:1
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3]
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = pop!(r1_stack)
                        __cse_453 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3]
                        __cse_454 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3]
                        __cse_455 = r1b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b + (__cse_453 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 + __cse_454 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5) * __cse_455
                        __cse_456 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 * __cse_455
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 * __cse_456
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b + __cse_453 * __cse_456
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 * __cse_456
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b + __cse_454 * __cse_456
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = pop!(r1_stack)
                        __cse_457 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2]
                        __cse_458 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2]
                        __cse_459 = r1b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b + (__cse_457 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 + __cse_458 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5) * __cse_459
                        __cse_460 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 * __cse_459
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 * __cse_460
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b + __cse_457 * __cse_460
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 * __cse_460
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b + __cse_458 * __cse_460
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = pop!(r1_stack)
                        __cse_461 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1]
                        __cse_462 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1]
                        __cse_463 = r1b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b + (__cse_461 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 + __cse_462 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5) * __cse_463
                        __cse_464 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 * __cse_463
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 * __cse_464
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b + __cse_461 * __cse_464
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 * __cse_464
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b + __cse_462 * __cse_464
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
                        __oldb_1 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b = 0.0
                        b_vb = b_vb + area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] * __oldb_1
                        area1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = area1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + b_v * __oldb_1
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
                        __oldb_1 = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b = 0.0
                        __cse_465 = sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1] + __cse_465 * __oldb_1
                        sxb[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = sxb[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + __cse_462 * __oldb_1
                        __cse_466 = sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2] + __cse_466 * __oldb_1
                        sxb[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = sxb[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + __cse_458 * __oldb_1
                        __cse_467 = sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3] + __cse_467 * __oldb_1
                        sxb[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = sxb[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + __cse_454 * __oldb_1
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5_stack)
                        __oldb_1 = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5b = 0.0
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1] + __cse_465 * __oldb_1
                        sxb[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = sxb[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + __cse_461 * __oldb_1
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2] + __cse_466 * __oldb_1
                        sxb[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = sxb[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + __cse_457 * __oldb_1
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3] + __cse_467 * __oldb_1
                        sxb[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = sxb[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + __cse_453 * __oldb_1
                    end
                    __inl_cheb_sweep_16_19_mg_vel_c5 = pop!(tripcount_stack)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = __inl_cheb_sweep_16_19_mg_vel_c5:-1:1
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = pop!(r1_stack)
                        __oldb_1 = r1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        r1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = 0.0
                        __cse_468 = m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        __cse_469 = sx[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        a_vb = a_vb + (__cse_468 * __cse_469) * __oldb_1
                        m1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = m1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + (a_v * __cse_469) * __oldb_1
                        sxb[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = sxb[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + (a_v * __cse_468) * __oldb_1
                    end
                    rho1_cheb_sweep_c16_mg_vel_c5 = pop!(rho1_cheb_sweep_c16_mg_vel_c5_stack)
                    __oldb_1 = rho1_cheb_sweep_c16_mg_vel_c5b
                    rho1_cheb_sweep_c16_mg_vel_c5b = 0.0
                    __cse_470 = -(1.0 / (2.0sig_cheb_sweep_c16_mg_vel_c5 - rho_cheb_sweep_c16_mg_vel_c5) ^ 2) * __oldb_1
                    sig_cheb_sweep_c16_mg_vel_c5b = sig_cheb_sweep_c16_mg_vel_c5b + 2.0__cse_470
                    rho_cheb_sweep_c16_mg_vel_c5b = rho_cheb_sweep_c16_mg_vel_c5b + -__cse_470
                end
                __inl_cheb_sweep_16_19_mg_vel_c5 = pop!(tripcount_stack)
                for i_cheb_sweep_c16_mg_vel_c5 = __inl_cheb_sweep_16_19_mg_vel_c5:-1:1
                    sx[i_cheb_sweep_c16_mg_vel_c5] = pop!(sx_stack)
                    e1b[i_cheb_sweep_c16_mg_vel_c5] = e1b[i_cheb_sweep_c16_mg_vel_c5] + sxb[i_cheb_sweep_c16_mg_vel_c5]
                    e1[i_cheb_sweep_c16_mg_vel_c5] = pop!(e1_stack)
                    __oldb_1 = e1b[i_cheb_sweep_c16_mg_vel_c5]
                    e1b[i_cheb_sweep_c16_mg_vel_c5] = 0.0
                    __cse_471 = dg1[i_cheb_sweep_c16_mg_vel_c5]
                    __cse_472 = __cse_471 * theta_cheb_sweep_c16_mg_vel_c5
                    r1b[i_cheb_sweep_c16_mg_vel_c5] = r1b[i_cheb_sweep_c16_mg_vel_c5] + (1.0 / __cse_472) * __oldb_1
                    __cse_473 = -(r1[i_cheb_sweep_c16_mg_vel_c5] / __cse_472 ^ 2) * __oldb_1
                    dg1b[i_cheb_sweep_c16_mg_vel_c5] = dg1b[i_cheb_sweep_c16_mg_vel_c5] + theta_cheb_sweep_c16_mg_vel_c5 * __cse_473
                    theta_cheb_sweep_c16_mg_vel_c5b = theta_cheb_sweep_c16_mg_vel_c5b + __cse_471 * __cse_473
                end
                __inl_cheb_sweep_16_17_mg_vel_c5 = pop!(tripcount_stack)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = __inl_cheb_sweep_16_17_mg_vel_c5:-1:1
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = pop!(r1_stack)
                    r1b[v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = 0.0
                end
                __inl_cheb_sweep_16_19_mg_vel_c5 = pop!(tripcount_stack)
                for i_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = __inl_cheb_sweep_16_19_mg_vel_c5:-1:1
                    r1[i_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = pop!(r1_stack)
                    __oldb_1 = r1b[i_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    r1b[i_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = 0.0
                    fxb[i_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = fxb[i_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + __oldb_1
                    r1b[i_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = r1b[i_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + -__oldb_1
                end
                __inl_cheb_sweep_16_18_mg_vel_c5 = pop!(tripcount_stack)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = __inl_cheb_sweep_16_18_mg_vel_c5:-1:1
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3]
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = pop!(r1_stack)
                    __cse_474 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3]
                    __cse_475 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3]
                    __cse_476 = r1b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b + (__cse_474 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 + __cse_475 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5) * __cse_476
                    __cse_477 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 * __cse_476
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 * __cse_477
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b + __cse_474 * __cse_477
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 * __cse_477
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b + __cse_475 * __cse_477
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = pop!(r1_stack)
                    __cse_478 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2]
                    __cse_479 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2]
                    __cse_480 = r1b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b + (__cse_478 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 + __cse_479 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5) * __cse_480
                    __cse_481 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 * __cse_480
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 * __cse_481
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b + __cse_478 * __cse_481
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 * __cse_481
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b + __cse_479 * __cse_481
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = pop!(r1_stack)
                    __cse_482 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1]
                    __cse_483 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1]
                    __cse_484 = r1b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b + (__cse_482 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 + __cse_483 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5) * __cse_484
                    __cse_485 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 * __cse_484
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 * __cse_485
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b + __cse_482 * __cse_485
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 * __cse_485
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b + __cse_483 * __cse_485
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack)
                    __oldb_1 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b = 0.0
                    b_vb = b_vb + area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] * __oldb_1
                    area1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = area1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + b_v * __oldb_1
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack)
                    __oldb_1 = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b = 0.0
                    __cse_486 = sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1] + __cse_486 * __oldb_1
                    sxb[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = sxb[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + __cse_483 * __oldb_1
                    __cse_487 = sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2] + __cse_487 * __oldb_1
                    sxb[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = sxb[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + __cse_479 * __oldb_1
                    __cse_488 = sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3] + __cse_488 * __oldb_1
                    sxb[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = sxb[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + __cse_475 * __oldb_1
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5_stack)
                    __oldb_1 = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5b = 0.0
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1] + __cse_486 * __oldb_1
                    sxb[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = sxb[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + __cse_482 * __oldb_1
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2] + __cse_487 * __oldb_1
                    sxb[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = sxb[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + __cse_478 * __oldb_1
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3] + __cse_488 * __oldb_1
                    sxb[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = sxb[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + __cse_474 * __oldb_1
                end
                __inl_cheb_sweep_16_19_mg_vel_c5 = pop!(tripcount_stack)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = __inl_cheb_sweep_16_19_mg_vel_c5:-1:1
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = pop!(r1_stack)
                    __oldb_1 = r1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    r1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = 0.0
                    __cse_489 = m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    __cse_490 = sx[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    a_vb = a_vb + (__cse_489 * __cse_490) * __oldb_1
                    m1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = m1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + (a_v * __cse_490) * __oldb_1
                    sxb[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = sxb[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + (a_v * __cse_489) * __oldb_1
                end
                __oldb_0 = rho_cheb_sweep_c16_mg_vel_c5b
                rho_cheb_sweep_c16_mg_vel_c5b = 0.0
                sig_cheb_sweep_c16_mg_vel_c5b = sig_cheb_sweep_c16_mg_vel_c5b + -(1.0 / sig_cheb_sweep_c16_mg_vel_c5 ^ 2) * __oldb_0
                sig_cheb_sweep_c16_mg_vel_c5 = pop!(sig_cheb_sweep_c16_mg_vel_c5_stack)
                __oldb_1 = sig_cheb_sweep_c16_mg_vel_c5b
                sig_cheb_sweep_c16_mg_vel_c5b = 0.0
                theta_cheb_sweep_c16_mg_vel_c5b = theta_cheb_sweep_c16_mg_vel_c5b + (1.0 / delta_cheb_sweep_c16_mg_vel_c5) * __oldb_1
                delta_cheb_sweep_c16_mg_vel_c5b = delta_cheb_sweep_c16_mg_vel_c5b + -(theta_cheb_sweep_c16_mg_vel_c5 / delta_cheb_sweep_c16_mg_vel_c5 ^ 2) * __oldb_1
                delta_cheb_sweep_c16_mg_vel_c5 = pop!(delta_cheb_sweep_c16_mg_vel_c5_stack)
                __oldb_1 = delta_cheb_sweep_c16_mg_vel_c5b
                delta_cheb_sweep_c16_mg_vel_c5b = 0.0
                __cse_491 = 0.5__oldb_1
                __inl_cheb_sweep_16_3_mg_vel_c5b = __inl_cheb_sweep_16_3_mg_vel_c5b + __cse_491
                lmin_cheb_sweep_c16_mg_vel_c5b = lmin_cheb_sweep_c16_mg_vel_c5b + -__cse_491
                theta_cheb_sweep_c16_mg_vel_c5 = pop!(theta_cheb_sweep_c16_mg_vel_c5_stack)
                __oldb_1 = theta_cheb_sweep_c16_mg_vel_c5b
                theta_cheb_sweep_c16_mg_vel_c5b = 0.0
                __cse_492 = 0.5__oldb_1
                __inl_cheb_sweep_16_3_mg_vel_c5b = __inl_cheb_sweep_16_3_mg_vel_c5b + __cse_492
                lmin_cheb_sweep_c16_mg_vel_c5b = lmin_cheb_sweep_c16_mg_vel_c5b + __cse_492
                __oldb_0 = lmin_cheb_sweep_c16_mg_vel_c5b
                lmin_cheb_sweep_c16_mg_vel_c5b = 0.0
                __inl_cheb_sweep_16_3_mg_vel_c5b = __inl_cheb_sweep_16_3_mg_vel_c5b + (1.0 / cratio) * __oldb_0
                cratiob = cratiob + -(__inl_cheb_sweep_16_3_mg_vel_c5 / cratio ^ 2) * __oldb_0
                __inl_cheb_sweep_16_3_mg_vel_c5 = pop!(__inl_cheb_sweep_16_3_mg_vel_c5_stack)
                __oldb_1 = __inl_cheb_sweep_16_3_mg_vel_c5b
                __inl_cheb_sweep_16_3_mg_vel_c5b = 0.0
                lmaxb[2] = lmaxb[2] + __oldb_1
            end
            __inl_add_to_15_3_mg_vel_c5 = pop!(tripcount_stack)
            for i_add_to_c15_mg_vel_c5 = __inl_add_to_15_3_mg_vel_c5:-1:1
                sx[i_add_to_c15_mg_vel_c5] = pop!(sx_stack)
                e1b[i_add_to_c15_mg_vel_c5] = e1b[i_add_to_c15_mg_vel_c5] + sxb[i_add_to_c15_mg_vel_c5]
            end
            __inl_zero_at_14_3_mg_vel_c5 = pop!(tripcount_stack)
            for k_zero_at_c14_mg_vel_c5 = __inl_zero_at_14_3_mg_vel_c5:-1:1
                v_zero_at_c14_mg_vel_c5 = lv1[k_zero_at_c14_mg_vel_c5]
                e1[v_zero_at_c14_mg_vel_c5] = pop!(e1_stack)
                e1b[v_zero_at_c14_mg_vel_c5] = 0.0
            end
            __inl_prolong_set_13_3_mg_vel_c5 = pop!(tripcount_stack)
            for i_prolong_set_c13_mg_vel_c5 = __inl_prolong_set_13_3_mg_vel_c5:-1:1
                p1_prolong_set_c13_mg_vel_c5 = par1[i_prolong_set_c13_mg_vel_c5, 1]
                p2_prolong_set_c13_mg_vel_c5 = par1[i_prolong_set_c13_mg_vel_c5, 2]
                e1[i_prolong_set_c13_mg_vel_c5] = pop!(e1_stack)
                __oldb_1 = e1b[i_prolong_set_c13_mg_vel_c5]
                e1b[i_prolong_set_c13_mg_vel_c5] = 0.0
                __cse_493 = 0.5__oldb_1
                u0b[p1_prolong_set_c13_mg_vel_c5] = u0b[p1_prolong_set_c13_mg_vel_c5] + __cse_493
                u0b[p2_prolong_set_c13_mg_vel_c5] = u0b[p2_prolong_set_c13_mg_vel_c5] + __cse_493
            end
            for sb2_mg_vel_c5 = ncs:-1:1
                rho1_cheb_sweep_c12_mg_vel_c5 = pop!(rho1_cheb_sweep_c12_mg_vel_c5_stack)
                rho_cheb_sweep_c12_mg_vel_c5 = pop!(rho_cheb_sweep_c12_mg_vel_c5_stack)
                ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack)
                ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
                uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack)
                uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
                w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack)
                w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
                __inl_cheb_sweep_12_17_mg_vel_c5 = 36
                __inl_cheb_sweep_12_18_mg_vel_c5 = 128
                __inl_cheb_sweep_12_19_mg_vel_c5 = 85
                for j_cheb_sweep_c12_mg_vel_c5 = cdeg0:-1:2
                    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
                    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
                    w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
                    rho_cheb_sweep_c12_mg_vel_c5 = pop!(rho_cheb_sweep_c12_mg_vel_c5_stack)
                    __oldb_1 = rho_cheb_sweep_c12_mg_vel_c5b
                    rho_cheb_sweep_c12_mg_vel_c5b = 0.0
                    rho1_cheb_sweep_c12_mg_vel_c5b = rho1_cheb_sweep_c12_mg_vel_c5b + __oldb_1
                    __inl_cheb_sweep_12_19_mg_vel_c5 = pop!(tripcount_stack)
                    for i2_cheb_sweep_c12_mg_vel_c5 = __inl_cheb_sweep_12_19_mg_vel_c5:-1:1
                        u0[i2_cheb_sweep_c12_mg_vel_c5] = pop!(u0_stack)
                        e0b[i2_cheb_sweep_c12_mg_vel_c5] = e0b[i2_cheb_sweep_c12_mg_vel_c5] + u0b[i2_cheb_sweep_c12_mg_vel_c5]
                        e0[i2_cheb_sweep_c12_mg_vel_c5] = pop!(e0_stack)
                        __oldb_1 = e0b[i2_cheb_sweep_c12_mg_vel_c5]
                        e0b[i2_cheb_sweep_c12_mg_vel_c5] = 0.0
                        __cse_494 = e0[i2_cheb_sweep_c12_mg_vel_c5]
                        rho1_cheb_sweep_c12_mg_vel_c5b = rho1_cheb_sweep_c12_mg_vel_c5b + (rho_cheb_sweep_c12_mg_vel_c5 * __cse_494) * __oldb_1
                        rho_cheb_sweep_c12_mg_vel_c5b = rho_cheb_sweep_c12_mg_vel_c5b + (rho1_cheb_sweep_c12_mg_vel_c5 * __cse_494) * __oldb_1
                        e0b[i2_cheb_sweep_c12_mg_vel_c5] = e0b[i2_cheb_sweep_c12_mg_vel_c5] + (rho1_cheb_sweep_c12_mg_vel_c5 * rho_cheb_sweep_c12_mg_vel_c5) * __oldb_1
                        __cse_495 = r0[i2_cheb_sweep_c12_mg_vel_c5]
                        __cse_496 = dg0[i2_cheb_sweep_c12_mg_vel_c5]
                        __cse_497 = (1.0 / __cse_496) * __oldb_1
                        __cse_498 = __cse_495 * __cse_497
                        rho1_cheb_sweep_c12_mg_vel_c5b = rho1_cheb_sweep_c12_mg_vel_c5b + 2.0 * ((1.0 / delta_cheb_sweep_c12_mg_vel_c5) * __cse_498)
                        __cse_499 = 2.0rho1_cheb_sweep_c12_mg_vel_c5
                        delta_cheb_sweep_c12_mg_vel_c5b = delta_cheb_sweep_c12_mg_vel_c5b + -(__cse_499 / delta_cheb_sweep_c12_mg_vel_c5 ^ 2) * __cse_498
                        __cse_500 = __cse_499 / delta_cheb_sweep_c12_mg_vel_c5
                        r0b[i2_cheb_sweep_c12_mg_vel_c5] = r0b[i2_cheb_sweep_c12_mg_vel_c5] + __cse_500 * __cse_497
                        dg0b[i2_cheb_sweep_c12_mg_vel_c5] = dg0b[i2_cheb_sweep_c12_mg_vel_c5] + -((__cse_500 * __cse_495) / __cse_496 ^ 2) * __oldb_1
                    end
                    __inl_cheb_sweep_12_17_mg_vel_c5 = pop!(tripcount_stack)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = __inl_cheb_sweep_12_17_mg_vel_c5:-1:1
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = lv0[k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = pop!(r0_stack)
                        r0b[v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = 0.0
                    end
                    __inl_cheb_sweep_12_19_mg_vel_c5 = pop!(tripcount_stack)
                    for i_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = __inl_cheb_sweep_12_19_mg_vel_c5:-1:1
                        r0[i_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = pop!(r0_stack)
                        __oldb_1 = r0b[i_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        r0b[i_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = 0.0
                        f0b[i_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = f0b[i_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + __oldb_1
                        r0b[i_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = r0b[i_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + -__oldb_1
                    end
                    __inl_cheb_sweep_12_18_mg_vel_c5 = pop!(tripcount_stack)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = __inl_cheb_sweep_12_18_mg_vel_c5:-1:1
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3]
                        r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = pop!(r0_stack)
                        __cse_501 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3]
                        __cse_502 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3]
                        __cse_503 = r0b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b + (__cse_501 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 + __cse_502 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5) * __cse_503
                        __cse_504 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 * __cse_503
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 * __cse_504
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b + __cse_501 * __cse_504
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 * __cse_504
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b + __cse_502 * __cse_504
                        r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = pop!(r0_stack)
                        __cse_505 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2]
                        __cse_506 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2]
                        __cse_507 = r0b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b + (__cse_505 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 + __cse_506 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5) * __cse_507
                        __cse_508 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 * __cse_507
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 * __cse_508
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b + __cse_505 * __cse_508
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 * __cse_508
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b + __cse_506 * __cse_508
                        r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = pop!(r0_stack)
                        __cse_509 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1]
                        __cse_510 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1]
                        __cse_511 = r0b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b + (__cse_509 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 + __cse_510 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5) * __cse_511
                        __cse_512 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 * __cse_511
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 * __cse_512
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b + __cse_509 * __cse_512
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 * __cse_512
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b + __cse_510 * __cse_512
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
                        __oldb_1 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b = 0.0
                        b_vb = b_vb + area0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] * __oldb_1
                        area0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = area0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + b_v * __oldb_1
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
                        __oldb_1 = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b = 0.0
                        __cse_513 = u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1] + __cse_513 * __oldb_1
                        u0b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = u0b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + __cse_510 * __oldb_1
                        __cse_514 = u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2] + __cse_514 * __oldb_1
                        u0b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = u0b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + __cse_506 * __oldb_1
                        __cse_515 = u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3] = gy0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3] + __cse_515 * __oldb_1
                        u0b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = u0b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + __cse_502 * __oldb_1
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5_stack)
                        __oldb_1 = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5b = 0.0
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1] + __cse_513 * __oldb_1
                        u0b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = u0b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + __cse_509 * __oldb_1
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2] + __cse_514 * __oldb_1
                        u0b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = u0b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + __cse_505 * __oldb_1
                        gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3] = gx0b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3] + __cse_515 * __oldb_1
                        u0b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = u0b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + __cse_501 * __oldb_1
                    end
                    __inl_cheb_sweep_12_19_mg_vel_c5 = pop!(tripcount_stack)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = __inl_cheb_sweep_12_19_mg_vel_c5:-1:1
                        r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = pop!(r0_stack)
                        __oldb_1 = r0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        r0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = 0.0
                        __cse_516 = m0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        __cse_517 = u0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        a_vb = a_vb + (__cse_516 * __cse_517) * __oldb_1
                        m0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = m0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + (a_v * __cse_517) * __oldb_1
                        u0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = u0b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + (a_v * __cse_516) * __oldb_1
                    end
                    rho1_cheb_sweep_c12_mg_vel_c5 = pop!(rho1_cheb_sweep_c12_mg_vel_c5_stack)
                    __oldb_1 = rho1_cheb_sweep_c12_mg_vel_c5b
                    rho1_cheb_sweep_c12_mg_vel_c5b = 0.0
                    __cse_518 = -(1.0 / (2.0sig_cheb_sweep_c12_mg_vel_c5 - rho_cheb_sweep_c12_mg_vel_c5) ^ 2) * __oldb_1
                    sig_cheb_sweep_c12_mg_vel_c5b = sig_cheb_sweep_c12_mg_vel_c5b + 2.0__cse_518
                    rho_cheb_sweep_c12_mg_vel_c5b = rho_cheb_sweep_c12_mg_vel_c5b + -__cse_518
                end
                __inl_cheb_sweep_12_19_mg_vel_c5 = pop!(tripcount_stack)
                for i_cheb_sweep_c12_mg_vel_c5 = __inl_cheb_sweep_12_19_mg_vel_c5:-1:1
                    u0[i_cheb_sweep_c12_mg_vel_c5] = pop!(u0_stack)
                    e0b[i_cheb_sweep_c12_mg_vel_c5] = e0b[i_cheb_sweep_c12_mg_vel_c5] + u0b[i_cheb_sweep_c12_mg_vel_c5]
                    e0[i_cheb_sweep_c12_mg_vel_c5] = pop!(e0_stack)
                    __oldb_1 = e0b[i_cheb_sweep_c12_mg_vel_c5]
                    e0b[i_cheb_sweep_c12_mg_vel_c5] = 0.0
                    __cse_519 = dg0[i_cheb_sweep_c12_mg_vel_c5]
                    __cse_520 = __cse_519 * theta_cheb_sweep_c12_mg_vel_c5
                    r0b[i_cheb_sweep_c12_mg_vel_c5] = r0b[i_cheb_sweep_c12_mg_vel_c5] + (1.0 / __cse_520) * __oldb_1
                    __cse_521 = -(r0[i_cheb_sweep_c12_mg_vel_c5] / __cse_520 ^ 2) * __oldb_1
                    dg0b[i_cheb_sweep_c12_mg_vel_c5] = dg0b[i_cheb_sweep_c12_mg_vel_c5] + theta_cheb_sweep_c12_mg_vel_c5 * __cse_521
                    theta_cheb_sweep_c12_mg_vel_c5b = theta_cheb_sweep_c12_mg_vel_c5b + __cse_519 * __cse_521
                end
                __inl_cheb_sweep_12_17_mg_vel_c5 = pop!(tripcount_stack)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = __inl_cheb_sweep_12_17_mg_vel_c5:-1:1
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = lv0[k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = pop!(r0_stack)
                    r0b[v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = 0.0
                end
                __inl_cheb_sweep_12_19_mg_vel_c5 = pop!(tripcount_stack)
                for i_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = __inl_cheb_sweep_12_19_mg_vel_c5:-1:1
                    r0[i_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = pop!(r0_stack)
                    __oldb_1 = r0b[i_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    r0b[i_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = 0.0
                    f0b[i_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = f0b[i_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + __oldb_1
                    r0b[i_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = r0b[i_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + -__oldb_1
                end
                __inl_cheb_sweep_12_18_mg_vel_c5 = pop!(tripcount_stack)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = __inl_cheb_sweep_12_18_mg_vel_c5:-1:1
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3]
                    r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = pop!(r0_stack)
                    __cse_522 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3]
                    __cse_523 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3]
                    __cse_524 = r0b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b + (__cse_522 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 + __cse_523 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5) * __cse_524
                    __cse_525 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 * __cse_524
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 * __cse_525
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b + __cse_522 * __cse_525
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 * __cse_525
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b + __cse_523 * __cse_525
                    r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = pop!(r0_stack)
                    __cse_526 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2]
                    __cse_527 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2]
                    __cse_528 = r0b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b + (__cse_526 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 + __cse_527 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5) * __cse_528
                    __cse_529 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 * __cse_528
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 * __cse_529
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b + __cse_526 * __cse_529
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 * __cse_529
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b + __cse_527 * __cse_529
                    r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = pop!(r0_stack)
                    __cse_530 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1]
                    __cse_531 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1]
                    __cse_532 = r0b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b + (__cse_530 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 + __cse_531 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5) * __cse_532
                    __cse_533 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 * __cse_532
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 * __cse_533
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b + __cse_530 * __cse_533
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 * __cse_533
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b + __cse_531 * __cse_533
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack)
                    __oldb_1 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b = 0.0
                    b_vb = b_vb + area0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] * __oldb_1
                    area0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = area0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + b_v * __oldb_1
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack)
                    __oldb_1 = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b = 0.0
                    __cse_534 = u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1] + __cse_534 * __oldb_1
                    u0b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = u0b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + __cse_531 * __oldb_1
                    __cse_535 = u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2] + __cse_535 * __oldb_1
                    u0b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = u0b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + __cse_527 * __oldb_1
                    __cse_536 = u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3] = gy0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3] + __cse_536 * __oldb_1
                    u0b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = u0b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + __cse_523 * __oldb_1
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5_stack)
                    __oldb_1 = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5b = 0.0
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1] + __cse_534 * __oldb_1
                    u0b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = u0b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + __cse_530 * __oldb_1
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2] + __cse_535 * __oldb_1
                    u0b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = u0b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + __cse_526 * __oldb_1
                    gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3] = gx0b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3] + __cse_536 * __oldb_1
                    u0b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = u0b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + __cse_522 * __oldb_1
                end
                __inl_cheb_sweep_12_19_mg_vel_c5 = pop!(tripcount_stack)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = __inl_cheb_sweep_12_19_mg_vel_c5:-1:1
                    r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = pop!(r0_stack)
                    __oldb_1 = r0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    r0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = 0.0
                    __cse_537 = m0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    __cse_538 = u0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    a_vb = a_vb + (__cse_537 * __cse_538) * __oldb_1
                    m0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = m0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + (a_v * __cse_538) * __oldb_1
                    u0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = u0b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + (a_v * __cse_537) * __oldb_1
                end
                __oldb_0 = rho_cheb_sweep_c12_mg_vel_c5b
                rho_cheb_sweep_c12_mg_vel_c5b = 0.0
                sig_cheb_sweep_c12_mg_vel_c5b = sig_cheb_sweep_c12_mg_vel_c5b + -(1.0 / sig_cheb_sweep_c12_mg_vel_c5 ^ 2) * __oldb_0
                sig_cheb_sweep_c12_mg_vel_c5 = pop!(sig_cheb_sweep_c12_mg_vel_c5_stack)
                __oldb_1 = sig_cheb_sweep_c12_mg_vel_c5b
                sig_cheb_sweep_c12_mg_vel_c5b = 0.0
                theta_cheb_sweep_c12_mg_vel_c5b = theta_cheb_sweep_c12_mg_vel_c5b + (1.0 / delta_cheb_sweep_c12_mg_vel_c5) * __oldb_1
                delta_cheb_sweep_c12_mg_vel_c5b = delta_cheb_sweep_c12_mg_vel_c5b + -(theta_cheb_sweep_c12_mg_vel_c5 / delta_cheb_sweep_c12_mg_vel_c5 ^ 2) * __oldb_1
                delta_cheb_sweep_c12_mg_vel_c5 = pop!(delta_cheb_sweep_c12_mg_vel_c5_stack)
                __oldb_1 = delta_cheb_sweep_c12_mg_vel_c5b
                delta_cheb_sweep_c12_mg_vel_c5b = 0.0
                __cse_539 = 0.5__oldb_1
                __inl_cheb_sweep_12_3_mg_vel_c5b = __inl_cheb_sweep_12_3_mg_vel_c5b + __cse_539
                lmin_cheb_sweep_c12_mg_vel_c5b = lmin_cheb_sweep_c12_mg_vel_c5b + -__cse_539
                theta_cheb_sweep_c12_mg_vel_c5 = pop!(theta_cheb_sweep_c12_mg_vel_c5_stack)
                __oldb_1 = theta_cheb_sweep_c12_mg_vel_c5b
                theta_cheb_sweep_c12_mg_vel_c5b = 0.0
                __cse_540 = 0.5__oldb_1
                __inl_cheb_sweep_12_3_mg_vel_c5b = __inl_cheb_sweep_12_3_mg_vel_c5b + __cse_540
                lmin_cheb_sweep_c12_mg_vel_c5b = lmin_cheb_sweep_c12_mg_vel_c5b + __cse_540
                __oldb_0 = lmin_cheb_sweep_c12_mg_vel_c5b
                lmin_cheb_sweep_c12_mg_vel_c5b = 0.0
                __inl_cheb_sweep_12_3_mg_vel_c5b = __inl_cheb_sweep_12_3_mg_vel_c5b + (1.0 / cratio0) * __oldb_0
                cratio0b = cratio0b + -(__inl_cheb_sweep_12_3_mg_vel_c5 / cratio0 ^ 2) * __oldb_0
                __inl_cheb_sweep_12_3_mg_vel_c5 = pop!(__inl_cheb_sweep_12_3_mg_vel_c5_stack)
                __oldb_1 = __inl_cheb_sweep_12_3_mg_vel_c5b
                __inl_cheb_sweep_12_3_mg_vel_c5b = 0.0
                lmaxb[1] = lmaxb[1] + __oldb_1
            end
            __inl_fill_zero_11_2_mg_vel_c5 = pop!(tripcount_stack)
            for i_fill_zero_c11_mg_vel_c5 = __inl_fill_zero_11_2_mg_vel_c5:-1:1
                u0[i_fill_zero_c11_mg_vel_c5] = pop!(u0_stack)
                u0b[i_fill_zero_c11_mg_vel_c5] = 0.0
            end
            __inl_zero_at_10_3_mg_vel_c5 = pop!(tripcount_stack)
            for k_zero_at_c10_mg_vel_c5 = __inl_zero_at_10_3_mg_vel_c5:-1:1
                v_zero_at_c10_mg_vel_c5 = lv0[k_zero_at_c10_mg_vel_c5]
                f0b[v_zero_at_c10_mg_vel_c5] = 0.0
            end
            __inl_restrict_to_9_3_mg_vel_c5 = pop!(tripcount_stack)
            for i_restrict_to_c9_mg_vel_c5 = __inl_restrict_to_9_3_mg_vel_c5:-1:1
                p1_restrict_to_c9_mg_vel_c5 = par1[i_restrict_to_c9_mg_vel_c5, 1]
                p2_restrict_to_c9_mg_vel_c5 = par1[i_restrict_to_c9_mg_vel_c5, 2]
                h_restrict_to_c9_mg_vel_c5b = h_restrict_to_c9_mg_vel_c5b + f0b[p2_restrict_to_c9_mg_vel_c5]
                h_restrict_to_c9_mg_vel_c5b = h_restrict_to_c9_mg_vel_c5b + f0b[p1_restrict_to_c9_mg_vel_c5]
                __oldb_0 = h_restrict_to_c9_mg_vel_c5b
                h_restrict_to_c9_mg_vel_c5b = 0.0
                r1b[i_restrict_to_c9_mg_vel_c5] = r1b[i_restrict_to_c9_mg_vel_c5] + 0.5__oldb_0
            end
            __inl_restrict_to_9_4_mg_vel_c5 = pop!(tripcount_stack)
            for j_restrict_to_c9_mg_vel_c5 = __inl_restrict_to_9_4_mg_vel_c5:-1:1
                f0b[j_restrict_to_c9_mg_vel_c5] = 0.0
            end
            __inl_residual_set_8_11_mg_vel_c5 = pop!(tripcount_stack)
            for k_zero_at_c2_residual_set_c8_mg_vel_c5 = __inl_residual_set_8_11_mg_vel_c5:-1:1
                v_zero_at_c2_residual_set_c8_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c8_mg_vel_c5]
                r1[v_zero_at_c2_residual_set_c8_mg_vel_c5] = pop!(r1_stack)
                r1b[v_zero_at_c2_residual_set_c8_mg_vel_c5] = 0.0
            end
            __inl_residual_set_8_13_mg_vel_c5 = pop!(tripcount_stack)
            for i_residual_set_c8_mg_vel_c5 = __inl_residual_set_8_13_mg_vel_c5:-1:1
                r1[i_residual_set_c8_mg_vel_c5] = pop!(r1_stack)
                __oldb_1 = r1b[i_residual_set_c8_mg_vel_c5]
                r1b[i_residual_set_c8_mg_vel_c5] = 0.0
                fxb[i_residual_set_c8_mg_vel_c5] = fxb[i_residual_set_c8_mg_vel_c5] + __oldb_1
                r1b[i_residual_set_c8_mg_vel_c5] = r1b[i_residual_set_c8_mg_vel_c5] + -__oldb_1
            end
            __inl_residual_set_8_12_mg_vel_c5 = pop!(tripcount_stack)
            for c_helm_apply_c1_residual_set_c8_mg_vel_c5 = __inl_residual_set_8_12_mg_vel_c5:-1:1
                n1_helm_apply_c1_residual_set_c8_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1]
                n2_helm_apply_c1_residual_set_c8_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2]
                n3_helm_apply_c1_residual_set_c8_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3]
                r1[n3_helm_apply_c1_residual_set_c8_mg_vel_c5] = pop!(r1_stack)
                __cse_541 = gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3]
                __cse_542 = gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3]
                __cse_543 = r1b[n3_helm_apply_c1_residual_set_c8_mg_vel_c5]
                w_helm_apply_c1_residual_set_c8_mg_vel_c5b = w_helm_apply_c1_residual_set_c8_mg_vel_c5b + (__cse_541 * ux_helm_apply_c1_residual_set_c8_mg_vel_c5 + __cse_542 * uy_helm_apply_c1_residual_set_c8_mg_vel_c5) * __cse_543
                __cse_544 = w_helm_apply_c1_residual_set_c8_mg_vel_c5 * __cse_543
                gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3] = gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3] + ux_helm_apply_c1_residual_set_c8_mg_vel_c5 * __cse_544
                ux_helm_apply_c1_residual_set_c8_mg_vel_c5b = ux_helm_apply_c1_residual_set_c8_mg_vel_c5b + __cse_541 * __cse_544
                gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3] = gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3] + uy_helm_apply_c1_residual_set_c8_mg_vel_c5 * __cse_544
                uy_helm_apply_c1_residual_set_c8_mg_vel_c5b = uy_helm_apply_c1_residual_set_c8_mg_vel_c5b + __cse_542 * __cse_544
                r1[n2_helm_apply_c1_residual_set_c8_mg_vel_c5] = pop!(r1_stack)
                __cse_545 = gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2]
                __cse_546 = gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2]
                __cse_547 = r1b[n2_helm_apply_c1_residual_set_c8_mg_vel_c5]
                w_helm_apply_c1_residual_set_c8_mg_vel_c5b = w_helm_apply_c1_residual_set_c8_mg_vel_c5b + (__cse_545 * ux_helm_apply_c1_residual_set_c8_mg_vel_c5 + __cse_546 * uy_helm_apply_c1_residual_set_c8_mg_vel_c5) * __cse_547
                __cse_548 = w_helm_apply_c1_residual_set_c8_mg_vel_c5 * __cse_547
                gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2] = gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2] + ux_helm_apply_c1_residual_set_c8_mg_vel_c5 * __cse_548
                ux_helm_apply_c1_residual_set_c8_mg_vel_c5b = ux_helm_apply_c1_residual_set_c8_mg_vel_c5b + __cse_545 * __cse_548
                gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2] = gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2] + uy_helm_apply_c1_residual_set_c8_mg_vel_c5 * __cse_548
                uy_helm_apply_c1_residual_set_c8_mg_vel_c5b = uy_helm_apply_c1_residual_set_c8_mg_vel_c5b + __cse_546 * __cse_548
                r1[n1_helm_apply_c1_residual_set_c8_mg_vel_c5] = pop!(r1_stack)
                __cse_549 = gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1]
                __cse_550 = gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1]
                __cse_551 = r1b[n1_helm_apply_c1_residual_set_c8_mg_vel_c5]
                w_helm_apply_c1_residual_set_c8_mg_vel_c5b = w_helm_apply_c1_residual_set_c8_mg_vel_c5b + (__cse_549 * ux_helm_apply_c1_residual_set_c8_mg_vel_c5 + __cse_550 * uy_helm_apply_c1_residual_set_c8_mg_vel_c5) * __cse_551
                __cse_552 = w_helm_apply_c1_residual_set_c8_mg_vel_c5 * __cse_551
                gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1] = gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1] + ux_helm_apply_c1_residual_set_c8_mg_vel_c5 * __cse_552
                ux_helm_apply_c1_residual_set_c8_mg_vel_c5b = ux_helm_apply_c1_residual_set_c8_mg_vel_c5b + __cse_549 * __cse_552
                gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1] = gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1] + uy_helm_apply_c1_residual_set_c8_mg_vel_c5 * __cse_552
                uy_helm_apply_c1_residual_set_c8_mg_vel_c5b = uy_helm_apply_c1_residual_set_c8_mg_vel_c5b + __cse_550 * __cse_552
                w_helm_apply_c1_residual_set_c8_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c8_mg_vel_c5_stack)
                __oldb_1 = w_helm_apply_c1_residual_set_c8_mg_vel_c5b
                w_helm_apply_c1_residual_set_c8_mg_vel_c5b = 0.0
                b_vb = b_vb + area1[c_helm_apply_c1_residual_set_c8_mg_vel_c5] * __oldb_1
                area1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5] = area1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5] + b_v * __oldb_1
                uy_helm_apply_c1_residual_set_c8_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c8_mg_vel_c5_stack)
                __oldb_1 = uy_helm_apply_c1_residual_set_c8_mg_vel_c5b
                uy_helm_apply_c1_residual_set_c8_mg_vel_c5b = 0.0
                __cse_553 = sx[n1_helm_apply_c1_residual_set_c8_mg_vel_c5]
                gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1] = gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1] + __cse_553 * __oldb_1
                sxb[n1_helm_apply_c1_residual_set_c8_mg_vel_c5] = sxb[n1_helm_apply_c1_residual_set_c8_mg_vel_c5] + __cse_550 * __oldb_1
                __cse_554 = sx[n2_helm_apply_c1_residual_set_c8_mg_vel_c5]
                gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2] = gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2] + __cse_554 * __oldb_1
                sxb[n2_helm_apply_c1_residual_set_c8_mg_vel_c5] = sxb[n2_helm_apply_c1_residual_set_c8_mg_vel_c5] + __cse_546 * __oldb_1
                __cse_555 = sx[n3_helm_apply_c1_residual_set_c8_mg_vel_c5]
                gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3] = gy1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3] + __cse_555 * __oldb_1
                sxb[n3_helm_apply_c1_residual_set_c8_mg_vel_c5] = sxb[n3_helm_apply_c1_residual_set_c8_mg_vel_c5] + __cse_542 * __oldb_1
                ux_helm_apply_c1_residual_set_c8_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c8_mg_vel_c5_stack)
                __oldb_1 = ux_helm_apply_c1_residual_set_c8_mg_vel_c5b
                ux_helm_apply_c1_residual_set_c8_mg_vel_c5b = 0.0
                gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1] = gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1] + __cse_553 * __oldb_1
                sxb[n1_helm_apply_c1_residual_set_c8_mg_vel_c5] = sxb[n1_helm_apply_c1_residual_set_c8_mg_vel_c5] + __cse_549 * __oldb_1
                gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2] = gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2] + __cse_554 * __oldb_1
                sxb[n2_helm_apply_c1_residual_set_c8_mg_vel_c5] = sxb[n2_helm_apply_c1_residual_set_c8_mg_vel_c5] + __cse_545 * __oldb_1
                gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3] = gx1b[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3] + __cse_555 * __oldb_1
                sxb[n3_helm_apply_c1_residual_set_c8_mg_vel_c5] = sxb[n3_helm_apply_c1_residual_set_c8_mg_vel_c5] + __cse_541 * __oldb_1
            end
            __inl_residual_set_8_13_mg_vel_c5 = pop!(tripcount_stack)
            for i_helm_apply_c1_residual_set_c8_mg_vel_c5 = __inl_residual_set_8_13_mg_vel_c5:-1:1
                r1[i_helm_apply_c1_residual_set_c8_mg_vel_c5] = pop!(r1_stack)
                __oldb_1 = r1b[i_helm_apply_c1_residual_set_c8_mg_vel_c5]
                r1b[i_helm_apply_c1_residual_set_c8_mg_vel_c5] = 0.0
                __cse_556 = m1[i_helm_apply_c1_residual_set_c8_mg_vel_c5]
                __cse_557 = sx[i_helm_apply_c1_residual_set_c8_mg_vel_c5]
                a_vb = a_vb + (__cse_556 * __cse_557) * __oldb_1
                m1b[i_helm_apply_c1_residual_set_c8_mg_vel_c5] = m1b[i_helm_apply_c1_residual_set_c8_mg_vel_c5] + (a_v * __cse_557) * __oldb_1
                sxb[i_helm_apply_c1_residual_set_c8_mg_vel_c5] = sxb[i_helm_apply_c1_residual_set_c8_mg_vel_c5] + (a_v * __cse_556) * __oldb_1
            end
            for sa1_mg_vel_c5 = nu1:-1:1
                rho1_cheb_sweep_c7_mg_vel_c5 = pop!(rho1_cheb_sweep_c7_mg_vel_c5_stack)
                rho_cheb_sweep_c7_mg_vel_c5 = pop!(rho_cheb_sweep_c7_mg_vel_c5_stack)
                ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack)
                ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
                uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack)
                uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
                w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack)
                w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
                __inl_cheb_sweep_7_17_mg_vel_c5 = 72
                __inl_cheb_sweep_7_18_mg_vel_c5 = 512
                __inl_cheb_sweep_7_19_mg_vel_c5 = 297
                for j_cheb_sweep_c7_mg_vel_c5 = cdeg:-1:2
                    ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
                    uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
                    w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
                    rho_cheb_sweep_c7_mg_vel_c5 = pop!(rho_cheb_sweep_c7_mg_vel_c5_stack)
                    __oldb_1 = rho_cheb_sweep_c7_mg_vel_c5b
                    rho_cheb_sweep_c7_mg_vel_c5b = 0.0
                    rho1_cheb_sweep_c7_mg_vel_c5b = rho1_cheb_sweep_c7_mg_vel_c5b + __oldb_1
                    __inl_cheb_sweep_7_19_mg_vel_c5 = pop!(tripcount_stack)
                    for i2_cheb_sweep_c7_mg_vel_c5 = __inl_cheb_sweep_7_19_mg_vel_c5:-1:1
                        sx[i2_cheb_sweep_c7_mg_vel_c5] = pop!(sx_stack)
                        e1b[i2_cheb_sweep_c7_mg_vel_c5] = e1b[i2_cheb_sweep_c7_mg_vel_c5] + sxb[i2_cheb_sweep_c7_mg_vel_c5]
                        e1[i2_cheb_sweep_c7_mg_vel_c5] = pop!(e1_stack)
                        __oldb_1 = e1b[i2_cheb_sweep_c7_mg_vel_c5]
                        e1b[i2_cheb_sweep_c7_mg_vel_c5] = 0.0
                        __cse_558 = e1[i2_cheb_sweep_c7_mg_vel_c5]
                        rho1_cheb_sweep_c7_mg_vel_c5b = rho1_cheb_sweep_c7_mg_vel_c5b + (rho_cheb_sweep_c7_mg_vel_c5 * __cse_558) * __oldb_1
                        rho_cheb_sweep_c7_mg_vel_c5b = rho_cheb_sweep_c7_mg_vel_c5b + (rho1_cheb_sweep_c7_mg_vel_c5 * __cse_558) * __oldb_1
                        e1b[i2_cheb_sweep_c7_mg_vel_c5] = e1b[i2_cheb_sweep_c7_mg_vel_c5] + (rho1_cheb_sweep_c7_mg_vel_c5 * rho_cheb_sweep_c7_mg_vel_c5) * __oldb_1
                        __cse_559 = r1[i2_cheb_sweep_c7_mg_vel_c5]
                        __cse_560 = dg1[i2_cheb_sweep_c7_mg_vel_c5]
                        __cse_561 = (1.0 / __cse_560) * __oldb_1
                        __cse_562 = __cse_559 * __cse_561
                        rho1_cheb_sweep_c7_mg_vel_c5b = rho1_cheb_sweep_c7_mg_vel_c5b + 2.0 * ((1.0 / delta_cheb_sweep_c7_mg_vel_c5) * __cse_562)
                        __cse_563 = 2.0rho1_cheb_sweep_c7_mg_vel_c5
                        delta_cheb_sweep_c7_mg_vel_c5b = delta_cheb_sweep_c7_mg_vel_c5b + -(__cse_563 / delta_cheb_sweep_c7_mg_vel_c5 ^ 2) * __cse_562
                        __cse_564 = __cse_563 / delta_cheb_sweep_c7_mg_vel_c5
                        r1b[i2_cheb_sweep_c7_mg_vel_c5] = r1b[i2_cheb_sweep_c7_mg_vel_c5] + __cse_564 * __cse_561
                        dg1b[i2_cheb_sweep_c7_mg_vel_c5] = dg1b[i2_cheb_sweep_c7_mg_vel_c5] + -((__cse_564 * __cse_559) / __cse_560 ^ 2) * __oldb_1
                    end
                    __inl_cheb_sweep_7_17_mg_vel_c5 = pop!(tripcount_stack)
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = __inl_cheb_sweep_7_17_mg_vel_c5:-1:1
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = pop!(r1_stack)
                        r1b[v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = 0.0
                    end
                    __inl_cheb_sweep_7_19_mg_vel_c5 = pop!(tripcount_stack)
                    for i_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = __inl_cheb_sweep_7_19_mg_vel_c5:-1:1
                        r1[i_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = pop!(r1_stack)
                        __oldb_1 = r1b[i_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        r1b[i_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = 0.0
                        fxb[i_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = fxb[i_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + __oldb_1
                        r1b[i_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = r1b[i_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + -__oldb_1
                    end
                    __inl_cheb_sweep_7_18_mg_vel_c5 = pop!(tripcount_stack)
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = __inl_cheb_sweep_7_18_mg_vel_c5:-1:1
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3]
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = pop!(r1_stack)
                        __cse_565 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3]
                        __cse_566 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3]
                        __cse_567 = r1b[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b + (__cse_565 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 + __cse_566 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5) * __cse_567
                        __cse_568 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 * __cse_567
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 * __cse_568
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b + __cse_565 * __cse_568
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 * __cse_568
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b + __cse_566 * __cse_568
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = pop!(r1_stack)
                        __cse_569 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2]
                        __cse_570 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2]
                        __cse_571 = r1b[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b + (__cse_569 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 + __cse_570 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5) * __cse_571
                        __cse_572 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 * __cse_571
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 * __cse_572
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b + __cse_569 * __cse_572
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 * __cse_572
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b + __cse_570 * __cse_572
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = pop!(r1_stack)
                        __cse_573 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1]
                        __cse_574 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1]
                        __cse_575 = r1b[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b + (__cse_573 * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 + __cse_574 * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5) * __cse_575
                        __cse_576 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 * __cse_575
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1] + ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 * __cse_576
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b + __cse_573 * __cse_576
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1] + uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 * __cse_576
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b + __cse_574 * __cse_576
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
                        __oldb_1 = w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b = 0.0
                        b_vb = b_vb + area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] * __oldb_1
                        area1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = area1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + b_v * __oldb_1
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
                        __oldb_1 = uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b = 0.0
                        __cse_577 = sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1] + __cse_577 * __oldb_1
                        sxb[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = sxb[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + __cse_574 * __oldb_1
                        __cse_578 = sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2] + __cse_578 * __oldb_1
                        sxb[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = sxb[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + __cse_570 * __oldb_1
                        __cse_579 = sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3] = gy1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3] + __cse_579 * __oldb_1
                        sxb[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = sxb[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + __cse_566 * __oldb_1
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5_stack)
                        __oldb_1 = ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5b = 0.0
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1] + __cse_577 * __oldb_1
                        sxb[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = sxb[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + __cse_573 * __oldb_1
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2] + __cse_578 * __oldb_1
                        sxb[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = sxb[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + __cse_569 * __oldb_1
                        gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3] = gx1b[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3] + __cse_579 * __oldb_1
                        sxb[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = sxb[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + __cse_565 * __oldb_1
                    end
                    __inl_cheb_sweep_7_19_mg_vel_c5 = pop!(tripcount_stack)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = __inl_cheb_sweep_7_19_mg_vel_c5:-1:1
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = pop!(r1_stack)
                        __oldb_1 = r1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        r1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = 0.0
                        __cse_580 = m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        __cse_581 = sx[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        a_vb = a_vb + (__cse_580 * __cse_581) * __oldb_1
                        m1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = m1b[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + (a_v * __cse_581) * __oldb_1
                        sxb[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = sxb[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + (a_v * __cse_580) * __oldb_1
                    end
                    rho1_cheb_sweep_c7_mg_vel_c5 = pop!(rho1_cheb_sweep_c7_mg_vel_c5_stack)
                    __oldb_1 = rho1_cheb_sweep_c7_mg_vel_c5b
                    rho1_cheb_sweep_c7_mg_vel_c5b = 0.0
                    __cse_582 = -(1.0 / (2.0sig_cheb_sweep_c7_mg_vel_c5 - rho_cheb_sweep_c7_mg_vel_c5) ^ 2) * __oldb_1
                    sig_cheb_sweep_c7_mg_vel_c5b = sig_cheb_sweep_c7_mg_vel_c5b + 2.0__cse_582
                    rho_cheb_sweep_c7_mg_vel_c5b = rho_cheb_sweep_c7_mg_vel_c5b + -__cse_582
                end
                __inl_cheb_sweep_7_19_mg_vel_c5 = pop!(tripcount_stack)
                for i_cheb_sweep_c7_mg_vel_c5 = __inl_cheb_sweep_7_19_mg_vel_c5:-1:1
                    sx[i_cheb_sweep_c7_mg_vel_c5] = pop!(sx_stack)
                    e1b[i_cheb_sweep_c7_mg_vel_c5] = e1b[i_cheb_sweep_c7_mg_vel_c5] + sxb[i_cheb_sweep_c7_mg_vel_c5]
                    e1[i_cheb_sweep_c7_mg_vel_c5] = pop!(e1_stack)
                    __oldb_1 = e1b[i_cheb_sweep_c7_mg_vel_c5]
                    e1b[i_cheb_sweep_c7_mg_vel_c5] = 0.0
                    __cse_583 = dg1[i_cheb_sweep_c7_mg_vel_c5]
                    __cse_584 = __cse_583 * theta_cheb_sweep_c7_mg_vel_c5
                    r1b[i_cheb_sweep_c7_mg_vel_c5] = r1b[i_cheb_sweep_c7_mg_vel_c5] + (1.0 / __cse_584) * __oldb_1
                    __cse_585 = -(r1[i_cheb_sweep_c7_mg_vel_c5] / __cse_584 ^ 2) * __oldb_1
                    dg1b[i_cheb_sweep_c7_mg_vel_c5] = dg1b[i_cheb_sweep_c7_mg_vel_c5] + theta_cheb_sweep_c7_mg_vel_c5 * __cse_585
                    theta_cheb_sweep_c7_mg_vel_c5b = theta_cheb_sweep_c7_mg_vel_c5b + __cse_583 * __cse_585
                end
                __inl_cheb_sweep_7_17_mg_vel_c5 = pop!(tripcount_stack)
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = __inl_cheb_sweep_7_17_mg_vel_c5:-1:1
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = pop!(r1_stack)
                    r1b[v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = 0.0
                end
                __inl_cheb_sweep_7_19_mg_vel_c5 = pop!(tripcount_stack)
                for i_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = __inl_cheb_sweep_7_19_mg_vel_c5:-1:1
                    r1[i_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = pop!(r1_stack)
                    __oldb_1 = r1b[i_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    r1b[i_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = 0.0
                    fxb[i_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = fxb[i_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + __oldb_1
                    r1b[i_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = r1b[i_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + -__oldb_1
                end
                __inl_cheb_sweep_7_18_mg_vel_c5 = pop!(tripcount_stack)
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = __inl_cheb_sweep_7_18_mg_vel_c5:-1:1
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3]
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = pop!(r1_stack)
                    __cse_586 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3]
                    __cse_587 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3]
                    __cse_588 = r1b[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b + (__cse_586 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 + __cse_587 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5) * __cse_588
                    __cse_589 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 * __cse_588
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 * __cse_589
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b + __cse_586 * __cse_589
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 * __cse_589
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b + __cse_587 * __cse_589
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = pop!(r1_stack)
                    __cse_590 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2]
                    __cse_591 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2]
                    __cse_592 = r1b[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b + (__cse_590 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 + __cse_591 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5) * __cse_592
                    __cse_593 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 * __cse_592
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 * __cse_593
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b + __cse_590 * __cse_593
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 * __cse_593
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b + __cse_591 * __cse_593
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = pop!(r1_stack)
                    __cse_594 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1]
                    __cse_595 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1]
                    __cse_596 = r1b[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b + (__cse_594 * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 + __cse_595 * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5) * __cse_596
                    __cse_597 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 * __cse_596
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1] + ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 * __cse_597
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b + __cse_594 * __cse_597
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1] + uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 * __cse_597
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b + __cse_595 * __cse_597
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack)
                    __oldb_1 = w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b = 0.0
                    b_vb = b_vb + area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] * __oldb_1
                    area1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = area1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + b_v * __oldb_1
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack)
                    __oldb_1 = uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b = 0.0
                    __cse_598 = sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1] + __cse_598 * __oldb_1
                    sxb[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = sxb[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + __cse_595 * __oldb_1
                    __cse_599 = sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2] + __cse_599 * __oldb_1
                    sxb[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = sxb[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + __cse_591 * __oldb_1
                    __cse_600 = sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3] = gy1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3] + __cse_600 * __oldb_1
                    sxb[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = sxb[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + __cse_587 * __oldb_1
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5_stack)
                    __oldb_1 = ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5b = 0.0
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1] + __cse_598 * __oldb_1
                    sxb[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = sxb[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + __cse_594 * __oldb_1
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2] + __cse_599 * __oldb_1
                    sxb[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = sxb[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + __cse_590 * __oldb_1
                    gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3] = gx1b[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3] + __cse_600 * __oldb_1
                    sxb[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = sxb[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + __cse_586 * __oldb_1
                end
                __inl_cheb_sweep_7_19_mg_vel_c5 = pop!(tripcount_stack)
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = __inl_cheb_sweep_7_19_mg_vel_c5:-1:1
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = pop!(r1_stack)
                    __oldb_1 = r1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    r1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = 0.0
                    __cse_601 = m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    __cse_602 = sx[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    a_vb = a_vb + (__cse_601 * __cse_602) * __oldb_1
                    m1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = m1b[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + (a_v * __cse_602) * __oldb_1
                    sxb[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = sxb[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + (a_v * __cse_601) * __oldb_1
                end
                __oldb_0 = rho_cheb_sweep_c7_mg_vel_c5b
                rho_cheb_sweep_c7_mg_vel_c5b = 0.0
                sig_cheb_sweep_c7_mg_vel_c5b = sig_cheb_sweep_c7_mg_vel_c5b + -(1.0 / sig_cheb_sweep_c7_mg_vel_c5 ^ 2) * __oldb_0
                sig_cheb_sweep_c7_mg_vel_c5 = pop!(sig_cheb_sweep_c7_mg_vel_c5_stack)
                __oldb_1 = sig_cheb_sweep_c7_mg_vel_c5b
                sig_cheb_sweep_c7_mg_vel_c5b = 0.0
                theta_cheb_sweep_c7_mg_vel_c5b = theta_cheb_sweep_c7_mg_vel_c5b + (1.0 / delta_cheb_sweep_c7_mg_vel_c5) * __oldb_1
                delta_cheb_sweep_c7_mg_vel_c5b = delta_cheb_sweep_c7_mg_vel_c5b + -(theta_cheb_sweep_c7_mg_vel_c5 / delta_cheb_sweep_c7_mg_vel_c5 ^ 2) * __oldb_1
                delta_cheb_sweep_c7_mg_vel_c5 = pop!(delta_cheb_sweep_c7_mg_vel_c5_stack)
                __oldb_1 = delta_cheb_sweep_c7_mg_vel_c5b
                delta_cheb_sweep_c7_mg_vel_c5b = 0.0
                __cse_603 = 0.5__oldb_1
                __inl_cheb_sweep_7_3_mg_vel_c5b = __inl_cheb_sweep_7_3_mg_vel_c5b + __cse_603
                lmin_cheb_sweep_c7_mg_vel_c5b = lmin_cheb_sweep_c7_mg_vel_c5b + -__cse_603
                theta_cheb_sweep_c7_mg_vel_c5 = pop!(theta_cheb_sweep_c7_mg_vel_c5_stack)
                __oldb_1 = theta_cheb_sweep_c7_mg_vel_c5b
                theta_cheb_sweep_c7_mg_vel_c5b = 0.0
                __cse_604 = 0.5__oldb_1
                __inl_cheb_sweep_7_3_mg_vel_c5b = __inl_cheb_sweep_7_3_mg_vel_c5b + __cse_604
                lmin_cheb_sweep_c7_mg_vel_c5b = lmin_cheb_sweep_c7_mg_vel_c5b + __cse_604
                __oldb_0 = lmin_cheb_sweep_c7_mg_vel_c5b
                lmin_cheb_sweep_c7_mg_vel_c5b = 0.0
                __inl_cheb_sweep_7_3_mg_vel_c5b = __inl_cheb_sweep_7_3_mg_vel_c5b + (1.0 / cratio) * __oldb_0
                cratiob = cratiob + -(__inl_cheb_sweep_7_3_mg_vel_c5 / cratio ^ 2) * __oldb_0
                __inl_cheb_sweep_7_3_mg_vel_c5 = pop!(__inl_cheb_sweep_7_3_mg_vel_c5_stack)
                __oldb_1 = __inl_cheb_sweep_7_3_mg_vel_c5b
                __inl_cheb_sweep_7_3_mg_vel_c5b = 0.0
                lmaxb[2] = lmaxb[2] + __oldb_1
            end
        end
    end
    nitxb[1] = 0.0
    rn_mg_vel_c5b = 0.0
    for i_sqnorm_set_c6_mg_vel_c5 = __inl_sqnorm_set_6_2_mg_vel_c5:-1:1
        __cse_605 = r1[i_sqnorm_set_c6_mg_vel_c5] * rnvb[1]
        r1b[i_sqnorm_set_c6_mg_vel_c5] = r1b[i_sqnorm_set_c6_mg_vel_c5] + __cse_605
        r1b[i_sqnorm_set_c6_mg_vel_c5] = r1b[i_sqnorm_set_c6_mg_vel_c5] + __cse_605
    end
    rnvb[1] = 0.0
    for k_zero_at_c2_residual_set_c5_mg_vel_c5 = __inl_residual_set_5_11_mg_vel_c5:-1:1
        v_zero_at_c2_residual_set_c5_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c5_mg_vel_c5]
        r1b[v_zero_at_c2_residual_set_c5_mg_vel_c5] = 0.0
    end
    for i_residual_set_c5_mg_vel_c5 = __inl_residual_set_5_13_mg_vel_c5:-1:1
        __oldb_0 = r1b[i_residual_set_c5_mg_vel_c5]
        r1b[i_residual_set_c5_mg_vel_c5] = 0.0
        fxb[i_residual_set_c5_mg_vel_c5] = fxb[i_residual_set_c5_mg_vel_c5] + __oldb_0
        r1b[i_residual_set_c5_mg_vel_c5] = r1b[i_residual_set_c5_mg_vel_c5] + -__oldb_0
    end
    for c_helm_apply_c1_residual_set_c5_mg_vel_c5 = __inl_residual_set_5_12_mg_vel_c5:-1:1
        n1_helm_apply_c1_residual_set_c5_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1]
        n2_helm_apply_c1_residual_set_c5_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2]
        n3_helm_apply_c1_residual_set_c5_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3]
        __cse_606 = gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3]
        __cse_607 = gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3]
        __cse_608 = r1b[n3_helm_apply_c1_residual_set_c5_mg_vel_c5]
        w_helm_apply_c1_residual_set_c5_mg_vel_c5b = w_helm_apply_c1_residual_set_c5_mg_vel_c5b + (__cse_606 * ux_helm_apply_c1_residual_set_c5_mg_vel_c5 + __cse_607 * uy_helm_apply_c1_residual_set_c5_mg_vel_c5) * __cse_608
        __cse_609 = w_helm_apply_c1_residual_set_c5_mg_vel_c5 * __cse_608
        gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3] = gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3] + ux_helm_apply_c1_residual_set_c5_mg_vel_c5 * __cse_609
        ux_helm_apply_c1_residual_set_c5_mg_vel_c5b = ux_helm_apply_c1_residual_set_c5_mg_vel_c5b + __cse_606 * __cse_609
        gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3] = gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3] + uy_helm_apply_c1_residual_set_c5_mg_vel_c5 * __cse_609
        uy_helm_apply_c1_residual_set_c5_mg_vel_c5b = uy_helm_apply_c1_residual_set_c5_mg_vel_c5b + __cse_607 * __cse_609
        __cse_610 = gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2]
        __cse_611 = gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2]
        __cse_612 = r1b[n2_helm_apply_c1_residual_set_c5_mg_vel_c5]
        w_helm_apply_c1_residual_set_c5_mg_vel_c5b = w_helm_apply_c1_residual_set_c5_mg_vel_c5b + (__cse_610 * ux_helm_apply_c1_residual_set_c5_mg_vel_c5 + __cse_611 * uy_helm_apply_c1_residual_set_c5_mg_vel_c5) * __cse_612
        __cse_613 = w_helm_apply_c1_residual_set_c5_mg_vel_c5 * __cse_612
        gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2] = gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2] + ux_helm_apply_c1_residual_set_c5_mg_vel_c5 * __cse_613
        ux_helm_apply_c1_residual_set_c5_mg_vel_c5b = ux_helm_apply_c1_residual_set_c5_mg_vel_c5b + __cse_610 * __cse_613
        gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2] = gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2] + uy_helm_apply_c1_residual_set_c5_mg_vel_c5 * __cse_613
        uy_helm_apply_c1_residual_set_c5_mg_vel_c5b = uy_helm_apply_c1_residual_set_c5_mg_vel_c5b + __cse_611 * __cse_613
        __cse_614 = gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1]
        __cse_615 = gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1]
        __cse_616 = r1b[n1_helm_apply_c1_residual_set_c5_mg_vel_c5]
        w_helm_apply_c1_residual_set_c5_mg_vel_c5b = w_helm_apply_c1_residual_set_c5_mg_vel_c5b + (__cse_614 * ux_helm_apply_c1_residual_set_c5_mg_vel_c5 + __cse_615 * uy_helm_apply_c1_residual_set_c5_mg_vel_c5) * __cse_616
        __cse_617 = w_helm_apply_c1_residual_set_c5_mg_vel_c5 * __cse_616
        gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1] = gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1] + ux_helm_apply_c1_residual_set_c5_mg_vel_c5 * __cse_617
        ux_helm_apply_c1_residual_set_c5_mg_vel_c5b = ux_helm_apply_c1_residual_set_c5_mg_vel_c5b + __cse_614 * __cse_617
        gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1] = gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1] + uy_helm_apply_c1_residual_set_c5_mg_vel_c5 * __cse_617
        uy_helm_apply_c1_residual_set_c5_mg_vel_c5b = uy_helm_apply_c1_residual_set_c5_mg_vel_c5b + __cse_615 * __cse_617
        w_helm_apply_c1_residual_set_c5_mg_vel_c5 = pop!(w_helm_apply_c1_residual_set_c5_mg_vel_c5_stack)
        __oldb_1 = w_helm_apply_c1_residual_set_c5_mg_vel_c5b
        w_helm_apply_c1_residual_set_c5_mg_vel_c5b = 0.0
        b_vb = b_vb + area1[c_helm_apply_c1_residual_set_c5_mg_vel_c5] * __oldb_1
        area1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5] = area1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5] + b_v * __oldb_1
        uy_helm_apply_c1_residual_set_c5_mg_vel_c5 = pop!(uy_helm_apply_c1_residual_set_c5_mg_vel_c5_stack)
        __oldb_1 = uy_helm_apply_c1_residual_set_c5_mg_vel_c5b
        uy_helm_apply_c1_residual_set_c5_mg_vel_c5b = 0.0
        __cse_618 = sx[n1_helm_apply_c1_residual_set_c5_mg_vel_c5]
        gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1] = gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1] + __cse_618 * __oldb_1
        sxb[n1_helm_apply_c1_residual_set_c5_mg_vel_c5] = sxb[n1_helm_apply_c1_residual_set_c5_mg_vel_c5] + __cse_615 * __oldb_1
        __cse_619 = sx[n2_helm_apply_c1_residual_set_c5_mg_vel_c5]
        gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2] = gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2] + __cse_619 * __oldb_1
        sxb[n2_helm_apply_c1_residual_set_c5_mg_vel_c5] = sxb[n2_helm_apply_c1_residual_set_c5_mg_vel_c5] + __cse_611 * __oldb_1
        __cse_620 = sx[n3_helm_apply_c1_residual_set_c5_mg_vel_c5]
        gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3] = gy1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3] + __cse_620 * __oldb_1
        sxb[n3_helm_apply_c1_residual_set_c5_mg_vel_c5] = sxb[n3_helm_apply_c1_residual_set_c5_mg_vel_c5] + __cse_607 * __oldb_1
        ux_helm_apply_c1_residual_set_c5_mg_vel_c5 = pop!(ux_helm_apply_c1_residual_set_c5_mg_vel_c5_stack)
        __oldb_1 = ux_helm_apply_c1_residual_set_c5_mg_vel_c5b
        ux_helm_apply_c1_residual_set_c5_mg_vel_c5b = 0.0
        gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1] = gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1] + __cse_618 * __oldb_1
        sxb[n1_helm_apply_c1_residual_set_c5_mg_vel_c5] = sxb[n1_helm_apply_c1_residual_set_c5_mg_vel_c5] + __cse_614 * __oldb_1
        gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2] = gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2] + __cse_619 * __oldb_1
        sxb[n2_helm_apply_c1_residual_set_c5_mg_vel_c5] = sxb[n2_helm_apply_c1_residual_set_c5_mg_vel_c5] + __cse_610 * __oldb_1
        gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3] = gx1b[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3] + __cse_620 * __oldb_1
        sxb[n3_helm_apply_c1_residual_set_c5_mg_vel_c5] = sxb[n3_helm_apply_c1_residual_set_c5_mg_vel_c5] + __cse_606 * __oldb_1
    end
    for i_helm_apply_c1_residual_set_c5_mg_vel_c5 = __inl_residual_set_5_13_mg_vel_c5:-1:1
        __oldb_0 = r1b[i_helm_apply_c1_residual_set_c5_mg_vel_c5]
        r1b[i_helm_apply_c1_residual_set_c5_mg_vel_c5] = 0.0
        __cse_621 = m1[i_helm_apply_c1_residual_set_c5_mg_vel_c5]
        __cse_622 = sx[i_helm_apply_c1_residual_set_c5_mg_vel_c5]
        a_vb = a_vb + (__cse_621 * __cse_622) * __oldb_0
        m1b[i_helm_apply_c1_residual_set_c5_mg_vel_c5] = m1b[i_helm_apply_c1_residual_set_c5_mg_vel_c5] + (a_v * __cse_622) * __oldb_0
        sxb[i_helm_apply_c1_residual_set_c5_mg_vel_c5] = sxb[i_helm_apply_c1_residual_set_c5_mg_vel_c5] + (a_v * __cse_621) * __oldb_0
    end
    tolsq_mg_vel_c5b = 0.0
    for i_sqnorm_set_c4_mg_vel_c5 = __inl_sqnorm_set_4_2_mg_vel_c5:-1:1
        __cse_623 = fx[i_sqnorm_set_c4_mg_vel_c5] * rnvb[1]
        fxb[i_sqnorm_set_c4_mg_vel_c5] = fxb[i_sqnorm_set_c4_mg_vel_c5] + __cse_623
        fxb[i_sqnorm_set_c4_mg_vel_c5] = fxb[i_sqnorm_set_c4_mg_vel_c5] + __cse_623
    end
    rnvb[1] = 0.0
    for k_zero_at_c3_mg_vel_c5 = __inl_zero_at_3_3_mg_vel_c5:-1:1
        v_zero_at_c3_mg_vel_c5 = lv1[k_zero_at_c3_mg_vel_c5]
        fxb[v_zero_at_c3_mg_vel_c5] = 0.0
    end
    for i_diag_set_c2_mg_vel_c5 = __inl_diag_set_2_5_mg_vel_c5:-1:1
        __oldb_0 = dg1b[i_diag_set_c2_mg_vel_c5]
        dg1b[i_diag_set_c2_mg_vel_c5] = 0.0
        a_vb = a_vb + m1[i_diag_set_c2_mg_vel_c5] * __oldb_0
        m1b[i_diag_set_c2_mg_vel_c5] = m1b[i_diag_set_c2_mg_vel_c5] + a_v * __oldb_0
        b_vb = b_vb + kd1[i_diag_set_c2_mg_vel_c5] * __oldb_0
        kd1b[i_diag_set_c2_mg_vel_c5] = kd1b[i_diag_set_c2_mg_vel_c5] + b_v * __oldb_0
    end
    for i_diag_set_c1_mg_vel_c5 = __inl_diag_set_1_5_mg_vel_c5:-1:1
        __oldb_0 = dg0b[i_diag_set_c1_mg_vel_c5]
        dg0b[i_diag_set_c1_mg_vel_c5] = 0.0
        a_vb = a_vb + m0[i_diag_set_c1_mg_vel_c5] * __oldb_0
        m0b[i_diag_set_c1_mg_vel_c5] = m0b[i_diag_set_c1_mg_vel_c5] + a_v * __oldb_0
        b_vb = b_vb + kd0[i_diag_set_c1_mg_vel_c5] * __oldb_0
        kd0b[i_diag_set_c1_mg_vel_c5] = kd0b[i_diag_set_c1_mg_vel_c5] + b_v * __oldb_0
    end
    for k_set_at_c4 = __inl_set_at_4_5:-1:1
        v_set_at_c4 = lv1[k_set_at_c4]
        __oldb_0 = syb[v_set_at_c4]
        syb[v_set_at_c4] = 0.0
        ampb = ampb + vby[k_set_at_c4] * __oldb_0
        vbyb[k_set_at_c4] = vbyb[k_set_at_c4] + amp * __oldb_0
    end
    for k_set_at_c3 = __inl_set_at_3_5:-1:1
        v_set_at_c3 = lv1[k_set_at_c3]
        __oldb_0 = sxb[v_set_at_c3]
        sxb[v_set_at_c3] = 0.0
        ampb = ampb + vbx[k_set_at_c3] * __oldb_0
        vbxb[k_set_at_c3] = vbxb[k_set_at_c3] + amp * __oldb_0
    end
    for i2 = 297:-1:1
        __oldb_0 = syb[i2]
        syb[i2] = 0.0
        uyb[i2] = uyb[i2] + __oldb_0
        __oldb_0 = sxb[i2]
        sxb[i2] = 0.0
        uxb[i2] = uxb[i2] + __oldb_0
        __oldb_0 = fyb[i2]
        fyb[i2] = 0.0
        __cse_624 = 1.0 / dt
        __cse_625 = uy[i2]
        __cse_626 = uyo[i2]
        __cse_627 = (bd1 * __cse_625 + bd2 * __cse_626) * __oldb_0
        m1b[i2] = m1b[i2] + __cse_624 * __cse_627
        __cse_628 = m1[i2]
        __cse_629 = -(__cse_628 / dt ^ 2)
        dtb = dtb + __cse_629 * __cse_627
        __cse_630 = __cse_628 / dt
        __cse_631 = __cse_630 * __oldb_0
        bd1b = bd1b + __cse_625 * __cse_631
        uyb[i2] = uyb[i2] + bd1 * __cse_631
        bd2b = bd2b + __cse_626 * __cse_631
        uyob[i2] = uyob[i2] + bd2 * __cse_631
        __cse_632 = -__oldb_0
        cvyb[i2] = cvyb[i2] + __cse_632
        gpyb[i2] = gpyb[i2] + __cse_632
        __oldb_0 = fxb[i2]
        fxb[i2] = 0.0
        __cse_633 = ux[i2]
        __cse_634 = uxo[i2]
        __cse_635 = (bd1 * __cse_633 + bd2 * __cse_634) * __oldb_0
        m1b[i2] = m1b[i2] + __cse_624 * __cse_635
        dtb = dtb + __cse_629 * __cse_635
        __cse_636 = __cse_630 * __oldb_0
        bd1b = bd1b + __cse_633 * __cse_636
        uxb[i2] = uxb[i2] + bd1 * __cse_636
        bd2b = bd2b + __cse_634 * __cse_636
        uxob[i2] = uxob[i2] + bd2 * __cse_636
        __cse_637 = -__oldb_0
        cvxb[i2] = cvxb[i2] + __cse_637
        gpxb[i2] = gpxb[i2] + __cse_637
    end
    for c_grad_apply_c2 = __inl_grad_apply_2_6:-1:1
        n1_grad_apply_c2 = c2v1[c_grad_apply_c2, 1]
        n2_grad_apply_c2 = c2v1[c_grad_apply_c2, 2]
        n3_grad_apply_c2 = c2v1[c_grad_apply_c2, 3]
        __cse_638 = gpyb[n3_grad_apply_c2]
        w_grad_apply_c2b = w_grad_apply_c2b + py_grad_apply_c2 * __cse_638
        py_grad_apply_c2b = py_grad_apply_c2b + w_grad_apply_c2 * __cse_638
        __cse_639 = gpyb[n2_grad_apply_c2]
        w_grad_apply_c2b = w_grad_apply_c2b + py_grad_apply_c2 * __cse_639
        py_grad_apply_c2b = py_grad_apply_c2b + w_grad_apply_c2 * __cse_639
        __cse_640 = gpyb[n1_grad_apply_c2]
        w_grad_apply_c2b = w_grad_apply_c2b + py_grad_apply_c2 * __cse_640
        py_grad_apply_c2b = py_grad_apply_c2b + w_grad_apply_c2 * __cse_640
        __cse_641 = gpxb[n3_grad_apply_c2]
        w_grad_apply_c2b = w_grad_apply_c2b + px_grad_apply_c2 * __cse_641
        px_grad_apply_c2b = px_grad_apply_c2b + w_grad_apply_c2 * __cse_641
        __cse_642 = gpxb[n2_grad_apply_c2]
        w_grad_apply_c2b = w_grad_apply_c2b + px_grad_apply_c2 * __cse_642
        px_grad_apply_c2b = px_grad_apply_c2b + w_grad_apply_c2 * __cse_642
        __cse_643 = gpxb[n1_grad_apply_c2]
        w_grad_apply_c2b = w_grad_apply_c2b + px_grad_apply_c2 * __cse_643
        px_grad_apply_c2b = px_grad_apply_c2b + w_grad_apply_c2 * __cse_643
        py_grad_apply_c2 = pop!(py_grad_apply_c2_stack)
        __oldb_1 = py_grad_apply_c2b
        py_grad_apply_c2b = 0.0
        __cse_644 = p[n1_grad_apply_c2]
        gy1b[c_grad_apply_c2, 1] = gy1b[c_grad_apply_c2, 1] + __cse_644 * __oldb_1
        pb[n1_grad_apply_c2] = pb[n1_grad_apply_c2] + gy1[c_grad_apply_c2, 1] * __oldb_1
        __cse_645 = p[n2_grad_apply_c2]
        gy1b[c_grad_apply_c2, 2] = gy1b[c_grad_apply_c2, 2] + __cse_645 * __oldb_1
        pb[n2_grad_apply_c2] = pb[n2_grad_apply_c2] + gy1[c_grad_apply_c2, 2] * __oldb_1
        __cse_646 = p[n3_grad_apply_c2]
        gy1b[c_grad_apply_c2, 3] = gy1b[c_grad_apply_c2, 3] + __cse_646 * __oldb_1
        pb[n3_grad_apply_c2] = pb[n3_grad_apply_c2] + gy1[c_grad_apply_c2, 3] * __oldb_1
        px_grad_apply_c2 = pop!(px_grad_apply_c2_stack)
        __oldb_1 = px_grad_apply_c2b
        px_grad_apply_c2b = 0.0
        gx1b[c_grad_apply_c2, 1] = gx1b[c_grad_apply_c2, 1] + __cse_644 * __oldb_1
        pb[n1_grad_apply_c2] = pb[n1_grad_apply_c2] + gx1[c_grad_apply_c2, 1] * __oldb_1
        gx1b[c_grad_apply_c2, 2] = gx1b[c_grad_apply_c2, 2] + __cse_645 * __oldb_1
        pb[n2_grad_apply_c2] = pb[n2_grad_apply_c2] + gx1[c_grad_apply_c2, 2] * __oldb_1
        gx1b[c_grad_apply_c2, 3] = gx1b[c_grad_apply_c2, 3] + __cse_646 * __oldb_1
        pb[n3_grad_apply_c2] = pb[n3_grad_apply_c2] + gx1[c_grad_apply_c2, 3] * __oldb_1
        w_grad_apply_c2 = pop!(w_grad_apply_c2_stack)
        __oldb_1 = w_grad_apply_c2b
        w_grad_apply_c2b = 0.0
        area1b[c_grad_apply_c2] = area1b[c_grad_apply_c2] + 0.3333333333333333__oldb_1
    end
    for i_grad_apply_c2 = __inl_grad_apply_2_7:-1:1
        gpyb[i_grad_apply_c2] = 0.0
        gpxb[i_grad_apply_c2] = 0.0
    end
    for c_conv_apply_c1 = __inl_conv_apply_1_11:-1:1
        n1_conv_apply_c1 = c2v1[c_conv_apply_c1, 1]
        n2_conv_apply_c1 = c2v1[c_conv_apply_c1, 2]
        n3_conv_apply_c1 = c2v1[c_conv_apply_c1, 3]
        __cse_647 = cvyb[n3_conv_apply_c1]
        ty_conv_apply_c1b = ty_conv_apply_c1b + __cse_647
        __cse_648 = gx1[c_conv_apply_c1, 3]
        __cse_649 = gy1[c_conv_apply_c1, 3]
        __cse_650 = wcx_conv_apply_c1 * __cse_648 + wcy_conv_apply_c1 * __cse_649
        sy_conv_apply_c1b = sy_conv_apply_c1b + __cse_650 * __cse_647
        __cse_651 = sy_conv_apply_c1 * __cse_647
        wcx_conv_apply_c1b = wcx_conv_apply_c1b + __cse_648 * __cse_651
        gx1b[c_conv_apply_c1, 3] = gx1b[c_conv_apply_c1, 3] + wcx_conv_apply_c1 * __cse_651
        wcy_conv_apply_c1b = wcy_conv_apply_c1b + __cse_649 * __cse_651
        gy1b[c_conv_apply_c1, 3] = gy1b[c_conv_apply_c1, 3] + wcy_conv_apply_c1 * __cse_651
        __cse_652 = cvyb[n2_conv_apply_c1]
        ty_conv_apply_c1b = ty_conv_apply_c1b + __cse_652
        __cse_653 = gx1[c_conv_apply_c1, 2]
        __cse_654 = gy1[c_conv_apply_c1, 2]
        __cse_655 = wcx_conv_apply_c1 * __cse_653 + wcy_conv_apply_c1 * __cse_654
        sy_conv_apply_c1b = sy_conv_apply_c1b + __cse_655 * __cse_652
        __cse_656 = sy_conv_apply_c1 * __cse_652
        wcx_conv_apply_c1b = wcx_conv_apply_c1b + __cse_653 * __cse_656
        gx1b[c_conv_apply_c1, 2] = gx1b[c_conv_apply_c1, 2] + wcx_conv_apply_c1 * __cse_656
        wcy_conv_apply_c1b = wcy_conv_apply_c1b + __cse_654 * __cse_656
        gy1b[c_conv_apply_c1, 2] = gy1b[c_conv_apply_c1, 2] + wcy_conv_apply_c1 * __cse_656
        __cse_657 = cvyb[n1_conv_apply_c1]
        ty_conv_apply_c1b = ty_conv_apply_c1b + __cse_657
        __cse_658 = gx1[c_conv_apply_c1, 1]
        __cse_659 = gy1[c_conv_apply_c1, 1]
        __cse_660 = wcx_conv_apply_c1 * __cse_658 + wcy_conv_apply_c1 * __cse_659
        sy_conv_apply_c1b = sy_conv_apply_c1b + __cse_660 * __cse_657
        __cse_661 = sy_conv_apply_c1 * __cse_657
        wcx_conv_apply_c1b = wcx_conv_apply_c1b + __cse_658 * __cse_661
        gx1b[c_conv_apply_c1, 1] = gx1b[c_conv_apply_c1, 1] + wcx_conv_apply_c1 * __cse_661
        wcy_conv_apply_c1b = wcy_conv_apply_c1b + __cse_659 * __cse_661
        gy1b[c_conv_apply_c1, 1] = gy1b[c_conv_apply_c1, 1] + wcy_conv_apply_c1 * __cse_661
        __cse_662 = cvxb[n3_conv_apply_c1]
        tx_conv_apply_c1b = tx_conv_apply_c1b + __cse_662
        sx_conv_apply_c1b = sx_conv_apply_c1b + __cse_650 * __cse_662
        __cse_663 = sx_conv_apply_c1 * __cse_662
        wcx_conv_apply_c1b = wcx_conv_apply_c1b + __cse_648 * __cse_663
        gx1b[c_conv_apply_c1, 3] = gx1b[c_conv_apply_c1, 3] + wcx_conv_apply_c1 * __cse_663
        wcy_conv_apply_c1b = wcy_conv_apply_c1b + __cse_649 * __cse_663
        gy1b[c_conv_apply_c1, 3] = gy1b[c_conv_apply_c1, 3] + wcy_conv_apply_c1 * __cse_663
        __cse_664 = cvxb[n2_conv_apply_c1]
        tx_conv_apply_c1b = tx_conv_apply_c1b + __cse_664
        sx_conv_apply_c1b = sx_conv_apply_c1b + __cse_655 * __cse_664
        __cse_665 = sx_conv_apply_c1 * __cse_664
        wcx_conv_apply_c1b = wcx_conv_apply_c1b + __cse_653 * __cse_665
        gx1b[c_conv_apply_c1, 2] = gx1b[c_conv_apply_c1, 2] + wcx_conv_apply_c1 * __cse_665
        wcy_conv_apply_c1b = wcy_conv_apply_c1b + __cse_654 * __cse_665
        gy1b[c_conv_apply_c1, 2] = gy1b[c_conv_apply_c1, 2] + wcy_conv_apply_c1 * __cse_665
        __cse_666 = cvxb[n1_conv_apply_c1]
        tx_conv_apply_c1b = tx_conv_apply_c1b + __cse_666
        sx_conv_apply_c1b = sx_conv_apply_c1b + __cse_660 * __cse_666
        __cse_667 = sx_conv_apply_c1 * __cse_666
        wcx_conv_apply_c1b = wcx_conv_apply_c1b + __cse_658 * __cse_667
        gx1b[c_conv_apply_c1, 1] = gx1b[c_conv_apply_c1, 1] + wcx_conv_apply_c1 * __cse_667
        wcy_conv_apply_c1b = wcy_conv_apply_c1b + __cse_659 * __cse_667
        gy1b[c_conv_apply_c1, 1] = gy1b[c_conv_apply_c1, 1] + wcy_conv_apply_c1 * __cse_667
        sy_conv_apply_c1 = pop!(sy_conv_apply_c1_stack)
        __oldb_1 = sy_conv_apply_c1b
        sy_conv_apply_c1b = 0.0
        tau_conv_apply_c1b = tau_conv_apply_c1b + (a_conv_apply_c1 * ady_conv_apply_c1) * __oldb_1
        a_conv_apply_c1b = a_conv_apply_c1b + (tau_conv_apply_c1 * ady_conv_apply_c1) * __oldb_1
        __cse_668 = tau_conv_apply_c1 * a_conv_apply_c1
        ady_conv_apply_c1b = ady_conv_apply_c1b + __cse_668 * __oldb_1
        sx_conv_apply_c1 = pop!(sx_conv_apply_c1_stack)
        __oldb_1 = sx_conv_apply_c1b
        sx_conv_apply_c1b = 0.0
        tau_conv_apply_c1b = tau_conv_apply_c1b + (a_conv_apply_c1 * adx_conv_apply_c1) * __oldb_1
        a_conv_apply_c1b = a_conv_apply_c1b + (tau_conv_apply_c1 * adx_conv_apply_c1) * __oldb_1
        adx_conv_apply_c1b = adx_conv_apply_c1b + __cse_668 * __oldb_1
        tau_conv_apply_c1 = pop!(tau_conv_apply_c1_stack)
        __oldb_1 = tau_conv_apply_c1b
        tau_conv_apply_c1b = 0.0
        __cse_669 = sqrt(2.0a_conv_apply_c1)
        __cse_670 = sqrt(wcx_conv_apply_c1 * wcx_conv_apply_c1 + wcy_conv_apply_c1 * wcy_conv_apply_c1 + epsv)
        __cse_671 = (1.0 / __cse_670) * __oldb_1
        cstabb = cstabb + __cse_669 * __cse_671
        a_conv_apply_c1b = a_conv_apply_c1b + 2.0 * ((1.0 / (2.0__cse_669)) * (cstab * __cse_671))
        __cse_672 = (1.0 / (2.0__cse_670)) * (-((cstab * __cse_669) / __cse_670 ^ 2) * __oldb_1)
        __cse_673 = wcx_conv_apply_c1 * __cse_672
        wcx_conv_apply_c1b = wcx_conv_apply_c1b + __cse_673
        wcx_conv_apply_c1b = wcx_conv_apply_c1b + __cse_673
        __cse_674 = wcy_conv_apply_c1 * __cse_672
        wcy_conv_apply_c1b = wcy_conv_apply_c1b + __cse_674
        wcy_conv_apply_c1b = wcy_conv_apply_c1b + __cse_674
        epsvb = epsvb + __cse_672
        __oldb_0 = ty_conv_apply_c1b
        ty_conv_apply_c1b = 0.0
        a_conv_apply_c1b = a_conv_apply_c1b + 0.3333333333333333 * ((ady_conv_apply_c1 + 0.5 * divw_conv_apply_c1 * ucy_conv_apply_c1) * __oldb_0)
        __cse_675 = a_conv_apply_c1 / 3.0
        __cse_676 = __cse_675 * __oldb_0
        ady_conv_apply_c1b = ady_conv_apply_c1b + __cse_676
        divw_conv_apply_c1b = divw_conv_apply_c1b + (0.5ucy_conv_apply_c1) * __cse_676
        __cse_677 = 0.5divw_conv_apply_c1
        ucy_conv_apply_c1b = ucy_conv_apply_c1b + __cse_677 * __cse_676
        __oldb_0 = tx_conv_apply_c1b
        tx_conv_apply_c1b = 0.0
        a_conv_apply_c1b = a_conv_apply_c1b + 0.3333333333333333 * ((adx_conv_apply_c1 + 0.5 * divw_conv_apply_c1 * ucx_conv_apply_c1) * __oldb_0)
        __cse_678 = __cse_675 * __oldb_0
        adx_conv_apply_c1b = adx_conv_apply_c1b + __cse_678
        divw_conv_apply_c1b = divw_conv_apply_c1b + (0.5ucx_conv_apply_c1) * __cse_678
        ucx_conv_apply_c1b = ucx_conv_apply_c1b + __cse_677 * __cse_678
        ady_conv_apply_c1 = pop!(ady_conv_apply_c1_stack)
        __oldb_1 = ady_conv_apply_c1b
        ady_conv_apply_c1b = 0.0
        wcx_conv_apply_c1b = wcx_conv_apply_c1b + uyx_conv_apply_c1 * __oldb_1
        uyx_conv_apply_c1b = uyx_conv_apply_c1b + wcx_conv_apply_c1 * __oldb_1
        wcy_conv_apply_c1b = wcy_conv_apply_c1b + uyy_conv_apply_c1 * __oldb_1
        uyy_conv_apply_c1b = uyy_conv_apply_c1b + wcy_conv_apply_c1 * __oldb_1
        adx_conv_apply_c1 = pop!(adx_conv_apply_c1_stack)
        __oldb_1 = adx_conv_apply_c1b
        adx_conv_apply_c1b = 0.0
        wcx_conv_apply_c1b = wcx_conv_apply_c1b + uxx_conv_apply_c1 * __oldb_1
        uxx_conv_apply_c1b = uxx_conv_apply_c1b + wcx_conv_apply_c1 * __oldb_1
        wcy_conv_apply_c1b = wcy_conv_apply_c1b + uxy_conv_apply_c1 * __oldb_1
        uxy_conv_apply_c1b = uxy_conv_apply_c1b + wcy_conv_apply_c1 * __oldb_1
        ucy_conv_apply_c1 = pop!(ucy_conv_apply_c1_stack)
        __oldb_1 = ucy_conv_apply_c1b
        ucy_conv_apply_c1b = 0.0
        __cse_679 = 0.3333333333333333__oldb_1
        uyb[n1_conv_apply_c1] = uyb[n1_conv_apply_c1] + __cse_679
        uyb[n2_conv_apply_c1] = uyb[n2_conv_apply_c1] + __cse_679
        uyb[n3_conv_apply_c1] = uyb[n3_conv_apply_c1] + __cse_679
        ucx_conv_apply_c1 = pop!(ucx_conv_apply_c1_stack)
        __oldb_1 = ucx_conv_apply_c1b
        ucx_conv_apply_c1b = 0.0
        __cse_680 = 0.3333333333333333__oldb_1
        uxb[n1_conv_apply_c1] = uxb[n1_conv_apply_c1] + __cse_680
        uxb[n2_conv_apply_c1] = uxb[n2_conv_apply_c1] + __cse_680
        uxb[n3_conv_apply_c1] = uxb[n3_conv_apply_c1] + __cse_680
        uyy_conv_apply_c1 = pop!(uyy_conv_apply_c1_stack)
        __oldb_1 = uyy_conv_apply_c1b
        uyy_conv_apply_c1b = 0.0
        __cse_681 = uy[n1_conv_apply_c1]
        gy1b[c_conv_apply_c1, 1] = gy1b[c_conv_apply_c1, 1] + __cse_681 * __oldb_1
        uyb[n1_conv_apply_c1] = uyb[n1_conv_apply_c1] + __cse_659 * __oldb_1
        __cse_682 = uy[n2_conv_apply_c1]
        gy1b[c_conv_apply_c1, 2] = gy1b[c_conv_apply_c1, 2] + __cse_682 * __oldb_1
        uyb[n2_conv_apply_c1] = uyb[n2_conv_apply_c1] + __cse_654 * __oldb_1
        __cse_683 = uy[n3_conv_apply_c1]
        gy1b[c_conv_apply_c1, 3] = gy1b[c_conv_apply_c1, 3] + __cse_683 * __oldb_1
        uyb[n3_conv_apply_c1] = uyb[n3_conv_apply_c1] + __cse_649 * __oldb_1
        uyx_conv_apply_c1 = pop!(uyx_conv_apply_c1_stack)
        __oldb_1 = uyx_conv_apply_c1b
        uyx_conv_apply_c1b = 0.0
        gx1b[c_conv_apply_c1, 1] = gx1b[c_conv_apply_c1, 1] + __cse_681 * __oldb_1
        uyb[n1_conv_apply_c1] = uyb[n1_conv_apply_c1] + __cse_658 * __oldb_1
        gx1b[c_conv_apply_c1, 2] = gx1b[c_conv_apply_c1, 2] + __cse_682 * __oldb_1
        uyb[n2_conv_apply_c1] = uyb[n2_conv_apply_c1] + __cse_653 * __oldb_1
        gx1b[c_conv_apply_c1, 3] = gx1b[c_conv_apply_c1, 3] + __cse_683 * __oldb_1
        uyb[n3_conv_apply_c1] = uyb[n3_conv_apply_c1] + __cse_648 * __oldb_1
        uxy_conv_apply_c1 = pop!(uxy_conv_apply_c1_stack)
        __oldb_1 = uxy_conv_apply_c1b
        uxy_conv_apply_c1b = 0.0
        __cse_684 = ux[n1_conv_apply_c1]
        gy1b[c_conv_apply_c1, 1] = gy1b[c_conv_apply_c1, 1] + __cse_684 * __oldb_1
        uxb[n1_conv_apply_c1] = uxb[n1_conv_apply_c1] + __cse_659 * __oldb_1
        __cse_685 = ux[n2_conv_apply_c1]
        gy1b[c_conv_apply_c1, 2] = gy1b[c_conv_apply_c1, 2] + __cse_685 * __oldb_1
        uxb[n2_conv_apply_c1] = uxb[n2_conv_apply_c1] + __cse_654 * __oldb_1
        __cse_686 = ux[n3_conv_apply_c1]
        gy1b[c_conv_apply_c1, 3] = gy1b[c_conv_apply_c1, 3] + __cse_686 * __oldb_1
        uxb[n3_conv_apply_c1] = uxb[n3_conv_apply_c1] + __cse_649 * __oldb_1
        uxx_conv_apply_c1 = pop!(uxx_conv_apply_c1_stack)
        __oldb_1 = uxx_conv_apply_c1b
        uxx_conv_apply_c1b = 0.0
        gx1b[c_conv_apply_c1, 1] = gx1b[c_conv_apply_c1, 1] + __cse_684 * __oldb_1
        uxb[n1_conv_apply_c1] = uxb[n1_conv_apply_c1] + __cse_658 * __oldb_1
        gx1b[c_conv_apply_c1, 2] = gx1b[c_conv_apply_c1, 2] + __cse_685 * __oldb_1
        uxb[n2_conv_apply_c1] = uxb[n2_conv_apply_c1] + __cse_653 * __oldb_1
        gx1b[c_conv_apply_c1, 3] = gx1b[c_conv_apply_c1, 3] + __cse_686 * __oldb_1
        uxb[n3_conv_apply_c1] = uxb[n3_conv_apply_c1] + __cse_648 * __oldb_1
        divw_conv_apply_c1 = pop!(divw_conv_apply_c1_stack)
        __oldb_1 = divw_conv_apply_c1b
        divw_conv_apply_c1b = 0.0
        gx1b[c_conv_apply_c1, 1] = gx1b[c_conv_apply_c1, 1] + wx[n1_conv_apply_c1] * __oldb_1
        wxb[n1_conv_apply_c1] = wxb[n1_conv_apply_c1] + __cse_658 * __oldb_1
        gx1b[c_conv_apply_c1, 2] = gx1b[c_conv_apply_c1, 2] + wx[n2_conv_apply_c1] * __oldb_1
        wxb[n2_conv_apply_c1] = wxb[n2_conv_apply_c1] + __cse_653 * __oldb_1
        gx1b[c_conv_apply_c1, 3] = gx1b[c_conv_apply_c1, 3] + wx[n3_conv_apply_c1] * __oldb_1
        wxb[n3_conv_apply_c1] = wxb[n3_conv_apply_c1] + __cse_648 * __oldb_1
        gy1b[c_conv_apply_c1, 1] = gy1b[c_conv_apply_c1, 1] + wy[n1_conv_apply_c1] * __oldb_1
        wyb[n1_conv_apply_c1] = wyb[n1_conv_apply_c1] + __cse_659 * __oldb_1
        gy1b[c_conv_apply_c1, 2] = gy1b[c_conv_apply_c1, 2] + wy[n2_conv_apply_c1] * __oldb_1
        wyb[n2_conv_apply_c1] = wyb[n2_conv_apply_c1] + __cse_654 * __oldb_1
        gy1b[c_conv_apply_c1, 3] = gy1b[c_conv_apply_c1, 3] + wy[n3_conv_apply_c1] * __oldb_1
        wyb[n3_conv_apply_c1] = wyb[n3_conv_apply_c1] + __cse_649 * __oldb_1
        wcy_conv_apply_c1 = pop!(wcy_conv_apply_c1_stack)
        __oldb_1 = wcy_conv_apply_c1b
        wcy_conv_apply_c1b = 0.0
        __cse_687 = 0.3333333333333333__oldb_1
        wyb[n1_conv_apply_c1] = wyb[n1_conv_apply_c1] + __cse_687
        wyb[n2_conv_apply_c1] = wyb[n2_conv_apply_c1] + __cse_687
        wyb[n3_conv_apply_c1] = wyb[n3_conv_apply_c1] + __cse_687
        wcx_conv_apply_c1 = pop!(wcx_conv_apply_c1_stack)
        __oldb_1 = wcx_conv_apply_c1b
        wcx_conv_apply_c1b = 0.0
        __cse_688 = 0.3333333333333333__oldb_1
        wxb[n1_conv_apply_c1] = wxb[n1_conv_apply_c1] + __cse_688
        wxb[n2_conv_apply_c1] = wxb[n2_conv_apply_c1] + __cse_688
        wxb[n3_conv_apply_c1] = wxb[n3_conv_apply_c1] + __cse_688
        a_conv_apply_c1 = pop!(a_conv_apply_c1_stack)
        __oldb_1 = a_conv_apply_c1b
        a_conv_apply_c1b = 0.0
        area1b[c_conv_apply_c1] = area1b[c_conv_apply_c1] + __oldb_1
    end
    for i_conv_apply_c1 = __inl_conv_apply_1_12:-1:1
        cvyb[i_conv_apply_c1] = 0.0
        cvxb[i_conv_apply_c1] = 0.0
    end
    for i1 = 297:-1:1
        __oldb_0 = wyb[i1]
        wyb[i1] = 0.0
        ex1b = ex1b + uy[i1] * __oldb_0
        uyb[i1] = uyb[i1] + ex1 * __oldb_0
        ex2b = ex2b + uyo[i1] * __oldb_0
        uyob[i1] = uyob[i1] + ex2 * __oldb_0
        __oldb_0 = wxb[i1]
        wxb[i1] = 0.0
        ex1b = ex1b + ux[i1] * __oldb_0
        uxb[i1] = uxb[i1] + ex1 * __oldb_0
        ex2b = ex2b + uxo[i1] * __oldb_0
        uxob[i1] = uxob[i1] + ex2 * __oldb_0
    end
    __oldb_0 = b_vb
    b_vb = 0.0
    nub = nub + __oldb_0
    __oldb_0 = a_vb
    a_vb = 0.0
    bd0b = bd0b + (1.0 / dt) * __oldb_0
    dtb = dtb + -(bd0 / dt ^ 2) * __oldb_0
    __oldb_0 = epsvb
    epsvb = 0.0
    prmb[11] = prmb[11] + __oldb_0
    __oldb_0 = cstabb
    cstabb = 0.0
    prmb[10] = prmb[10] + __oldb_0
    __oldb_0 = chib
    chib = 0.0
    prmb[9] = prmb[9] + __oldb_0
    __oldb_0 = ampb
    ampb = 0.0
    prmb[8] = prmb[8] + __oldb_0
    __oldb_0 = ex2b
    ex2b = 0.0
    prmb[7] = prmb[7] + __oldb_0
    __oldb_0 = ex1b
    ex1b = 0.0
    prmb[6] = prmb[6] + __oldb_0
    __oldb_0 = bd2b
    bd2b = 0.0
    prmb[5] = prmb[5] + __oldb_0
    __oldb_0 = bd1b
    bd1b = 0.0
    prmb[4] = prmb[4] + __oldb_0
    __oldb_0 = bd0b
    bd0b = 0.0
    prmb[3] = prmb[3] + __oldb_0
    __oldb_0 = dtb
    dtb = 0.0
    prmb[2] = prmb[2] + __oldb_0
    __oldb_0 = nub
    nub = 0.0
    prmb[1] = prmb[1] + __oldb_0
    return (cratiob, cratio0b, rtolb, atolb)
end

function root_step(prm, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, c2v0, area0, gx0, gy0, m0, kd0, dg0, lv0, lp0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lv1, lp1, r1, e1, par1, vbx, vby, ux, uy, p, uxo, uyo, unx, uny, pn, wx, wy, cvx, cvy, gpx, gpy, fx, fy, sx, sy, dv, phi, fp, qx, qy, rnv, nitx, nity, nitp)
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
    for i1 = 1:297
        wx[i1] = ex1 * ux[i1] + ex2 * uxo[i1]
        wy[i1] = ex1 * uy[i1] + ex2 * uyo[i1]
    end
    __inl_conv_apply_1_11 = 512
    __inl_conv_apply_1_12 = 297
    for i_conv_apply_c1 = 1:__inl_conv_apply_1_12
        cvx[i_conv_apply_c1] = 0.0
        cvy[i_conv_apply_c1] = 0.0
    end
    for c_conv_apply_c1 = 1:__inl_conv_apply_1_11
        n1_conv_apply_c1 = c2v1[c_conv_apply_c1, 1]
        n2_conv_apply_c1 = c2v1[c_conv_apply_c1, 2]
        n3_conv_apply_c1 = c2v1[c_conv_apply_c1, 3]
        a_conv_apply_c1 = area1[c_conv_apply_c1]
        wcx_conv_apply_c1 = (wx[n1_conv_apply_c1] + wx[n2_conv_apply_c1] + wx[n3_conv_apply_c1]) / 3.0
        wcy_conv_apply_c1 = (wy[n1_conv_apply_c1] + wy[n2_conv_apply_c1] + wy[n3_conv_apply_c1]) / 3.0
        divw_conv_apply_c1 = gx1[c_conv_apply_c1, 1] * wx[n1_conv_apply_c1] + gx1[c_conv_apply_c1, 2] * wx[n2_conv_apply_c1] + gx1[c_conv_apply_c1, 3] * wx[n3_conv_apply_c1] + gy1[c_conv_apply_c1, 1] * wy[n1_conv_apply_c1] + gy1[c_conv_apply_c1, 2] * wy[n2_conv_apply_c1] + gy1[c_conv_apply_c1, 3] * wy[n3_conv_apply_c1]
        uxx_conv_apply_c1 = gx1[c_conv_apply_c1, 1] * ux[n1_conv_apply_c1] + gx1[c_conv_apply_c1, 2] * ux[n2_conv_apply_c1] + gx1[c_conv_apply_c1, 3] * ux[n3_conv_apply_c1]
        uxy_conv_apply_c1 = gy1[c_conv_apply_c1, 1] * ux[n1_conv_apply_c1] + gy1[c_conv_apply_c1, 2] * ux[n2_conv_apply_c1] + gy1[c_conv_apply_c1, 3] * ux[n3_conv_apply_c1]
        uyx_conv_apply_c1 = gx1[c_conv_apply_c1, 1] * uy[n1_conv_apply_c1] + gx1[c_conv_apply_c1, 2] * uy[n2_conv_apply_c1] + gx1[c_conv_apply_c1, 3] * uy[n3_conv_apply_c1]
        uyy_conv_apply_c1 = gy1[c_conv_apply_c1, 1] * uy[n1_conv_apply_c1] + gy1[c_conv_apply_c1, 2] * uy[n2_conv_apply_c1] + gy1[c_conv_apply_c1, 3] * uy[n3_conv_apply_c1]
        ucx_conv_apply_c1 = (ux[n1_conv_apply_c1] + ux[n2_conv_apply_c1] + ux[n3_conv_apply_c1]) / 3.0
        ucy_conv_apply_c1 = (uy[n1_conv_apply_c1] + uy[n2_conv_apply_c1] + uy[n3_conv_apply_c1]) / 3.0
        adx_conv_apply_c1 = wcx_conv_apply_c1 * uxx_conv_apply_c1 + wcy_conv_apply_c1 * uxy_conv_apply_c1
        ady_conv_apply_c1 = wcx_conv_apply_c1 * uyx_conv_apply_c1 + wcy_conv_apply_c1 * uyy_conv_apply_c1
        tx_conv_apply_c1 = (a_conv_apply_c1 / 3.0) * (adx_conv_apply_c1 + 0.5 * divw_conv_apply_c1 * ucx_conv_apply_c1)
        ty_conv_apply_c1 = (a_conv_apply_c1 / 3.0) * (ady_conv_apply_c1 + 0.5 * divw_conv_apply_c1 * ucy_conv_apply_c1)
        tau_conv_apply_c1 = (cstab * sqrt(2.0a_conv_apply_c1)) / sqrt(wcx_conv_apply_c1 * wcx_conv_apply_c1 + wcy_conv_apply_c1 * wcy_conv_apply_c1 + epsv)
        sx_conv_apply_c1 = tau_conv_apply_c1 * a_conv_apply_c1 * adx_conv_apply_c1
        sy_conv_apply_c1 = tau_conv_apply_c1 * a_conv_apply_c1 * ady_conv_apply_c1
        cvx[n1_conv_apply_c1] = cvx[n1_conv_apply_c1] + tx_conv_apply_c1 + sx_conv_apply_c1 * (wcx_conv_apply_c1 * gx1[c_conv_apply_c1, 1] + wcy_conv_apply_c1 * gy1[c_conv_apply_c1, 1])
        cvx[n2_conv_apply_c1] = cvx[n2_conv_apply_c1] + tx_conv_apply_c1 + sx_conv_apply_c1 * (wcx_conv_apply_c1 * gx1[c_conv_apply_c1, 2] + wcy_conv_apply_c1 * gy1[c_conv_apply_c1, 2])
        cvx[n3_conv_apply_c1] = cvx[n3_conv_apply_c1] + tx_conv_apply_c1 + sx_conv_apply_c1 * (wcx_conv_apply_c1 * gx1[c_conv_apply_c1, 3] + wcy_conv_apply_c1 * gy1[c_conv_apply_c1, 3])
        cvy[n1_conv_apply_c1] = cvy[n1_conv_apply_c1] + ty_conv_apply_c1 + sy_conv_apply_c1 * (wcx_conv_apply_c1 * gx1[c_conv_apply_c1, 1] + wcy_conv_apply_c1 * gy1[c_conv_apply_c1, 1])
        cvy[n2_conv_apply_c1] = cvy[n2_conv_apply_c1] + ty_conv_apply_c1 + sy_conv_apply_c1 * (wcx_conv_apply_c1 * gx1[c_conv_apply_c1, 2] + wcy_conv_apply_c1 * gy1[c_conv_apply_c1, 2])
        cvy[n3_conv_apply_c1] = cvy[n3_conv_apply_c1] + ty_conv_apply_c1 + sy_conv_apply_c1 * (wcx_conv_apply_c1 * gx1[c_conv_apply_c1, 3] + wcy_conv_apply_c1 * gy1[c_conv_apply_c1, 3])
    end
    __inl_grad_apply_2_6 = 512
    __inl_grad_apply_2_7 = 297
    for i_grad_apply_c2 = 1:__inl_grad_apply_2_7
        gpx[i_grad_apply_c2] = 0.0
        gpy[i_grad_apply_c2] = 0.0
    end
    for c_grad_apply_c2 = 1:__inl_grad_apply_2_6
        n1_grad_apply_c2 = c2v1[c_grad_apply_c2, 1]
        n2_grad_apply_c2 = c2v1[c_grad_apply_c2, 2]
        n3_grad_apply_c2 = c2v1[c_grad_apply_c2, 3]
        w_grad_apply_c2 = area1[c_grad_apply_c2] / 3.0
        px_grad_apply_c2 = gx1[c_grad_apply_c2, 1] * p[n1_grad_apply_c2] + gx1[c_grad_apply_c2, 2] * p[n2_grad_apply_c2] + gx1[c_grad_apply_c2, 3] * p[n3_grad_apply_c2]
        py_grad_apply_c2 = gy1[c_grad_apply_c2, 1] * p[n1_grad_apply_c2] + gy1[c_grad_apply_c2, 2] * p[n2_grad_apply_c2] + gy1[c_grad_apply_c2, 3] * p[n3_grad_apply_c2]
        gpx[n1_grad_apply_c2] = gpx[n1_grad_apply_c2] + w_grad_apply_c2 * px_grad_apply_c2
        gpx[n2_grad_apply_c2] = gpx[n2_grad_apply_c2] + w_grad_apply_c2 * px_grad_apply_c2
        gpx[n3_grad_apply_c2] = gpx[n3_grad_apply_c2] + w_grad_apply_c2 * px_grad_apply_c2
        gpy[n1_grad_apply_c2] = gpy[n1_grad_apply_c2] + w_grad_apply_c2 * py_grad_apply_c2
        gpy[n2_grad_apply_c2] = gpy[n2_grad_apply_c2] + w_grad_apply_c2 * py_grad_apply_c2
        gpy[n3_grad_apply_c2] = gpy[n3_grad_apply_c2] + w_grad_apply_c2 * py_grad_apply_c2
    end
    for i2 = 1:297
        fx[i2] = ((m1[i2] / dt) * (bd1 * ux[i2] + bd2 * uxo[i2]) - cvx[i2]) - gpx[i2]
        fy[i2] = ((m1[i2] / dt) * (bd1 * uy[i2] + bd2 * uyo[i2]) - cvy[i2]) - gpy[i2]
        sx[i2] = ux[i2]
        sy[i2] = uy[i2]
    end
    __inl_set_at_3_5 = 72
    for k_set_at_c3 = 1:__inl_set_at_3_5
        v_set_at_c3 = lv1[k_set_at_c3]
        sx[v_set_at_c3] = amp * vbx[k_set_at_c3]
    end
    __inl_set_at_4_5 = 72
    for k_set_at_c4 = 1:__inl_set_at_4_5
        v_set_at_c4 = lv1[k_set_at_c4]
        sy[v_set_at_c4] = amp * vby[k_set_at_c4]
    end
    __inl_diag_set_1_5_mg_vel_c5 = 85
    for i_diag_set_c1_mg_vel_c5 = 1:__inl_diag_set_1_5_mg_vel_c5
        dg0[i_diag_set_c1_mg_vel_c5] = a_v * m0[i_diag_set_c1_mg_vel_c5] + b_v * kd0[i_diag_set_c1_mg_vel_c5]
    end
    __inl_diag_set_2_5_mg_vel_c5 = 297
    for i_diag_set_c2_mg_vel_c5 = 1:__inl_diag_set_2_5_mg_vel_c5
        dg1[i_diag_set_c2_mg_vel_c5] = a_v * m1[i_diag_set_c2_mg_vel_c5] + b_v * kd1[i_diag_set_c2_mg_vel_c5]
    end
    __inl_zero_at_3_3_mg_vel_c5 = 72
    for k_zero_at_c3_mg_vel_c5 = 1:__inl_zero_at_3_3_mg_vel_c5
        v_zero_at_c3_mg_vel_c5 = lv1[k_zero_at_c3_mg_vel_c5]
        fx[v_zero_at_c3_mg_vel_c5] = 0.0
    end
    __inl_sqnorm_set_4_2_mg_vel_c5 = 297
    rnv[1] = 0.0
    for i_sqnorm_set_c4_mg_vel_c5 = 1:__inl_sqnorm_set_4_2_mg_vel_c5
        rnv[1] = rnv[1] + fx[i_sqnorm_set_c4_mg_vel_c5] * fx[i_sqnorm_set_c4_mg_vel_c5]
    end
    tolsq_mg_vel_c5 = rtol * rtol * rnv[1] + atol * atol
    __inl_residual_set_5_11_mg_vel_c5 = 72
    __inl_residual_set_5_12_mg_vel_c5 = 512
    __inl_residual_set_5_13_mg_vel_c5 = 297
    for i_helm_apply_c1_residual_set_c5_mg_vel_c5 = 1:__inl_residual_set_5_13_mg_vel_c5
        r1[i_helm_apply_c1_residual_set_c5_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c5_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c5_mg_vel_c5]
    end
    for c_helm_apply_c1_residual_set_c5_mg_vel_c5 = 1:__inl_residual_set_5_12_mg_vel_c5
        n1_helm_apply_c1_residual_set_c5_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1]
        n2_helm_apply_c1_residual_set_c5_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2]
        n3_helm_apply_c1_residual_set_c5_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3]
        ux_helm_apply_c1_residual_set_c5_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c5_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c5_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c5_mg_vel_c5]
        uy_helm_apply_c1_residual_set_c5_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c5_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c5_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c5_mg_vel_c5]
        w_helm_apply_c1_residual_set_c5_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c5_mg_vel_c5]
        r1[n1_helm_apply_c1_residual_set_c5_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c5_mg_vel_c5] + w_helm_apply_c1_residual_set_c5_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c5_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c5_mg_vel_c5)
        r1[n2_helm_apply_c1_residual_set_c5_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c5_mg_vel_c5] + w_helm_apply_c1_residual_set_c5_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c5_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c5_mg_vel_c5)
        r1[n3_helm_apply_c1_residual_set_c5_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c5_mg_vel_c5] + w_helm_apply_c1_residual_set_c5_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c5_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c5_mg_vel_c5)
    end
    for i_residual_set_c5_mg_vel_c5 = 1:__inl_residual_set_5_13_mg_vel_c5
        r1[i_residual_set_c5_mg_vel_c5] = fx[i_residual_set_c5_mg_vel_c5] - r1[i_residual_set_c5_mg_vel_c5]
    end
    for k_zero_at_c2_residual_set_c5_mg_vel_c5 = 1:__inl_residual_set_5_11_mg_vel_c5
        v_zero_at_c2_residual_set_c5_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c5_mg_vel_c5]
        r1[v_zero_at_c2_residual_set_c5_mg_vel_c5] = 0.0
    end
    __inl_sqnorm_set_6_2_mg_vel_c5 = 297
    rnv[1] = 0.0
    for i_sqnorm_set_c6_mg_vel_c5 = 1:__inl_sqnorm_set_6_2_mg_vel_c5
        rnv[1] = rnv[1] + r1[i_sqnorm_set_c6_mg_vel_c5] * r1[i_sqnorm_set_c6_mg_vel_c5]
    end
    rn_mg_vel_c5 = rnv[1]
    nitx[1] = 0.0
    for kk_mg_vel_c5 = 1:maxit
        if rn_mg_vel_c5 > tolsq_mg_vel_c5
            for sa1_mg_vel_c5 = 1:nu1
                __inl_cheb_sweep_7_3_mg_vel_c5 = lmax[2]
                __inl_cheb_sweep_7_17_mg_vel_c5 = 72
                __inl_cheb_sweep_7_18_mg_vel_c5 = 512
                __inl_cheb_sweep_7_19_mg_vel_c5 = 297
                lmin_cheb_sweep_c7_mg_vel_c5 = __inl_cheb_sweep_7_3_mg_vel_c5 / cratio
                theta_cheb_sweep_c7_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_7_3_mg_vel_c5 + lmin_cheb_sweep_c7_mg_vel_c5)
                delta_cheb_sweep_c7_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_7_3_mg_vel_c5 - lmin_cheb_sweep_c7_mg_vel_c5)
                sig_cheb_sweep_c7_mg_vel_c5 = theta_cheb_sweep_c7_mg_vel_c5 / delta_cheb_sweep_c7_mg_vel_c5
                rho_cheb_sweep_c7_mg_vel_c5 = 1.0 / sig_cheb_sweep_c7_mg_vel_c5
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_19_mg_vel_c5
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_18_mg_vel_c5
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c5)
                end
                for i_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_19_mg_vel_c5
                    r1[i_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = fx[i_residual_set_c1_cheb_sweep_c7_mg_vel_c5] - r1[i_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_17_mg_vel_c5
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c5]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c5] = 0.0
                end
                for i_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_19_mg_vel_c5
                    e1[i_cheb_sweep_c7_mg_vel_c5] = r1[i_cheb_sweep_c7_mg_vel_c5] / (dg1[i_cheb_sweep_c7_mg_vel_c5] * theta_cheb_sweep_c7_mg_vel_c5)
                    sx[i_cheb_sweep_c7_mg_vel_c5] = sx[i_cheb_sweep_c7_mg_vel_c5] + e1[i_cheb_sweep_c7_mg_vel_c5]
                end
                for j_cheb_sweep_c7_mg_vel_c5 = 2:cdeg
                    rho1_cheb_sweep_c7_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c7_mg_vel_c5 - rho_cheb_sweep_c7_mg_vel_c5)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_19_mg_vel_c5
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_18_mg_vel_c5
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c5)
                    end
                    for i_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_19_mg_vel_c5
                        r1[i_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = fx[i_residual_set_c2_cheb_sweep_c7_mg_vel_c5] - r1[i_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_17_mg_vel_c5
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c5]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c5] = 0.0
                    end
                    for i2_cheb_sweep_c7_mg_vel_c5 = 1:__inl_cheb_sweep_7_19_mg_vel_c5
                        e1[i2_cheb_sweep_c7_mg_vel_c5] = rho1_cheb_sweep_c7_mg_vel_c5 * rho_cheb_sweep_c7_mg_vel_c5 * e1[i2_cheb_sweep_c7_mg_vel_c5] + (((2.0rho1_cheb_sweep_c7_mg_vel_c5) / delta_cheb_sweep_c7_mg_vel_c5) * r1[i2_cheb_sweep_c7_mg_vel_c5]) / dg1[i2_cheb_sweep_c7_mg_vel_c5]
                        sx[i2_cheb_sweep_c7_mg_vel_c5] = sx[i2_cheb_sweep_c7_mg_vel_c5] + e1[i2_cheb_sweep_c7_mg_vel_c5]
                    end
                    rho_cheb_sweep_c7_mg_vel_c5 = rho1_cheb_sweep_c7_mg_vel_c5
                end
            end
            __inl_residual_set_8_11_mg_vel_c5 = 72
            __inl_residual_set_8_12_mg_vel_c5 = 512
            __inl_residual_set_8_13_mg_vel_c5 = 297
            for i_helm_apply_c1_residual_set_c8_mg_vel_c5 = 1:__inl_residual_set_8_13_mg_vel_c5
                r1[i_helm_apply_c1_residual_set_c8_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c8_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c8_mg_vel_c5]
            end
            for c_helm_apply_c1_residual_set_c8_mg_vel_c5 = 1:__inl_residual_set_8_12_mg_vel_c5
                n1_helm_apply_c1_residual_set_c8_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1]
                n2_helm_apply_c1_residual_set_c8_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2]
                n3_helm_apply_c1_residual_set_c8_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3]
                ux_helm_apply_c1_residual_set_c8_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c8_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c8_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c8_mg_vel_c5]
                uy_helm_apply_c1_residual_set_c8_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c8_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c8_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c8_mg_vel_c5]
                w_helm_apply_c1_residual_set_c8_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c8_mg_vel_c5]
                r1[n1_helm_apply_c1_residual_set_c8_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c8_mg_vel_c5] + w_helm_apply_c1_residual_set_c8_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c8_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c8_mg_vel_c5)
                r1[n2_helm_apply_c1_residual_set_c8_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c8_mg_vel_c5] + w_helm_apply_c1_residual_set_c8_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c8_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c8_mg_vel_c5)
                r1[n3_helm_apply_c1_residual_set_c8_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c8_mg_vel_c5] + w_helm_apply_c1_residual_set_c8_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c8_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c8_mg_vel_c5)
            end
            for i_residual_set_c8_mg_vel_c5 = 1:__inl_residual_set_8_13_mg_vel_c5
                r1[i_residual_set_c8_mg_vel_c5] = fx[i_residual_set_c8_mg_vel_c5] - r1[i_residual_set_c8_mg_vel_c5]
            end
            for k_zero_at_c2_residual_set_c8_mg_vel_c5 = 1:__inl_residual_set_8_11_mg_vel_c5
                v_zero_at_c2_residual_set_c8_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c8_mg_vel_c5]
                r1[v_zero_at_c2_residual_set_c8_mg_vel_c5] = 0.0
            end
            __inl_restrict_to_9_3_mg_vel_c5 = 297
            __inl_restrict_to_9_4_mg_vel_c5 = 85
            for j_restrict_to_c9_mg_vel_c5 = 1:__inl_restrict_to_9_4_mg_vel_c5
                f0[j_restrict_to_c9_mg_vel_c5] = 0.0
            end
            for i_restrict_to_c9_mg_vel_c5 = 1:__inl_restrict_to_9_3_mg_vel_c5
                p1_restrict_to_c9_mg_vel_c5 = par1[i_restrict_to_c9_mg_vel_c5, 1]
                p2_restrict_to_c9_mg_vel_c5 = par1[i_restrict_to_c9_mg_vel_c5, 2]
                h_restrict_to_c9_mg_vel_c5 = 0.5 * r1[i_restrict_to_c9_mg_vel_c5]
                f0[p1_restrict_to_c9_mg_vel_c5] = f0[p1_restrict_to_c9_mg_vel_c5] + h_restrict_to_c9_mg_vel_c5
                f0[p2_restrict_to_c9_mg_vel_c5] = f0[p2_restrict_to_c9_mg_vel_c5] + h_restrict_to_c9_mg_vel_c5
            end
            __inl_zero_at_10_3_mg_vel_c5 = 36
            for k_zero_at_c10_mg_vel_c5 = 1:__inl_zero_at_10_3_mg_vel_c5
                v_zero_at_c10_mg_vel_c5 = lv0[k_zero_at_c10_mg_vel_c5]
                f0[v_zero_at_c10_mg_vel_c5] = 0.0
            end
            __inl_fill_zero_11_2_mg_vel_c5 = 85
            for i_fill_zero_c11_mg_vel_c5 = 1:__inl_fill_zero_11_2_mg_vel_c5
                u0[i_fill_zero_c11_mg_vel_c5] = 0.0
            end
            for sb2_mg_vel_c5 = 1:ncs
                __inl_cheb_sweep_12_3_mg_vel_c5 = lmax[1]
                __inl_cheb_sweep_12_17_mg_vel_c5 = 36
                __inl_cheb_sweep_12_18_mg_vel_c5 = 128
                __inl_cheb_sweep_12_19_mg_vel_c5 = 85
                lmin_cheb_sweep_c12_mg_vel_c5 = __inl_cheb_sweep_12_3_mg_vel_c5 / cratio0
                theta_cheb_sweep_c12_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_12_3_mg_vel_c5 + lmin_cheb_sweep_c12_mg_vel_c5)
                delta_cheb_sweep_c12_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_12_3_mg_vel_c5 - lmin_cheb_sweep_c12_mg_vel_c5)
                sig_cheb_sweep_c12_mg_vel_c5 = theta_cheb_sweep_c12_mg_vel_c5 / delta_cheb_sweep_c12_mg_vel_c5
                rho_cheb_sweep_c12_mg_vel_c5 = 1.0 / sig_cheb_sweep_c12_mg_vel_c5
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_19_mg_vel_c5
                    r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = a_v * m0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] * u0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_18_mg_vel_c5
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = b_v * area0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
                    r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
                    r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c5)
                end
                for i_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_19_mg_vel_c5
                    r0[i_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = f0[i_residual_set_c1_cheb_sweep_c12_mg_vel_c5] - r0[i_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_17_mg_vel_c5
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c5 = lv0[k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c5]
                    r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c5] = 0.0
                end
                for i_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_19_mg_vel_c5
                    e0[i_cheb_sweep_c12_mg_vel_c5] = r0[i_cheb_sweep_c12_mg_vel_c5] / (dg0[i_cheb_sweep_c12_mg_vel_c5] * theta_cheb_sweep_c12_mg_vel_c5)
                    u0[i_cheb_sweep_c12_mg_vel_c5] = u0[i_cheb_sweep_c12_mg_vel_c5] + e0[i_cheb_sweep_c12_mg_vel_c5]
                end
                for j_cheb_sweep_c12_mg_vel_c5 = 2:cdeg0
                    rho1_cheb_sweep_c12_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c12_mg_vel_c5 - rho_cheb_sweep_c12_mg_vel_c5)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_19_mg_vel_c5
                        r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = a_v * m0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] * u0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_18_mg_vel_c5
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = b_v * area0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
                        r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
                        r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c5)
                    end
                    for i_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_19_mg_vel_c5
                        r0[i_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = f0[i_residual_set_c2_cheb_sweep_c12_mg_vel_c5] - r0[i_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_17_mg_vel_c5
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c5 = lv0[k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c5]
                        r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c5] = 0.0
                    end
                    for i2_cheb_sweep_c12_mg_vel_c5 = 1:__inl_cheb_sweep_12_19_mg_vel_c5
                        e0[i2_cheb_sweep_c12_mg_vel_c5] = rho1_cheb_sweep_c12_mg_vel_c5 * rho_cheb_sweep_c12_mg_vel_c5 * e0[i2_cheb_sweep_c12_mg_vel_c5] + (((2.0rho1_cheb_sweep_c12_mg_vel_c5) / delta_cheb_sweep_c12_mg_vel_c5) * r0[i2_cheb_sweep_c12_mg_vel_c5]) / dg0[i2_cheb_sweep_c12_mg_vel_c5]
                        u0[i2_cheb_sweep_c12_mg_vel_c5] = u0[i2_cheb_sweep_c12_mg_vel_c5] + e0[i2_cheb_sweep_c12_mg_vel_c5]
                    end
                    rho_cheb_sweep_c12_mg_vel_c5 = rho1_cheb_sweep_c12_mg_vel_c5
                end
            end
            __inl_prolong_set_13_3_mg_vel_c5 = 297
            for i_prolong_set_c13_mg_vel_c5 = 1:__inl_prolong_set_13_3_mg_vel_c5
                p1_prolong_set_c13_mg_vel_c5 = par1[i_prolong_set_c13_mg_vel_c5, 1]
                p2_prolong_set_c13_mg_vel_c5 = par1[i_prolong_set_c13_mg_vel_c5, 2]
                e1[i_prolong_set_c13_mg_vel_c5] = 0.5 * (u0[p1_prolong_set_c13_mg_vel_c5] + u0[p2_prolong_set_c13_mg_vel_c5])
            end
            __inl_zero_at_14_3_mg_vel_c5 = 72
            for k_zero_at_c14_mg_vel_c5 = 1:__inl_zero_at_14_3_mg_vel_c5
                v_zero_at_c14_mg_vel_c5 = lv1[k_zero_at_c14_mg_vel_c5]
                e1[v_zero_at_c14_mg_vel_c5] = 0.0
            end
            __inl_add_to_15_3_mg_vel_c5 = 297
            for i_add_to_c15_mg_vel_c5 = 1:__inl_add_to_15_3_mg_vel_c5
                sx[i_add_to_c15_mg_vel_c5] = sx[i_add_to_c15_mg_vel_c5] + e1[i_add_to_c15_mg_vel_c5]
            end
            for sc3_mg_vel_c5 = 1:nu2
                __inl_cheb_sweep_16_3_mg_vel_c5 = lmax[2]
                __inl_cheb_sweep_16_17_mg_vel_c5 = 72
                __inl_cheb_sweep_16_18_mg_vel_c5 = 512
                __inl_cheb_sweep_16_19_mg_vel_c5 = 297
                lmin_cheb_sweep_c16_mg_vel_c5 = __inl_cheb_sweep_16_3_mg_vel_c5 / cratio
                theta_cheb_sweep_c16_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_16_3_mg_vel_c5 + lmin_cheb_sweep_c16_mg_vel_c5)
                delta_cheb_sweep_c16_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_16_3_mg_vel_c5 - lmin_cheb_sweep_c16_mg_vel_c5)
                sig_cheb_sweep_c16_mg_vel_c5 = theta_cheb_sweep_c16_mg_vel_c5 / delta_cheb_sweep_c16_mg_vel_c5
                rho_cheb_sweep_c16_mg_vel_c5 = 1.0 / sig_cheb_sweep_c16_mg_vel_c5
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_19_mg_vel_c5
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_18_mg_vel_c5
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c5)
                end
                for i_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_19_mg_vel_c5
                    r1[i_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = fx[i_residual_set_c1_cheb_sweep_c16_mg_vel_c5] - r1[i_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_17_mg_vel_c5
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c5]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c5] = 0.0
                end
                for i_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_19_mg_vel_c5
                    e1[i_cheb_sweep_c16_mg_vel_c5] = r1[i_cheb_sweep_c16_mg_vel_c5] / (dg1[i_cheb_sweep_c16_mg_vel_c5] * theta_cheb_sweep_c16_mg_vel_c5)
                    sx[i_cheb_sweep_c16_mg_vel_c5] = sx[i_cheb_sweep_c16_mg_vel_c5] + e1[i_cheb_sweep_c16_mg_vel_c5]
                end
                for j_cheb_sweep_c16_mg_vel_c5 = 2:cdeg
                    rho1_cheb_sweep_c16_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c16_mg_vel_c5 - rho_cheb_sweep_c16_mg_vel_c5)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_19_mg_vel_c5
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_18_mg_vel_c5
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c5)
                    end
                    for i_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_19_mg_vel_c5
                        r1[i_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = fx[i_residual_set_c2_cheb_sweep_c16_mg_vel_c5] - r1[i_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_17_mg_vel_c5
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c5]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c5] = 0.0
                    end
                    for i2_cheb_sweep_c16_mg_vel_c5 = 1:__inl_cheb_sweep_16_19_mg_vel_c5
                        e1[i2_cheb_sweep_c16_mg_vel_c5] = rho1_cheb_sweep_c16_mg_vel_c5 * rho_cheb_sweep_c16_mg_vel_c5 * e1[i2_cheb_sweep_c16_mg_vel_c5] + (((2.0rho1_cheb_sweep_c16_mg_vel_c5) / delta_cheb_sweep_c16_mg_vel_c5) * r1[i2_cheb_sweep_c16_mg_vel_c5]) / dg1[i2_cheb_sweep_c16_mg_vel_c5]
                        sx[i2_cheb_sweep_c16_mg_vel_c5] = sx[i2_cheb_sweep_c16_mg_vel_c5] + e1[i2_cheb_sweep_c16_mg_vel_c5]
                    end
                    rho_cheb_sweep_c16_mg_vel_c5 = rho1_cheb_sweep_c16_mg_vel_c5
                end
            end
            __inl_residual_set_17_11_mg_vel_c5 = 72
            __inl_residual_set_17_12_mg_vel_c5 = 512
            __inl_residual_set_17_13_mg_vel_c5 = 297
            for i_helm_apply_c1_residual_set_c17_mg_vel_c5 = 1:__inl_residual_set_17_13_mg_vel_c5
                r1[i_helm_apply_c1_residual_set_c17_mg_vel_c5] = a_v * m1[i_helm_apply_c1_residual_set_c17_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c17_mg_vel_c5]
            end
            for c_helm_apply_c1_residual_set_c17_mg_vel_c5 = 1:__inl_residual_set_17_12_mg_vel_c5
                n1_helm_apply_c1_residual_set_c17_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1]
                n2_helm_apply_c1_residual_set_c17_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2]
                n3_helm_apply_c1_residual_set_c17_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3]
                ux_helm_apply_c1_residual_set_c17_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c17_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c17_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c17_mg_vel_c5]
                uy_helm_apply_c1_residual_set_c17_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c17_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c17_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c17_mg_vel_c5]
                w_helm_apply_c1_residual_set_c17_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c17_mg_vel_c5]
                r1[n1_helm_apply_c1_residual_set_c17_mg_vel_c5] = r1[n1_helm_apply_c1_residual_set_c17_mg_vel_c5] + w_helm_apply_c1_residual_set_c17_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c17_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c17_mg_vel_c5)
                r1[n2_helm_apply_c1_residual_set_c17_mg_vel_c5] = r1[n2_helm_apply_c1_residual_set_c17_mg_vel_c5] + w_helm_apply_c1_residual_set_c17_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c17_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c17_mg_vel_c5)
                r1[n3_helm_apply_c1_residual_set_c17_mg_vel_c5] = r1[n3_helm_apply_c1_residual_set_c17_mg_vel_c5] + w_helm_apply_c1_residual_set_c17_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c17_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c17_mg_vel_c5)
            end
            for i_residual_set_c17_mg_vel_c5 = 1:__inl_residual_set_17_13_mg_vel_c5
                r1[i_residual_set_c17_mg_vel_c5] = fx[i_residual_set_c17_mg_vel_c5] - r1[i_residual_set_c17_mg_vel_c5]
            end
            for k_zero_at_c2_residual_set_c17_mg_vel_c5 = 1:__inl_residual_set_17_11_mg_vel_c5
                v_zero_at_c2_residual_set_c17_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c17_mg_vel_c5]
                r1[v_zero_at_c2_residual_set_c17_mg_vel_c5] = 0.0
            end
            __inl_sqnorm_set_18_2_mg_vel_c5 = 297
            rnv[1] = 0.0
            for i_sqnorm_set_c18_mg_vel_c5 = 1:__inl_sqnorm_set_18_2_mg_vel_c5
                rnv[1] = rnv[1] + r1[i_sqnorm_set_c18_mg_vel_c5] * r1[i_sqnorm_set_c18_mg_vel_c5]
            end
            rn_mg_vel_c5 = rnv[1]
            nitx[1] = nitx[1] + 1.0
        end
    end
    __inl_diag_set_1_5_mg_vel_c6 = 85
    for i_diag_set_c1_mg_vel_c6 = 1:__inl_diag_set_1_5_mg_vel_c6
        dg0[i_diag_set_c1_mg_vel_c6] = a_v * m0[i_diag_set_c1_mg_vel_c6] + b_v * kd0[i_diag_set_c1_mg_vel_c6]
    end
    __inl_diag_set_2_5_mg_vel_c6 = 297
    for i_diag_set_c2_mg_vel_c6 = 1:__inl_diag_set_2_5_mg_vel_c6
        dg1[i_diag_set_c2_mg_vel_c6] = a_v * m1[i_diag_set_c2_mg_vel_c6] + b_v * kd1[i_diag_set_c2_mg_vel_c6]
    end
    __inl_zero_at_3_3_mg_vel_c6 = 72
    for k_zero_at_c3_mg_vel_c6 = 1:__inl_zero_at_3_3_mg_vel_c6
        v_zero_at_c3_mg_vel_c6 = lv1[k_zero_at_c3_mg_vel_c6]
        fy[v_zero_at_c3_mg_vel_c6] = 0.0
    end
    __inl_sqnorm_set_4_2_mg_vel_c6 = 297
    rnv[1] = 0.0
    for i_sqnorm_set_c4_mg_vel_c6 = 1:__inl_sqnorm_set_4_2_mg_vel_c6
        rnv[1] = rnv[1] + fy[i_sqnorm_set_c4_mg_vel_c6] * fy[i_sqnorm_set_c4_mg_vel_c6]
    end
    tolsq_mg_vel_c6 = rtol * rtol * rnv[1] + atol * atol
    __inl_residual_set_5_11_mg_vel_c6 = 72
    __inl_residual_set_5_12_mg_vel_c6 = 512
    __inl_residual_set_5_13_mg_vel_c6 = 297
    for i_helm_apply_c1_residual_set_c5_mg_vel_c6 = 1:__inl_residual_set_5_13_mg_vel_c6
        r1[i_helm_apply_c1_residual_set_c5_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c5_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c5_mg_vel_c6]
    end
    for c_helm_apply_c1_residual_set_c5_mg_vel_c6 = 1:__inl_residual_set_5_12_mg_vel_c6
        n1_helm_apply_c1_residual_set_c5_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1]
        n2_helm_apply_c1_residual_set_c5_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2]
        n3_helm_apply_c1_residual_set_c5_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3]
        ux_helm_apply_c1_residual_set_c5_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c5_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c5_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c5_mg_vel_c6]
        uy_helm_apply_c1_residual_set_c5_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c5_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c5_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c5_mg_vel_c6]
        w_helm_apply_c1_residual_set_c5_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c5_mg_vel_c6]
        r1[n1_helm_apply_c1_residual_set_c5_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c5_mg_vel_c6] + w_helm_apply_c1_residual_set_c5_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c5_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c5_mg_vel_c6)
        r1[n2_helm_apply_c1_residual_set_c5_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c5_mg_vel_c6] + w_helm_apply_c1_residual_set_c5_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c5_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c5_mg_vel_c6)
        r1[n3_helm_apply_c1_residual_set_c5_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c5_mg_vel_c6] + w_helm_apply_c1_residual_set_c5_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c5_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c5_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c5_mg_vel_c6)
    end
    for i_residual_set_c5_mg_vel_c6 = 1:__inl_residual_set_5_13_mg_vel_c6
        r1[i_residual_set_c5_mg_vel_c6] = fy[i_residual_set_c5_mg_vel_c6] - r1[i_residual_set_c5_mg_vel_c6]
    end
    for k_zero_at_c2_residual_set_c5_mg_vel_c6 = 1:__inl_residual_set_5_11_mg_vel_c6
        v_zero_at_c2_residual_set_c5_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c5_mg_vel_c6]
        r1[v_zero_at_c2_residual_set_c5_mg_vel_c6] = 0.0
    end
    __inl_sqnorm_set_6_2_mg_vel_c6 = 297
    rnv[1] = 0.0
    for i_sqnorm_set_c6_mg_vel_c6 = 1:__inl_sqnorm_set_6_2_mg_vel_c6
        rnv[1] = rnv[1] + r1[i_sqnorm_set_c6_mg_vel_c6] * r1[i_sqnorm_set_c6_mg_vel_c6]
    end
    rn_mg_vel_c6 = rnv[1]
    nity[1] = 0.0
    for kk_mg_vel_c6 = 1:maxit
        if rn_mg_vel_c6 > tolsq_mg_vel_c6
            for sa1_mg_vel_c6 = 1:nu1
                __inl_cheb_sweep_7_3_mg_vel_c6 = lmax[2]
                __inl_cheb_sweep_7_17_mg_vel_c6 = 72
                __inl_cheb_sweep_7_18_mg_vel_c6 = 512
                __inl_cheb_sweep_7_19_mg_vel_c6 = 297
                lmin_cheb_sweep_c7_mg_vel_c6 = __inl_cheb_sweep_7_3_mg_vel_c6 / cratio
                theta_cheb_sweep_c7_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_7_3_mg_vel_c6 + lmin_cheb_sweep_c7_mg_vel_c6)
                delta_cheb_sweep_c7_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_7_3_mg_vel_c6 - lmin_cheb_sweep_c7_mg_vel_c6)
                sig_cheb_sweep_c7_mg_vel_c6 = theta_cheb_sweep_c7_mg_vel_c6 / delta_cheb_sweep_c7_mg_vel_c6
                rho_cheb_sweep_c7_mg_vel_c6 = 1.0 / sig_cheb_sweep_c7_mg_vel_c6
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_19_mg_vel_c6
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_18_mg_vel_c6
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_vel_c6)
                end
                for i_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_19_mg_vel_c6
                    r1[i_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = fy[i_residual_set_c1_cheb_sweep_c7_mg_vel_c6] - r1[i_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_17_mg_vel_c6
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c6]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_vel_c6] = 0.0
                end
                for i_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_19_mg_vel_c6
                    e1[i_cheb_sweep_c7_mg_vel_c6] = r1[i_cheb_sweep_c7_mg_vel_c6] / (dg1[i_cheb_sweep_c7_mg_vel_c6] * theta_cheb_sweep_c7_mg_vel_c6)
                    sy[i_cheb_sweep_c7_mg_vel_c6] = sy[i_cheb_sweep_c7_mg_vel_c6] + e1[i_cheb_sweep_c7_mg_vel_c6]
                end
                for j_cheb_sweep_c7_mg_vel_c6 = 2:cdeg
                    rho1_cheb_sweep_c7_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c7_mg_vel_c6 - rho_cheb_sweep_c7_mg_vel_c6)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_19_mg_vel_c6
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_18_mg_vel_c6
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_vel_c6)
                    end
                    for i_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_19_mg_vel_c6
                        r1[i_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = fy[i_residual_set_c2_cheb_sweep_c7_mg_vel_c6] - r1[i_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_17_mg_vel_c6
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c6]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_vel_c6] = 0.0
                    end
                    for i2_cheb_sweep_c7_mg_vel_c6 = 1:__inl_cheb_sweep_7_19_mg_vel_c6
                        e1[i2_cheb_sweep_c7_mg_vel_c6] = rho1_cheb_sweep_c7_mg_vel_c6 * rho_cheb_sweep_c7_mg_vel_c6 * e1[i2_cheb_sweep_c7_mg_vel_c6] + (((2.0rho1_cheb_sweep_c7_mg_vel_c6) / delta_cheb_sweep_c7_mg_vel_c6) * r1[i2_cheb_sweep_c7_mg_vel_c6]) / dg1[i2_cheb_sweep_c7_mg_vel_c6]
                        sy[i2_cheb_sweep_c7_mg_vel_c6] = sy[i2_cheb_sweep_c7_mg_vel_c6] + e1[i2_cheb_sweep_c7_mg_vel_c6]
                    end
                    rho_cheb_sweep_c7_mg_vel_c6 = rho1_cheb_sweep_c7_mg_vel_c6
                end
            end
            __inl_residual_set_8_11_mg_vel_c6 = 72
            __inl_residual_set_8_12_mg_vel_c6 = 512
            __inl_residual_set_8_13_mg_vel_c6 = 297
            for i_helm_apply_c1_residual_set_c8_mg_vel_c6 = 1:__inl_residual_set_8_13_mg_vel_c6
                r1[i_helm_apply_c1_residual_set_c8_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c8_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c8_mg_vel_c6]
            end
            for c_helm_apply_c1_residual_set_c8_mg_vel_c6 = 1:__inl_residual_set_8_12_mg_vel_c6
                n1_helm_apply_c1_residual_set_c8_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1]
                n2_helm_apply_c1_residual_set_c8_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2]
                n3_helm_apply_c1_residual_set_c8_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3]
                ux_helm_apply_c1_residual_set_c8_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c8_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c8_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c8_mg_vel_c6]
                uy_helm_apply_c1_residual_set_c8_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c8_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c8_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c8_mg_vel_c6]
                w_helm_apply_c1_residual_set_c8_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c8_mg_vel_c6]
                r1[n1_helm_apply_c1_residual_set_c8_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c8_mg_vel_c6] + w_helm_apply_c1_residual_set_c8_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c8_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c8_mg_vel_c6)
                r1[n2_helm_apply_c1_residual_set_c8_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c8_mg_vel_c6] + w_helm_apply_c1_residual_set_c8_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c8_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c8_mg_vel_c6)
                r1[n3_helm_apply_c1_residual_set_c8_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c8_mg_vel_c6] + w_helm_apply_c1_residual_set_c8_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c8_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c8_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c8_mg_vel_c6)
            end
            for i_residual_set_c8_mg_vel_c6 = 1:__inl_residual_set_8_13_mg_vel_c6
                r1[i_residual_set_c8_mg_vel_c6] = fy[i_residual_set_c8_mg_vel_c6] - r1[i_residual_set_c8_mg_vel_c6]
            end
            for k_zero_at_c2_residual_set_c8_mg_vel_c6 = 1:__inl_residual_set_8_11_mg_vel_c6
                v_zero_at_c2_residual_set_c8_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c8_mg_vel_c6]
                r1[v_zero_at_c2_residual_set_c8_mg_vel_c6] = 0.0
            end
            __inl_restrict_to_9_3_mg_vel_c6 = 297
            __inl_restrict_to_9_4_mg_vel_c6 = 85
            for j_restrict_to_c9_mg_vel_c6 = 1:__inl_restrict_to_9_4_mg_vel_c6
                f0[j_restrict_to_c9_mg_vel_c6] = 0.0
            end
            for i_restrict_to_c9_mg_vel_c6 = 1:__inl_restrict_to_9_3_mg_vel_c6
                p1_restrict_to_c9_mg_vel_c6 = par1[i_restrict_to_c9_mg_vel_c6, 1]
                p2_restrict_to_c9_mg_vel_c6 = par1[i_restrict_to_c9_mg_vel_c6, 2]
                h_restrict_to_c9_mg_vel_c6 = 0.5 * r1[i_restrict_to_c9_mg_vel_c6]
                f0[p1_restrict_to_c9_mg_vel_c6] = f0[p1_restrict_to_c9_mg_vel_c6] + h_restrict_to_c9_mg_vel_c6
                f0[p2_restrict_to_c9_mg_vel_c6] = f0[p2_restrict_to_c9_mg_vel_c6] + h_restrict_to_c9_mg_vel_c6
            end
            __inl_zero_at_10_3_mg_vel_c6 = 36
            for k_zero_at_c10_mg_vel_c6 = 1:__inl_zero_at_10_3_mg_vel_c6
                v_zero_at_c10_mg_vel_c6 = lv0[k_zero_at_c10_mg_vel_c6]
                f0[v_zero_at_c10_mg_vel_c6] = 0.0
            end
            __inl_fill_zero_11_2_mg_vel_c6 = 85
            for i_fill_zero_c11_mg_vel_c6 = 1:__inl_fill_zero_11_2_mg_vel_c6
                u0[i_fill_zero_c11_mg_vel_c6] = 0.0
            end
            for sb2_mg_vel_c6 = 1:ncs
                __inl_cheb_sweep_12_3_mg_vel_c6 = lmax[1]
                __inl_cheb_sweep_12_17_mg_vel_c6 = 36
                __inl_cheb_sweep_12_18_mg_vel_c6 = 128
                __inl_cheb_sweep_12_19_mg_vel_c6 = 85
                lmin_cheb_sweep_c12_mg_vel_c6 = __inl_cheb_sweep_12_3_mg_vel_c6 / cratio0
                theta_cheb_sweep_c12_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_12_3_mg_vel_c6 + lmin_cheb_sweep_c12_mg_vel_c6)
                delta_cheb_sweep_c12_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_12_3_mg_vel_c6 - lmin_cheb_sweep_c12_mg_vel_c6)
                sig_cheb_sweep_c12_mg_vel_c6 = theta_cheb_sweep_c12_mg_vel_c6 / delta_cheb_sweep_c12_mg_vel_c6
                rho_cheb_sweep_c12_mg_vel_c6 = 1.0 / sig_cheb_sweep_c12_mg_vel_c6
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_19_mg_vel_c6
                    r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = a_v * m0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] * u0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_18_mg_vel_c6
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = b_v * area0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
                    r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
                    r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_vel_c6)
                end
                for i_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_19_mg_vel_c6
                    r0[i_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = f0[i_residual_set_c1_cheb_sweep_c12_mg_vel_c6] - r0[i_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_17_mg_vel_c6
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c6 = lv0[k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c6]
                    r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_vel_c6] = 0.0
                end
                for i_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_19_mg_vel_c6
                    e0[i_cheb_sweep_c12_mg_vel_c6] = r0[i_cheb_sweep_c12_mg_vel_c6] / (dg0[i_cheb_sweep_c12_mg_vel_c6] * theta_cheb_sweep_c12_mg_vel_c6)
                    u0[i_cheb_sweep_c12_mg_vel_c6] = u0[i_cheb_sweep_c12_mg_vel_c6] + e0[i_cheb_sweep_c12_mg_vel_c6]
                end
                for j_cheb_sweep_c12_mg_vel_c6 = 2:cdeg0
                    rho1_cheb_sweep_c12_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c12_mg_vel_c6 - rho_cheb_sweep_c12_mg_vel_c6)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_19_mg_vel_c6
                        r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = a_v * m0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] * u0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_18_mg_vel_c6
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = b_v * area0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
                        r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
                        r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_vel_c6)
                    end
                    for i_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_19_mg_vel_c6
                        r0[i_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = f0[i_residual_set_c2_cheb_sweep_c12_mg_vel_c6] - r0[i_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_17_mg_vel_c6
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c6 = lv0[k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c6]
                        r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_vel_c6] = 0.0
                    end
                    for i2_cheb_sweep_c12_mg_vel_c6 = 1:__inl_cheb_sweep_12_19_mg_vel_c6
                        e0[i2_cheb_sweep_c12_mg_vel_c6] = rho1_cheb_sweep_c12_mg_vel_c6 * rho_cheb_sweep_c12_mg_vel_c6 * e0[i2_cheb_sweep_c12_mg_vel_c6] + (((2.0rho1_cheb_sweep_c12_mg_vel_c6) / delta_cheb_sweep_c12_mg_vel_c6) * r0[i2_cheb_sweep_c12_mg_vel_c6]) / dg0[i2_cheb_sweep_c12_mg_vel_c6]
                        u0[i2_cheb_sweep_c12_mg_vel_c6] = u0[i2_cheb_sweep_c12_mg_vel_c6] + e0[i2_cheb_sweep_c12_mg_vel_c6]
                    end
                    rho_cheb_sweep_c12_mg_vel_c6 = rho1_cheb_sweep_c12_mg_vel_c6
                end
            end
            __inl_prolong_set_13_3_mg_vel_c6 = 297
            for i_prolong_set_c13_mg_vel_c6 = 1:__inl_prolong_set_13_3_mg_vel_c6
                p1_prolong_set_c13_mg_vel_c6 = par1[i_prolong_set_c13_mg_vel_c6, 1]
                p2_prolong_set_c13_mg_vel_c6 = par1[i_prolong_set_c13_mg_vel_c6, 2]
                e1[i_prolong_set_c13_mg_vel_c6] = 0.5 * (u0[p1_prolong_set_c13_mg_vel_c6] + u0[p2_prolong_set_c13_mg_vel_c6])
            end
            __inl_zero_at_14_3_mg_vel_c6 = 72
            for k_zero_at_c14_mg_vel_c6 = 1:__inl_zero_at_14_3_mg_vel_c6
                v_zero_at_c14_mg_vel_c6 = lv1[k_zero_at_c14_mg_vel_c6]
                e1[v_zero_at_c14_mg_vel_c6] = 0.0
            end
            __inl_add_to_15_3_mg_vel_c6 = 297
            for i_add_to_c15_mg_vel_c6 = 1:__inl_add_to_15_3_mg_vel_c6
                sy[i_add_to_c15_mg_vel_c6] = sy[i_add_to_c15_mg_vel_c6] + e1[i_add_to_c15_mg_vel_c6]
            end
            for sc3_mg_vel_c6 = 1:nu2
                __inl_cheb_sweep_16_3_mg_vel_c6 = lmax[2]
                __inl_cheb_sweep_16_17_mg_vel_c6 = 72
                __inl_cheb_sweep_16_18_mg_vel_c6 = 512
                __inl_cheb_sweep_16_19_mg_vel_c6 = 297
                lmin_cheb_sweep_c16_mg_vel_c6 = __inl_cheb_sweep_16_3_mg_vel_c6 / cratio
                theta_cheb_sweep_c16_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_16_3_mg_vel_c6 + lmin_cheb_sweep_c16_mg_vel_c6)
                delta_cheb_sweep_c16_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_16_3_mg_vel_c6 - lmin_cheb_sweep_c16_mg_vel_c6)
                sig_cheb_sweep_c16_mg_vel_c6 = theta_cheb_sweep_c16_mg_vel_c6 / delta_cheb_sweep_c16_mg_vel_c6
                rho_cheb_sweep_c16_mg_vel_c6 = 1.0 / sig_cheb_sweep_c16_mg_vel_c6
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_19_mg_vel_c6
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_18_mg_vel_c6
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_vel_c6)
                end
                for i_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_19_mg_vel_c6
                    r1[i_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = fy[i_residual_set_c1_cheb_sweep_c16_mg_vel_c6] - r1[i_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_17_mg_vel_c6
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c6]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_vel_c6] = 0.0
                end
                for i_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_19_mg_vel_c6
                    e1[i_cheb_sweep_c16_mg_vel_c6] = r1[i_cheb_sweep_c16_mg_vel_c6] / (dg1[i_cheb_sweep_c16_mg_vel_c6] * theta_cheb_sweep_c16_mg_vel_c6)
                    sy[i_cheb_sweep_c16_mg_vel_c6] = sy[i_cheb_sweep_c16_mg_vel_c6] + e1[i_cheb_sweep_c16_mg_vel_c6]
                end
                for j_cheb_sweep_c16_mg_vel_c6 = 2:cdeg
                    rho1_cheb_sweep_c16_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c16_mg_vel_c6 - rho_cheb_sweep_c16_mg_vel_c6)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_19_mg_vel_c6
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_18_mg_vel_c6
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_vel_c6)
                    end
                    for i_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_19_mg_vel_c6
                        r1[i_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = fy[i_residual_set_c2_cheb_sweep_c16_mg_vel_c6] - r1[i_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_17_mg_vel_c6
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c6]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_vel_c6] = 0.0
                    end
                    for i2_cheb_sweep_c16_mg_vel_c6 = 1:__inl_cheb_sweep_16_19_mg_vel_c6
                        e1[i2_cheb_sweep_c16_mg_vel_c6] = rho1_cheb_sweep_c16_mg_vel_c6 * rho_cheb_sweep_c16_mg_vel_c6 * e1[i2_cheb_sweep_c16_mg_vel_c6] + (((2.0rho1_cheb_sweep_c16_mg_vel_c6) / delta_cheb_sweep_c16_mg_vel_c6) * r1[i2_cheb_sweep_c16_mg_vel_c6]) / dg1[i2_cheb_sweep_c16_mg_vel_c6]
                        sy[i2_cheb_sweep_c16_mg_vel_c6] = sy[i2_cheb_sweep_c16_mg_vel_c6] + e1[i2_cheb_sweep_c16_mg_vel_c6]
                    end
                    rho_cheb_sweep_c16_mg_vel_c6 = rho1_cheb_sweep_c16_mg_vel_c6
                end
            end
            __inl_residual_set_17_11_mg_vel_c6 = 72
            __inl_residual_set_17_12_mg_vel_c6 = 512
            __inl_residual_set_17_13_mg_vel_c6 = 297
            for i_helm_apply_c1_residual_set_c17_mg_vel_c6 = 1:__inl_residual_set_17_13_mg_vel_c6
                r1[i_helm_apply_c1_residual_set_c17_mg_vel_c6] = a_v * m1[i_helm_apply_c1_residual_set_c17_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c17_mg_vel_c6]
            end
            for c_helm_apply_c1_residual_set_c17_mg_vel_c6 = 1:__inl_residual_set_17_12_mg_vel_c6
                n1_helm_apply_c1_residual_set_c17_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1]
                n2_helm_apply_c1_residual_set_c17_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2]
                n3_helm_apply_c1_residual_set_c17_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3]
                ux_helm_apply_c1_residual_set_c17_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c17_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c17_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c17_mg_vel_c6]
                uy_helm_apply_c1_residual_set_c17_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c17_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c17_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c17_mg_vel_c6]
                w_helm_apply_c1_residual_set_c17_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c17_mg_vel_c6]
                r1[n1_helm_apply_c1_residual_set_c17_mg_vel_c6] = r1[n1_helm_apply_c1_residual_set_c17_mg_vel_c6] + w_helm_apply_c1_residual_set_c17_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c17_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c17_mg_vel_c6)
                r1[n2_helm_apply_c1_residual_set_c17_mg_vel_c6] = r1[n2_helm_apply_c1_residual_set_c17_mg_vel_c6] + w_helm_apply_c1_residual_set_c17_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c17_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c17_mg_vel_c6)
                r1[n3_helm_apply_c1_residual_set_c17_mg_vel_c6] = r1[n3_helm_apply_c1_residual_set_c17_mg_vel_c6] + w_helm_apply_c1_residual_set_c17_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c17_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c17_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c17_mg_vel_c6)
            end
            for i_residual_set_c17_mg_vel_c6 = 1:__inl_residual_set_17_13_mg_vel_c6
                r1[i_residual_set_c17_mg_vel_c6] = fy[i_residual_set_c17_mg_vel_c6] - r1[i_residual_set_c17_mg_vel_c6]
            end
            for k_zero_at_c2_residual_set_c17_mg_vel_c6 = 1:__inl_residual_set_17_11_mg_vel_c6
                v_zero_at_c2_residual_set_c17_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c17_mg_vel_c6]
                r1[v_zero_at_c2_residual_set_c17_mg_vel_c6] = 0.0
            end
            __inl_sqnorm_set_18_2_mg_vel_c6 = 297
            rnv[1] = 0.0
            for i_sqnorm_set_c18_mg_vel_c6 = 1:__inl_sqnorm_set_18_2_mg_vel_c6
                rnv[1] = rnv[1] + r1[i_sqnorm_set_c18_mg_vel_c6] * r1[i_sqnorm_set_c18_mg_vel_c6]
            end
            rn_mg_vel_c6 = rnv[1]
            nity[1] = nity[1] + 1.0
        end
    end
    __inl_div_apply_7_7 = 512
    __inl_div_apply_7_8 = 297
    for i_div_apply_c7 = 1:__inl_div_apply_7_8
        dv[i_div_apply_c7] = 0.0
    end
    for c_div_apply_c7 = 1:__inl_div_apply_7_7
        n1_div_apply_c7 = c2v1[c_div_apply_c7, 1]
        n2_div_apply_c7 = c2v1[c_div_apply_c7, 2]
        n3_div_apply_c7 = c2v1[c_div_apply_c7, 3]
        w_div_apply_c7 = area1[c_div_apply_c7] / 3.0
        d_div_apply_c7 = gx1[c_div_apply_c7, 1] * sx[n1_div_apply_c7] + gx1[c_div_apply_c7, 2] * sx[n2_div_apply_c7] + gx1[c_div_apply_c7, 3] * sx[n3_div_apply_c7] + gy1[c_div_apply_c7, 1] * sy[n1_div_apply_c7] + gy1[c_div_apply_c7, 2] * sy[n2_div_apply_c7] + gy1[c_div_apply_c7, 3] * sy[n3_div_apply_c7]
        dv[n1_div_apply_c7] = dv[n1_div_apply_c7] + w_div_apply_c7 * d_div_apply_c7
        dv[n2_div_apply_c7] = dv[n2_div_apply_c7] + w_div_apply_c7 * d_div_apply_c7
        dv[n3_div_apply_c7] = dv[n3_div_apply_c7] + w_div_apply_c7 * d_div_apply_c7
    end
    for i3 = 1:297
        fp[i3] = (-bd0 / dt) * dv[i3]
        phi[i3] = 0.0
    end
    __inl_mg_prs_8_1 = 0.0
    __inl_mg_prs_8_2 = 1.0
    __inl_diag_set_1_5_mg_prs_c8 = 85
    for i_diag_set_c1_mg_prs_c8 = 1:__inl_diag_set_1_5_mg_prs_c8
        dg0[i_diag_set_c1_mg_prs_c8] = __inl_mg_prs_8_1 * m0[i_diag_set_c1_mg_prs_c8] + __inl_mg_prs_8_2 * kd0[i_diag_set_c1_mg_prs_c8]
    end
    __inl_diag_set_2_5_mg_prs_c8 = 297
    for i_diag_set_c2_mg_prs_c8 = 1:__inl_diag_set_2_5_mg_prs_c8
        dg1[i_diag_set_c2_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_diag_set_c2_mg_prs_c8] + __inl_mg_prs_8_2 * kd1[i_diag_set_c2_mg_prs_c8]
    end
    __inl_zero_at_3_3_mg_prs_c8 = 8
    for k_zero_at_c3_mg_prs_c8 = 1:__inl_zero_at_3_3_mg_prs_c8
        v_zero_at_c3_mg_prs_c8 = lp1[k_zero_at_c3_mg_prs_c8]
        fp[v_zero_at_c3_mg_prs_c8] = 0.0
    end
    __inl_sqnorm_set_4_2_mg_prs_c8 = 297
    rnv[1] = 0.0
    for i_sqnorm_set_c4_mg_prs_c8 = 1:__inl_sqnorm_set_4_2_mg_prs_c8
        rnv[1] = rnv[1] + fp[i_sqnorm_set_c4_mg_prs_c8] * fp[i_sqnorm_set_c4_mg_prs_c8]
    end
    tolsq_mg_prs_c8 = rtol * rtol * rnv[1] + atol * atol
    __inl_residual_set_5_11_mg_prs_c8 = 8
    __inl_residual_set_5_12_mg_prs_c8 = 512
    __inl_residual_set_5_13_mg_prs_c8 = 297
    for i_helm_apply_c1_residual_set_c5_mg_prs_c8 = 1:__inl_residual_set_5_13_mg_prs_c8
        r1[i_helm_apply_c1_residual_set_c5_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c5_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c5_mg_prs_c8]
    end
    for c_helm_apply_c1_residual_set_c5_mg_prs_c8 = 1:__inl_residual_set_5_12_mg_prs_c8
        n1_helm_apply_c1_residual_set_c5_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1]
        n2_helm_apply_c1_residual_set_c5_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2]
        n3_helm_apply_c1_residual_set_c5_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3]
        ux_helm_apply_c1_residual_set_c5_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c5_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c5_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c5_mg_prs_c8]
        uy_helm_apply_c1_residual_set_c5_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c5_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c5_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c5_mg_prs_c8]
        w_helm_apply_c1_residual_set_c5_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c5_mg_prs_c8]
        r1[n1_helm_apply_c1_residual_set_c5_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c5_mg_prs_c8] + w_helm_apply_c1_residual_set_c5_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c5_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c5_mg_prs_c8)
        r1[n2_helm_apply_c1_residual_set_c5_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c5_mg_prs_c8] + w_helm_apply_c1_residual_set_c5_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c5_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c5_mg_prs_c8)
        r1[n3_helm_apply_c1_residual_set_c5_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c5_mg_prs_c8] + w_helm_apply_c1_residual_set_c5_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c5_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c5_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c5_mg_prs_c8)
    end
    for i_residual_set_c5_mg_prs_c8 = 1:__inl_residual_set_5_13_mg_prs_c8
        r1[i_residual_set_c5_mg_prs_c8] = fp[i_residual_set_c5_mg_prs_c8] - r1[i_residual_set_c5_mg_prs_c8]
    end
    for k_zero_at_c2_residual_set_c5_mg_prs_c8 = 1:__inl_residual_set_5_11_mg_prs_c8
        v_zero_at_c2_residual_set_c5_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c5_mg_prs_c8]
        r1[v_zero_at_c2_residual_set_c5_mg_prs_c8] = 0.0
    end
    __inl_sqnorm_set_6_2_mg_prs_c8 = 297
    rnv[1] = 0.0
    for i_sqnorm_set_c6_mg_prs_c8 = 1:__inl_sqnorm_set_6_2_mg_prs_c8
        rnv[1] = rnv[1] + r1[i_sqnorm_set_c6_mg_prs_c8] * r1[i_sqnorm_set_c6_mg_prs_c8]
    end
    rn_mg_prs_c8 = rnv[1]
    nitp[1] = 0.0
    for kk_mg_prs_c8 = 1:maxit
        if rn_mg_prs_c8 > tolsq_mg_prs_c8
            for sa1_mg_prs_c8 = 1:nu1
                __inl_cheb_sweep_7_3_mg_prs_c8 = lmax[2]
                __inl_cheb_sweep_7_17_mg_prs_c8 = 8
                __inl_cheb_sweep_7_18_mg_prs_c8 = 512
                __inl_cheb_sweep_7_19_mg_prs_c8 = 297
                lmin_cheb_sweep_c7_mg_prs_c8 = __inl_cheb_sweep_7_3_mg_prs_c8 / cratio
                theta_cheb_sweep_c7_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_7_3_mg_prs_c8 + lmin_cheb_sweep_c7_mg_prs_c8)
                delta_cheb_sweep_c7_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_7_3_mg_prs_c8 - lmin_cheb_sweep_c7_mg_prs_c8)
                sig_cheb_sweep_c7_mg_prs_c8 = theta_cheb_sweep_c7_mg_prs_c8 / delta_cheb_sweep_c7_mg_prs_c8
                rho_cheb_sweep_c7_mg_prs_c8 = 1.0 / sig_cheb_sweep_c7_mg_prs_c8
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_19_mg_prs_c8
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_18_mg_prs_c8
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c7_mg_prs_c8)
                end
                for i_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_19_mg_prs_c8
                    r1[i_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = fp[i_residual_set_c1_cheb_sweep_c7_mg_prs_c8] - r1[i_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_17_mg_prs_c8
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_prs_c8]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c7_mg_prs_c8] = 0.0
                end
                for i_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_19_mg_prs_c8
                    e1[i_cheb_sweep_c7_mg_prs_c8] = r1[i_cheb_sweep_c7_mg_prs_c8] / (dg1[i_cheb_sweep_c7_mg_prs_c8] * theta_cheb_sweep_c7_mg_prs_c8)
                    phi[i_cheb_sweep_c7_mg_prs_c8] = phi[i_cheb_sweep_c7_mg_prs_c8] + e1[i_cheb_sweep_c7_mg_prs_c8]
                end
                for j_cheb_sweep_c7_mg_prs_c8 = 2:cdeg
                    rho1_cheb_sweep_c7_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c7_mg_prs_c8 - rho_cheb_sweep_c7_mg_prs_c8)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_19_mg_prs_c8
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_18_mg_prs_c8
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c7_mg_prs_c8)
                    end
                    for i_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_19_mg_prs_c8
                        r1[i_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = fp[i_residual_set_c2_cheb_sweep_c7_mg_prs_c8] - r1[i_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_17_mg_prs_c8
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_prs_c8]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c7_mg_prs_c8] = 0.0
                    end
                    for i2_cheb_sweep_c7_mg_prs_c8 = 1:__inl_cheb_sweep_7_19_mg_prs_c8
                        e1[i2_cheb_sweep_c7_mg_prs_c8] = rho1_cheb_sweep_c7_mg_prs_c8 * rho_cheb_sweep_c7_mg_prs_c8 * e1[i2_cheb_sweep_c7_mg_prs_c8] + (((2.0rho1_cheb_sweep_c7_mg_prs_c8) / delta_cheb_sweep_c7_mg_prs_c8) * r1[i2_cheb_sweep_c7_mg_prs_c8]) / dg1[i2_cheb_sweep_c7_mg_prs_c8]
                        phi[i2_cheb_sweep_c7_mg_prs_c8] = phi[i2_cheb_sweep_c7_mg_prs_c8] + e1[i2_cheb_sweep_c7_mg_prs_c8]
                    end
                    rho_cheb_sweep_c7_mg_prs_c8 = rho1_cheb_sweep_c7_mg_prs_c8
                end
            end
            __inl_residual_set_8_11_mg_prs_c8 = 8
            __inl_residual_set_8_12_mg_prs_c8 = 512
            __inl_residual_set_8_13_mg_prs_c8 = 297
            for i_helm_apply_c1_residual_set_c8_mg_prs_c8 = 1:__inl_residual_set_8_13_mg_prs_c8
                r1[i_helm_apply_c1_residual_set_c8_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c8_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c8_mg_prs_c8]
            end
            for c_helm_apply_c1_residual_set_c8_mg_prs_c8 = 1:__inl_residual_set_8_12_mg_prs_c8
                n1_helm_apply_c1_residual_set_c8_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1]
                n2_helm_apply_c1_residual_set_c8_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2]
                n3_helm_apply_c1_residual_set_c8_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3]
                ux_helm_apply_c1_residual_set_c8_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c8_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c8_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c8_mg_prs_c8]
                uy_helm_apply_c1_residual_set_c8_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c8_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c8_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c8_mg_prs_c8]
                w_helm_apply_c1_residual_set_c8_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c8_mg_prs_c8]
                r1[n1_helm_apply_c1_residual_set_c8_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c8_mg_prs_c8] + w_helm_apply_c1_residual_set_c8_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c8_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c8_mg_prs_c8)
                r1[n2_helm_apply_c1_residual_set_c8_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c8_mg_prs_c8] + w_helm_apply_c1_residual_set_c8_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c8_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c8_mg_prs_c8)
                r1[n3_helm_apply_c1_residual_set_c8_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c8_mg_prs_c8] + w_helm_apply_c1_residual_set_c8_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c8_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c8_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c8_mg_prs_c8)
            end
            for i_residual_set_c8_mg_prs_c8 = 1:__inl_residual_set_8_13_mg_prs_c8
                r1[i_residual_set_c8_mg_prs_c8] = fp[i_residual_set_c8_mg_prs_c8] - r1[i_residual_set_c8_mg_prs_c8]
            end
            for k_zero_at_c2_residual_set_c8_mg_prs_c8 = 1:__inl_residual_set_8_11_mg_prs_c8
                v_zero_at_c2_residual_set_c8_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c8_mg_prs_c8]
                r1[v_zero_at_c2_residual_set_c8_mg_prs_c8] = 0.0
            end
            __inl_restrict_to_9_3_mg_prs_c8 = 297
            __inl_restrict_to_9_4_mg_prs_c8 = 85
            for j_restrict_to_c9_mg_prs_c8 = 1:__inl_restrict_to_9_4_mg_prs_c8
                f0[j_restrict_to_c9_mg_prs_c8] = 0.0
            end
            for i_restrict_to_c9_mg_prs_c8 = 1:__inl_restrict_to_9_3_mg_prs_c8
                p1_restrict_to_c9_mg_prs_c8 = par1[i_restrict_to_c9_mg_prs_c8, 1]
                p2_restrict_to_c9_mg_prs_c8 = par1[i_restrict_to_c9_mg_prs_c8, 2]
                h_restrict_to_c9_mg_prs_c8 = 0.5 * r1[i_restrict_to_c9_mg_prs_c8]
                f0[p1_restrict_to_c9_mg_prs_c8] = f0[p1_restrict_to_c9_mg_prs_c8] + h_restrict_to_c9_mg_prs_c8
                f0[p2_restrict_to_c9_mg_prs_c8] = f0[p2_restrict_to_c9_mg_prs_c8] + h_restrict_to_c9_mg_prs_c8
            end
            __inl_zero_at_10_3_mg_prs_c8 = 4
            for k_zero_at_c10_mg_prs_c8 = 1:__inl_zero_at_10_3_mg_prs_c8
                v_zero_at_c10_mg_prs_c8 = lp0[k_zero_at_c10_mg_prs_c8]
                f0[v_zero_at_c10_mg_prs_c8] = 0.0
            end
            __inl_fill_zero_11_2_mg_prs_c8 = 85
            for i_fill_zero_c11_mg_prs_c8 = 1:__inl_fill_zero_11_2_mg_prs_c8
                u0[i_fill_zero_c11_mg_prs_c8] = 0.0
            end
            for sb2_mg_prs_c8 = 1:ncs
                __inl_cheb_sweep_12_3_mg_prs_c8 = lmax[1]
                __inl_cheb_sweep_12_17_mg_prs_c8 = 4
                __inl_cheb_sweep_12_18_mg_prs_c8 = 128
                __inl_cheb_sweep_12_19_mg_prs_c8 = 85
                lmin_cheb_sweep_c12_mg_prs_c8 = __inl_cheb_sweep_12_3_mg_prs_c8 / cratio0
                theta_cheb_sweep_c12_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_12_3_mg_prs_c8 + lmin_cheb_sweep_c12_mg_prs_c8)
                delta_cheb_sweep_c12_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_12_3_mg_prs_c8 - lmin_cheb_sweep_c12_mg_prs_c8)
                sig_cheb_sweep_c12_mg_prs_c8 = theta_cheb_sweep_c12_mg_prs_c8 / delta_cheb_sweep_c12_mg_prs_c8
                rho_cheb_sweep_c12_mg_prs_c8 = 1.0 / sig_cheb_sweep_c12_mg_prs_c8
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_19_mg_prs_c8
                    r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = __inl_mg_prs_8_1 * m0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] * u0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_18_mg_prs_c8
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = __inl_mg_prs_8_2 * area0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                    r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = r0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
                    r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = r0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
                    r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = r0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c12_mg_prs_c8)
                end
                for i_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_19_mg_prs_c8
                    r0[i_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = f0[i_residual_set_c1_cheb_sweep_c12_mg_prs_c8] - r0[i_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_17_mg_prs_c8
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_prs_c8 = lp0[k_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_prs_c8]
                    r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c12_mg_prs_c8] = 0.0
                end
                for i_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_19_mg_prs_c8
                    e0[i_cheb_sweep_c12_mg_prs_c8] = r0[i_cheb_sweep_c12_mg_prs_c8] / (dg0[i_cheb_sweep_c12_mg_prs_c8] * theta_cheb_sweep_c12_mg_prs_c8)
                    u0[i_cheb_sweep_c12_mg_prs_c8] = u0[i_cheb_sweep_c12_mg_prs_c8] + e0[i_cheb_sweep_c12_mg_prs_c8]
                end
                for j_cheb_sweep_c12_mg_prs_c8 = 2:cdeg0
                    rho1_cheb_sweep_c12_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c12_mg_prs_c8 - rho_cheb_sweep_c12_mg_prs_c8)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_19_mg_prs_c8
                        r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = __inl_mg_prs_8_1 * m0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] * u0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_18_mg_prs_c8
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = __inl_mg_prs_8_2 * area0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                        r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = r0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
                        r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = r0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
                        r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = r0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c12_mg_prs_c8)
                    end
                    for i_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_19_mg_prs_c8
                        r0[i_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = f0[i_residual_set_c2_cheb_sweep_c12_mg_prs_c8] - r0[i_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_17_mg_prs_c8
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_prs_c8 = lp0[k_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_prs_c8]
                        r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c12_mg_prs_c8] = 0.0
                    end
                    for i2_cheb_sweep_c12_mg_prs_c8 = 1:__inl_cheb_sweep_12_19_mg_prs_c8
                        e0[i2_cheb_sweep_c12_mg_prs_c8] = rho1_cheb_sweep_c12_mg_prs_c8 * rho_cheb_sweep_c12_mg_prs_c8 * e0[i2_cheb_sweep_c12_mg_prs_c8] + (((2.0rho1_cheb_sweep_c12_mg_prs_c8) / delta_cheb_sweep_c12_mg_prs_c8) * r0[i2_cheb_sweep_c12_mg_prs_c8]) / dg0[i2_cheb_sweep_c12_mg_prs_c8]
                        u0[i2_cheb_sweep_c12_mg_prs_c8] = u0[i2_cheb_sweep_c12_mg_prs_c8] + e0[i2_cheb_sweep_c12_mg_prs_c8]
                    end
                    rho_cheb_sweep_c12_mg_prs_c8 = rho1_cheb_sweep_c12_mg_prs_c8
                end
            end
            __inl_prolong_set_13_3_mg_prs_c8 = 297
            for i_prolong_set_c13_mg_prs_c8 = 1:__inl_prolong_set_13_3_mg_prs_c8
                p1_prolong_set_c13_mg_prs_c8 = par1[i_prolong_set_c13_mg_prs_c8, 1]
                p2_prolong_set_c13_mg_prs_c8 = par1[i_prolong_set_c13_mg_prs_c8, 2]
                e1[i_prolong_set_c13_mg_prs_c8] = 0.5 * (u0[p1_prolong_set_c13_mg_prs_c8] + u0[p2_prolong_set_c13_mg_prs_c8])
            end
            __inl_zero_at_14_3_mg_prs_c8 = 8
            for k_zero_at_c14_mg_prs_c8 = 1:__inl_zero_at_14_3_mg_prs_c8
                v_zero_at_c14_mg_prs_c8 = lp1[k_zero_at_c14_mg_prs_c8]
                e1[v_zero_at_c14_mg_prs_c8] = 0.0
            end
            __inl_add_to_15_3_mg_prs_c8 = 297
            for i_add_to_c15_mg_prs_c8 = 1:__inl_add_to_15_3_mg_prs_c8
                phi[i_add_to_c15_mg_prs_c8] = phi[i_add_to_c15_mg_prs_c8] + e1[i_add_to_c15_mg_prs_c8]
            end
            for sc3_mg_prs_c8 = 1:nu2
                __inl_cheb_sweep_16_3_mg_prs_c8 = lmax[2]
                __inl_cheb_sweep_16_17_mg_prs_c8 = 8
                __inl_cheb_sweep_16_18_mg_prs_c8 = 512
                __inl_cheb_sweep_16_19_mg_prs_c8 = 297
                lmin_cheb_sweep_c16_mg_prs_c8 = __inl_cheb_sweep_16_3_mg_prs_c8 / cratio
                theta_cheb_sweep_c16_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_16_3_mg_prs_c8 + lmin_cheb_sweep_c16_mg_prs_c8)
                delta_cheb_sweep_c16_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_16_3_mg_prs_c8 - lmin_cheb_sweep_c16_mg_prs_c8)
                sig_cheb_sweep_c16_mg_prs_c8 = theta_cheb_sweep_c16_mg_prs_c8 / delta_cheb_sweep_c16_mg_prs_c8
                rho_cheb_sweep_c16_mg_prs_c8 = 1.0 / sig_cheb_sweep_c16_mg_prs_c8
                for i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_19_mg_prs_c8
                    r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                end
                for c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_18_mg_prs_c8
                    n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1]
                    n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2]
                    n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3]
                    ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                    uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                    w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                    r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
                    r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
                    r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8] + w_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c16_mg_prs_c8)
                end
                for i_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_19_mg_prs_c8
                    r1[i_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = fp[i_residual_set_c1_cheb_sweep_c16_mg_prs_c8] - r1[i_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                end
                for k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_17_mg_prs_c8
                    v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_prs_c8]
                    r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c16_mg_prs_c8] = 0.0
                end
                for i_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_19_mg_prs_c8
                    e1[i_cheb_sweep_c16_mg_prs_c8] = r1[i_cheb_sweep_c16_mg_prs_c8] / (dg1[i_cheb_sweep_c16_mg_prs_c8] * theta_cheb_sweep_c16_mg_prs_c8)
                    phi[i_cheb_sweep_c16_mg_prs_c8] = phi[i_cheb_sweep_c16_mg_prs_c8] + e1[i_cheb_sweep_c16_mg_prs_c8]
                end
                for j_cheb_sweep_c16_mg_prs_c8 = 2:cdeg
                    rho1_cheb_sweep_c16_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c16_mg_prs_c8 - rho_cheb_sweep_c16_mg_prs_c8)
                    for i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_19_mg_prs_c8
                        r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                    end
                    for c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_18_mg_prs_c8
                        n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1]
                        n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2]
                        n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3]
                        ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                        uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                        w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                        r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
                        r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
                        r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8] + w_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c16_mg_prs_c8)
                    end
                    for i_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_19_mg_prs_c8
                        r1[i_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = fp[i_residual_set_c2_cheb_sweep_c16_mg_prs_c8] - r1[i_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                    end
                    for k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_17_mg_prs_c8
                        v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_prs_c8]
                        r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c16_mg_prs_c8] = 0.0
                    end
                    for i2_cheb_sweep_c16_mg_prs_c8 = 1:__inl_cheb_sweep_16_19_mg_prs_c8
                        e1[i2_cheb_sweep_c16_mg_prs_c8] = rho1_cheb_sweep_c16_mg_prs_c8 * rho_cheb_sweep_c16_mg_prs_c8 * e1[i2_cheb_sweep_c16_mg_prs_c8] + (((2.0rho1_cheb_sweep_c16_mg_prs_c8) / delta_cheb_sweep_c16_mg_prs_c8) * r1[i2_cheb_sweep_c16_mg_prs_c8]) / dg1[i2_cheb_sweep_c16_mg_prs_c8]
                        phi[i2_cheb_sweep_c16_mg_prs_c8] = phi[i2_cheb_sweep_c16_mg_prs_c8] + e1[i2_cheb_sweep_c16_mg_prs_c8]
                    end
                    rho_cheb_sweep_c16_mg_prs_c8 = rho1_cheb_sweep_c16_mg_prs_c8
                end
            end
            __inl_residual_set_17_11_mg_prs_c8 = 8
            __inl_residual_set_17_12_mg_prs_c8 = 512
            __inl_residual_set_17_13_mg_prs_c8 = 297
            for i_helm_apply_c1_residual_set_c17_mg_prs_c8 = 1:__inl_residual_set_17_13_mg_prs_c8
                r1[i_helm_apply_c1_residual_set_c17_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c17_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c17_mg_prs_c8]
            end
            for c_helm_apply_c1_residual_set_c17_mg_prs_c8 = 1:__inl_residual_set_17_12_mg_prs_c8
                n1_helm_apply_c1_residual_set_c17_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1]
                n2_helm_apply_c1_residual_set_c17_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2]
                n3_helm_apply_c1_residual_set_c17_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3]
                ux_helm_apply_c1_residual_set_c17_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c17_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c17_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c17_mg_prs_c8]
                uy_helm_apply_c1_residual_set_c17_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c17_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c17_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c17_mg_prs_c8]
                w_helm_apply_c1_residual_set_c17_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c17_mg_prs_c8]
                r1[n1_helm_apply_c1_residual_set_c17_mg_prs_c8] = r1[n1_helm_apply_c1_residual_set_c17_mg_prs_c8] + w_helm_apply_c1_residual_set_c17_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c17_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c17_mg_prs_c8)
                r1[n2_helm_apply_c1_residual_set_c17_mg_prs_c8] = r1[n2_helm_apply_c1_residual_set_c17_mg_prs_c8] + w_helm_apply_c1_residual_set_c17_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c17_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c17_mg_prs_c8)
                r1[n3_helm_apply_c1_residual_set_c17_mg_prs_c8] = r1[n3_helm_apply_c1_residual_set_c17_mg_prs_c8] + w_helm_apply_c1_residual_set_c17_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c17_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c17_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c17_mg_prs_c8)
            end
            for i_residual_set_c17_mg_prs_c8 = 1:__inl_residual_set_17_13_mg_prs_c8
                r1[i_residual_set_c17_mg_prs_c8] = fp[i_residual_set_c17_mg_prs_c8] - r1[i_residual_set_c17_mg_prs_c8]
            end
            for k_zero_at_c2_residual_set_c17_mg_prs_c8 = 1:__inl_residual_set_17_11_mg_prs_c8
                v_zero_at_c2_residual_set_c17_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c17_mg_prs_c8]
                r1[v_zero_at_c2_residual_set_c17_mg_prs_c8] = 0.0
            end
            __inl_sqnorm_set_18_2_mg_prs_c8 = 297
            rnv[1] = 0.0
            for i_sqnorm_set_c18_mg_prs_c8 = 1:__inl_sqnorm_set_18_2_mg_prs_c8
                rnv[1] = rnv[1] + r1[i_sqnorm_set_c18_mg_prs_c8] * r1[i_sqnorm_set_c18_mg_prs_c8]
            end
            rn_mg_prs_c8 = rnv[1]
            nitp[1] = nitp[1] + 1.0
        end
    end
    __inl_grad_apply_9_6 = 512
    __inl_grad_apply_9_7 = 297
    for i_grad_apply_c9 = 1:__inl_grad_apply_9_7
        qx[i_grad_apply_c9] = 0.0
        qy[i_grad_apply_c9] = 0.0
    end
    for c_grad_apply_c9 = 1:__inl_grad_apply_9_6
        n1_grad_apply_c9 = c2v1[c_grad_apply_c9, 1]
        n2_grad_apply_c9 = c2v1[c_grad_apply_c9, 2]
        n3_grad_apply_c9 = c2v1[c_grad_apply_c9, 3]
        w_grad_apply_c9 = area1[c_grad_apply_c9] / 3.0
        px_grad_apply_c9 = gx1[c_grad_apply_c9, 1] * phi[n1_grad_apply_c9] + gx1[c_grad_apply_c9, 2] * phi[n2_grad_apply_c9] + gx1[c_grad_apply_c9, 3] * phi[n3_grad_apply_c9]
        py_grad_apply_c9 = gy1[c_grad_apply_c9, 1] * phi[n1_grad_apply_c9] + gy1[c_grad_apply_c9, 2] * phi[n2_grad_apply_c9] + gy1[c_grad_apply_c9, 3] * phi[n3_grad_apply_c9]
        qx[n1_grad_apply_c9] = qx[n1_grad_apply_c9] + w_grad_apply_c9 * px_grad_apply_c9
        qx[n2_grad_apply_c9] = qx[n2_grad_apply_c9] + w_grad_apply_c9 * px_grad_apply_c9
        qx[n3_grad_apply_c9] = qx[n3_grad_apply_c9] + w_grad_apply_c9 * px_grad_apply_c9
        qy[n1_grad_apply_c9] = qy[n1_grad_apply_c9] + w_grad_apply_c9 * py_grad_apply_c9
        qy[n2_grad_apply_c9] = qy[n2_grad_apply_c9] + w_grad_apply_c9 * py_grad_apply_c9
        qy[n3_grad_apply_c9] = qy[n3_grad_apply_c9] + w_grad_apply_c9 * py_grad_apply_c9
    end
    for i4 = 1:297
        unx[i4] = sx[i4] - ((dt / bd0) * qx[i4]) / m1[i4]
        uny[i4] = sy[i4] - ((dt / bd0) * qy[i4]) / m1[i4]
        pn[i4] = (p[i4] + phi[i4]) - (chi * nu * dv[i4]) / m1[i4]
    end
    __inl_set_at_10_5 = 72
    for k_set_at_c10 = 1:__inl_set_at_10_5
        v_set_at_c10 = lv1[k_set_at_c10]
        unx[v_set_at_c10] = amp * vbx[k_set_at_c10]
    end
    __inl_set_at_11_5 = 72
    for k_set_at_c11 = 1:__inl_set_at_11_5
        v_set_at_c11 = lv1[k_set_at_c11]
        uny[v_set_at_c11] = amp * vby[k_set_at_c11]
    end
end
