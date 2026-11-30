import Pkg
haskey(Pkg.project().dependencies, "CUDA") || Pkg.add("CUDA")
using CUDA
using LinearAlgebra
CUDA.allowscalar(false)

@inline function __stade_wa_xor(m::UInt32, u::UInt64, k::Int32)
        lo = shfl_xor_sync(m, UInt32(u & 0x00000000ffffffff), k)
        hi = shfl_xor_sync(m, UInt32(u >> 32), k)
        return UInt64(hi) << 32 | UInt64(lo)
    end

@inline function __stade_wa_lane1(m::UInt32, u::UInt64)
        lo = shfl_sync(m, UInt32(u & 0x00000000ffffffff), Int32(1))
        hi = shfl_sync(m, UInt32(u >> 32), Int32(1))
        return UInt64(hi) << 32 | UInt64(lo)
    end

@inline function __stade_wa_add!(arr, idx::Integer, val::Float64)
        m = active_mask()
        if m == 0xffffffff
            i = Int64(idx)
            if vote_all_sync(m, i == reinterpret(Int64, __stade_wa_lane1(m, reinterpret(UInt64, i))))
                v = val
                v += reinterpret(Float64, __stade_wa_xor(m, reinterpret(UInt64, v), Int32(16)))
                v += reinterpret(Float64, __stade_wa_xor(m, reinterpret(UInt64, v), Int32(8)))
                v += reinterpret(Float64, __stade_wa_xor(m, reinterpret(UInt64, v), Int32(4)))
                v += reinterpret(Float64, __stade_wa_xor(m, reinterpret(UInt64, v), Int32(2)))
                v += reinterpret(Float64, __stade_wa_xor(m, reinterpret(UInt64, v), Int32(1)))
                if ((threadIdx()).x - 1) & 31 == 0
                    CUDA.@atomic arr[idx] += v
                end
                return nothing
            end
        end
        CUDA.@atomic arr[idx] += val
        return nothing
    end

@inline function __stade_wa_add!(arr, idx::Integer, val::Float32)
        m = active_mask()
        if m == 0xffffffff
            i = Int64(idx)
            if vote_all_sync(m, i == reinterpret(Int64, __stade_wa_lane1(m, reinterpret(UInt64, i))))
                v = val
                v += shfl_xor_sync(m, v, Int32(16))
                v += shfl_xor_sync(m, v, Int32(8))
                v += shfl_xor_sync(m, v, Int32(4))
                v += shfl_xor_sync(m, v, Int32(2))
                v += shfl_xor_sync(m, v, Int32(1))
                if ((threadIdx()).x - 1) & 31 == 0
                    CUDA.@atomic arr[idx] += v
                end
                return nothing
            end
        end
        CUDA.@atomic arr[idx] += val
        return nothing
    end

@inline function __stade_wa_add!(arr, idx, val)
        CUDA.@atomic arr[idx] += val
        return nothing
    end

@inline function __stade_rb_shfl(v::T, k::Int32) where T
        if sizeof(T) == 8
            u = reinterpret(UInt64, v)
            lo = shfl_xor_sync(0xffffffff, UInt32(u & 0x00000000ffffffff), k)
            hi = shfl_xor_sync(0xffffffff, UInt32(u >> 32), k)
            return reinterpret(T, UInt64(hi) << 32 | UInt64(lo))
        end
        return reinterpret(T, shfl_xor_sync(0xffffffff, reinterpret(UInt32, v), k))
    end

@inline function __stade_rb_sum(v::T) where T
        v += __stade_rb_shfl(v, Int32(16))
        v += __stade_rb_shfl(v, Int32(8))
        v += __stade_rb_shfl(v, Int32(4))
        v += __stade_rb_shfl(v, Int32(2))
        v += __stade_rb_shfl(v, Int32(1))
        sh = CuStaticSharedArray(T, 32)
        lane = ((threadIdx()).x - 1) & 31
        warp = ((threadIdx()).x - 1) >> 5
        if lane == 0
            sh[warp + 1] = v
        end
        sync_threads()
        w = zero(T)
        if lane < ((blockDim()).x + 31) >> 5
            w = sh[lane + 1]
        end
        if warp == 0
            w += __stade_rb_shfl(w, Int32(16))
            w += __stade_rb_shfl(w, Int32(8))
            w += __stade_rb_shfl(w, Int32(4))
            w += __stade_rb_shfl(w, Int32(2))
            w += __stade_rb_shfl(w, Int32(1))
        end
        return w
    end

function cuda_kernel_root_step_1!(ex1, ex2, ux, uxo, uy, uyo, wx, wy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(14904 - 1, 1) + 1
                return nothing
            end
            i1 = 1 + (__tid - 1)
            wx[i1] = ex1 * ux[i1] + ex2 * uxo[i1]
            wy[i1] = ex1 * uy[i1] + ex2 * uyo[i1]
            return nothing
        end
end

function cuda_kernel_root_step_2!(__inl_conv_apply_1_12, cvx, cvy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_conv_apply_1_12 - 1, 1) + 1
                return nothing
            end
            i_conv_apply_c1 = 1 + (__tid - 1)
            cvx[i_conv_apply_c1] = 0.0
            cvy[i_conv_apply_c1] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_3!(__inl_conv_apply_1_11, area3, c2v3, cstab, cvx, cvy, epsv, gx3, gy3, ux, uy, wx, wy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_conv_apply_1_11 - 1, 1) + 1
                return nothing
            end
            c_conv_apply_c1 = 1 + (__tid - 1)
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
            __stade_wa_add!(cvx, n1_conv_apply_c1, tx_conv_apply_c1 + sx_conv_apply_c1 * (wcx_conv_apply_c1 * gx3[c_conv_apply_c1, 1] + wcy_conv_apply_c1 * gy3[c_conv_apply_c1, 1]))
            __stade_wa_add!(cvx, n2_conv_apply_c1, tx_conv_apply_c1 + sx_conv_apply_c1 * (wcx_conv_apply_c1 * gx3[c_conv_apply_c1, 2] + wcy_conv_apply_c1 * gy3[c_conv_apply_c1, 2]))
            __stade_wa_add!(cvx, n3_conv_apply_c1, tx_conv_apply_c1 + sx_conv_apply_c1 * (wcx_conv_apply_c1 * gx3[c_conv_apply_c1, 3] + wcy_conv_apply_c1 * gy3[c_conv_apply_c1, 3]))
            __stade_wa_add!(cvy, n1_conv_apply_c1, ty_conv_apply_c1 + sy_conv_apply_c1 * (wcx_conv_apply_c1 * gx3[c_conv_apply_c1, 1] + wcy_conv_apply_c1 * gy3[c_conv_apply_c1, 1]))
            __stade_wa_add!(cvy, n2_conv_apply_c1, ty_conv_apply_c1 + sy_conv_apply_c1 * (wcx_conv_apply_c1 * gx3[c_conv_apply_c1, 2] + wcy_conv_apply_c1 * gy3[c_conv_apply_c1, 2]))
            __stade_wa_add!(cvy, n3_conv_apply_c1, ty_conv_apply_c1 + sy_conv_apply_c1 * (wcx_conv_apply_c1 * gx3[c_conv_apply_c1, 3] + wcy_conv_apply_c1 * gy3[c_conv_apply_c1, 3]))
            return nothing
        end
end

function cuda_kernel_root_step_4!(__inl_grad_apply_2_7, gpx, gpy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_grad_apply_2_7 - 1, 1) + 1
                return nothing
            end
            i_grad_apply_c2 = 1 + (__tid - 1)
            gpx[i_grad_apply_c2] = 0.0
            gpy[i_grad_apply_c2] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_5!(__inl_grad_apply_2_6, area3, c2v3, gpx, gpy, gx3, gy3, p)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_grad_apply_2_6 - 1, 1) + 1
                return nothing
            end
            c_grad_apply_c2 = 1 + (__tid - 1)
            n1_grad_apply_c2 = c2v3[c_grad_apply_c2, 1]
            n2_grad_apply_c2 = c2v3[c_grad_apply_c2, 2]
            n3_grad_apply_c2 = c2v3[c_grad_apply_c2, 3]
            w_grad_apply_c2 = area3[c_grad_apply_c2] / 3.0
            px_grad_apply_c2 = gx3[c_grad_apply_c2, 1] * p[n1_grad_apply_c2] + gx3[c_grad_apply_c2, 2] * p[n2_grad_apply_c2] + gx3[c_grad_apply_c2, 3] * p[n3_grad_apply_c2]
            py_grad_apply_c2 = gy3[c_grad_apply_c2, 1] * p[n1_grad_apply_c2] + gy3[c_grad_apply_c2, 2] * p[n2_grad_apply_c2] + gy3[c_grad_apply_c2, 3] * p[n3_grad_apply_c2]
            __stade_wa_add!(gpx, n1_grad_apply_c2, w_grad_apply_c2 * px_grad_apply_c2)
            __stade_wa_add!(gpx, n2_grad_apply_c2, w_grad_apply_c2 * px_grad_apply_c2)
            __stade_wa_add!(gpx, n3_grad_apply_c2, w_grad_apply_c2 * px_grad_apply_c2)
            __stade_wa_add!(gpy, n1_grad_apply_c2, w_grad_apply_c2 * py_grad_apply_c2)
            __stade_wa_add!(gpy, n2_grad_apply_c2, w_grad_apply_c2 * py_grad_apply_c2)
            __stade_wa_add!(gpy, n3_grad_apply_c2, w_grad_apply_c2 * py_grad_apply_c2)
            return nothing
        end
end

function cuda_kernel_root_step_6!(bd1, bd2, cvx, cvy, dt, fx, fy, gpx, gpy, m3, sx, sy, ux, uxo, uy, uyo)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(14904 - 1, 1) + 1
                return nothing
            end
            i2 = 1 + (__tid - 1)
            fx[i2] = ((m3[i2] / dt) * (bd1 * ux[i2] + bd2 * uxo[i2]) - cvx[i2]) - gpx[i2]
            fy[i2] = ((m3[i2] / dt) * (bd1 * uy[i2] + bd2 * uyo[i2]) - cvy[i2]) - gpy[i2]
            sx[i2] = ux[i2]
            sy[i2] = uy[i2]
            return nothing
        end
end

function cuda_kernel_root_step_7!(__inl_set_at_3_5, amp, lv3, sx, vbx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_set_at_3_5 - 1, 1) + 1
                return nothing
            end
            k_set_at_c3 = 1 + (__tid - 1)
            v_set_at_c3 = lv3[k_set_at_c3]
            sx[v_set_at_c3] = amp * vbx[k_set_at_c3]
            return nothing
        end
end

function cuda_kernel_root_step_8!(__inl_set_at_4_5, amp, lv3, sy, vby)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_set_at_4_5 - 1, 1) + 1
                return nothing
            end
            k_set_at_c4 = 1 + (__tid - 1)
            v_set_at_c4 = lv3[k_set_at_c4]
            sy[v_set_at_c4] = amp * vby[k_set_at_c4]
            return nothing
        end
end

function cuda_kernel_root_step_9!(__inl_diag_set_1_5_mg_vel_c5, a_v, b_v, dg0, kd0, m0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_diag_set_1_5_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_diag_set_c1_mg_vel_c5 = 1 + (__tid - 1)
            dg0[i_diag_set_c1_mg_vel_c5] = a_v[1] * m0[i_diag_set_c1_mg_vel_c5] + b_v * kd0[i_diag_set_c1_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_10!(__inl_diag_set_2_5_mg_vel_c5, a_v, b_v, dg1, kd1, m1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_diag_set_2_5_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_diag_set_c2_mg_vel_c5 = 1 + (__tid - 1)
            dg1[i_diag_set_c2_mg_vel_c5] = a_v[1] * m1[i_diag_set_c2_mg_vel_c5] + b_v * kd1[i_diag_set_c2_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_11!(__inl_diag_set_3_5_mg_vel_c5, a_v, b_v, dg2, kd2, m2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_diag_set_3_5_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_diag_set_c3_mg_vel_c5 = 1 + (__tid - 1)
            dg2[i_diag_set_c3_mg_vel_c5] = a_v[1] * m2[i_diag_set_c3_mg_vel_c5] + b_v * kd2[i_diag_set_c3_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_12!(__inl_diag_set_4_5_mg_vel_c5, a_v, b_v, dg3, kd3, m3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_diag_set_4_5_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_diag_set_c4_mg_vel_c5 = 1 + (__tid - 1)
            dg3[i_diag_set_c4_mg_vel_c5] = a_v[1] * m3[i_diag_set_c4_mg_vel_c5] + b_v * kd3[i_diag_set_c4_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_13!(__inl_zero_at_5_3_mg_vel_c5, fx, lv3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_5_3_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c5_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c5_mg_vel_c5 = lv3[k_zero_at_c5_mg_vel_c5]
            fx[v_zero_at_c5_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_14!(__inl_sqnorm_set_6_2_mg_vel_c5, fx, rnv)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_sqnorm_set_6_2_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_sqnorm_set_c6_mg_vel_c5 = 1 + (__tid - 1)
            __stade_wa_add!(rnv, 1, fx[i_sqnorm_set_c6_mg_vel_c5] * fx[i_sqnorm_set_c6_mg_vel_c5])
            return nothing
        end
end

function cuda_kernel_root_step_15!(__inl_sqnorm_set_6_2_mg_vel_c5, fx, rnv)
    @inbounds begin
            __rb_n = div(__inl_sqnorm_set_6_2_mg_vel_c5 - 1, 1) + 1
            __rb_acc = zero(eltype(rnv))
            __rb_t = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            __rb_stride = (gridDim()).x * (blockDim()).x
            while __rb_t <= __rb_n
                i_sqnorm_set_c6_mg_vel_c5 = 1 + (__rb_t - 1)
                __rb_acc = __rb_acc + oftype(__rb_acc, fx[i_sqnorm_set_c6_mg_vel_c5] * fx[i_sqnorm_set_c6_mg_vel_c5])
                __rb_t = __rb_t + __rb_stride
            end
            __rb_acc = __stade_rb_sum(__rb_acc)
            if (threadIdx()).x == 1
                CUDA.@atomic rnv[1] += __rb_acc
            end
            return nothing
        end
end

function cuda_kernel_root_step_16!(__inl_residual_set_7_13_mg_vel_c5, a_v, m3, r3, sx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_7_13_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c7_mg_vel_c5 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c7_mg_vel_c5] = a_v[1] * m3[i_helm_apply_c1_residual_set_c7_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c7_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_17!(__inl_residual_set_7_12_mg_vel_c5, area3, b_v, c2v3, gx3, gy3, r3, sx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_7_12_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c7_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c7_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c7_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c7_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c7_mg_vel_c5 = gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c7_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c7_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c7_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c7_mg_vel_c5 = gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c7_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c7_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c7_mg_vel_c5]
            w_helm_apply_c1_residual_set_c7_mg_vel_c5 = b_v * area3[c_helm_apply_c1_residual_set_c7_mg_vel_c5]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c7_mg_vel_c5, w_helm_apply_c1_residual_set_c7_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c7_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c7_mg_vel_c5))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c7_mg_vel_c5, w_helm_apply_c1_residual_set_c7_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c7_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c7_mg_vel_c5))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c7_mg_vel_c5, w_helm_apply_c1_residual_set_c7_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c7_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c7_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_18!(__inl_residual_set_7_13_mg_vel_c5, fx, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_7_13_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c7_mg_vel_c5 = 1 + (__tid - 1)
            r3[i_residual_set_c7_mg_vel_c5] = fx[i_residual_set_c7_mg_vel_c5] - r3[i_residual_set_c7_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_19!(__inl_residual_set_7_11_mg_vel_c5, lv3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_7_11_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c7_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c7_mg_vel_c5 = lv3[k_zero_at_c2_residual_set_c7_mg_vel_c5]
            r3[v_zero_at_c2_residual_set_c7_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_20!(__inl_sqnorm_set_8_2_mg_vel_c5, r3, rnv)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_sqnorm_set_8_2_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_sqnorm_set_c8_mg_vel_c5 = 1 + (__tid - 1)
            __stade_wa_add!(rnv, 1, r3[i_sqnorm_set_c8_mg_vel_c5] * r3[i_sqnorm_set_c8_mg_vel_c5])
            return nothing
        end
end

function cuda_kernel_root_step_21!(__inl_sqnorm_set_8_2_mg_vel_c5, r3, rnv)
    @inbounds begin
            __rb_n = div(__inl_sqnorm_set_8_2_mg_vel_c5 - 1, 1) + 1
            __rb_acc = zero(eltype(rnv))
            __rb_t = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            __rb_stride = (gridDim()).x * (blockDim()).x
            while __rb_t <= __rb_n
                i_sqnorm_set_c8_mg_vel_c5 = 1 + (__rb_t - 1)
                __rb_acc = __rb_acc + oftype(__rb_acc, r3[i_sqnorm_set_c8_mg_vel_c5] * r3[i_sqnorm_set_c8_mg_vel_c5])
                __rb_t = __rb_t + __rb_stride
            end
            __rb_acc = __stade_rb_sum(__rb_acc)
            if (threadIdx()).x == 1
                CUDA.@atomic rnv[1] += __rb_acc
            end
            return nothing
        end
end

function cuda_kernel_root_step_22!(__inl_cheb_sweep_9_19_mg_vel_c5, a_v, m3, r3, sx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] = a_v[1] * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_23!(__inl_cheb_sweep_9_18_mg_vel_c5, area3, b_v, c2v3, gx3, gy3, r3, sx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_18_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = b_v * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_24!(__inl_cheb_sweep_9_19_mg_vel_c5, fx, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = 1 + (__tid - 1)
            r3[i_residual_set_c1_cheb_sweep_c9_mg_vel_c5] = fx[i_residual_set_c1_cheb_sweep_c9_mg_vel_c5] - r3[i_residual_set_c1_cheb_sweep_c9_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_25!(__inl_cheb_sweep_9_17_mg_vel_c5, lv3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_17_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_vel_c5 = lv3[k_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_vel_c5]
            r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_26!(__inl_cheb_sweep_9_19_mg_vel_c5, dg3, e3, r3, sx, theta_cheb_sweep_c9_mg_vel_c5)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c9_mg_vel_c5 = 1 + (__tid - 1)
            e3[i_cheb_sweep_c9_mg_vel_c5] = r3[i_cheb_sweep_c9_mg_vel_c5] / (dg3[i_cheb_sweep_c9_mg_vel_c5] * theta_cheb_sweep_c9_mg_vel_c5)
            sx[i_cheb_sweep_c9_mg_vel_c5] = sx[i_cheb_sweep_c9_mg_vel_c5] + e3[i_cheb_sweep_c9_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_27!(__inl_cheb_sweep_9_19_mg_vel_c5, a_v, m3, r3, sx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] = a_v[1] * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_28!(__inl_cheb_sweep_9_18_mg_vel_c5, area3, b_v, c2v3, gx3, gy3, r3, sx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_18_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = b_v * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_29!(__inl_cheb_sweep_9_19_mg_vel_c5, fx, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = 1 + (__tid - 1)
            r3[i_residual_set_c2_cheb_sweep_c9_mg_vel_c5] = fx[i_residual_set_c2_cheb_sweep_c9_mg_vel_c5] - r3[i_residual_set_c2_cheb_sweep_c9_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_30!(__inl_cheb_sweep_9_17_mg_vel_c5, lv3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_17_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_vel_c5 = lv3[k_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_vel_c5]
            r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_31!(__inl_cheb_sweep_9_19_mg_vel_c5, delta_cheb_sweep_c9_mg_vel_c5, dg3, e3, r3, rho1_cheb_sweep_c9_mg_vel_c5, rho_cheb_sweep_c9_mg_vel_c5, sx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c9_mg_vel_c5 = 1 + (__tid - 1)
            e3[i2_cheb_sweep_c9_mg_vel_c5] = rho1_cheb_sweep_c9_mg_vel_c5 * rho_cheb_sweep_c9_mg_vel_c5 * e3[i2_cheb_sweep_c9_mg_vel_c5] + (((2.0rho1_cheb_sweep_c9_mg_vel_c5) / delta_cheb_sweep_c9_mg_vel_c5) * r3[i2_cheb_sweep_c9_mg_vel_c5]) / dg3[i2_cheb_sweep_c9_mg_vel_c5]
            sx[i2_cheb_sweep_c9_mg_vel_c5] = sx[i2_cheb_sweep_c9_mg_vel_c5] + e3[i2_cheb_sweep_c9_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_32!(__inl_residual_set_10_13_mg_vel_c5, a_v, m3, r3, sx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_10_13_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c10_mg_vel_c5 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c10_mg_vel_c5] = a_v[1] * m3[i_helm_apply_c1_residual_set_c10_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c10_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_33!(__inl_residual_set_10_12_mg_vel_c5, area3, b_v, c2v3, gx3, gy3, r3, sx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_10_12_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c10_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c10_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c10_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c10_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c10_mg_vel_c5 = gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c10_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c10_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c10_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c10_mg_vel_c5 = gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c10_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c10_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c10_mg_vel_c5]
            w_helm_apply_c1_residual_set_c10_mg_vel_c5 = b_v * area3[c_helm_apply_c1_residual_set_c10_mg_vel_c5]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c10_mg_vel_c5, w_helm_apply_c1_residual_set_c10_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c10_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c10_mg_vel_c5))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c10_mg_vel_c5, w_helm_apply_c1_residual_set_c10_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c10_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c10_mg_vel_c5))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c10_mg_vel_c5, w_helm_apply_c1_residual_set_c10_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c10_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c10_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_34!(__inl_residual_set_10_13_mg_vel_c5, fx, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_10_13_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c10_mg_vel_c5 = 1 + (__tid - 1)
            r3[i_residual_set_c10_mg_vel_c5] = fx[i_residual_set_c10_mg_vel_c5] - r3[i_residual_set_c10_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_35!(__inl_residual_set_10_11_mg_vel_c5, lv3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_10_11_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c10_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c10_mg_vel_c5 = lv3[k_zero_at_c2_residual_set_c10_mg_vel_c5]
            r3[v_zero_at_c2_residual_set_c10_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_36!(__inl_restrict_to_11_4_mg_vel_c5, f2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_11_4_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            j_restrict_to_c11_mg_vel_c5 = 1 + (__tid - 1)
            f2[j_restrict_to_c11_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_37!(__inl_restrict_to_11_3_mg_vel_c5, f2, par3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_11_3_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_restrict_to_c11_mg_vel_c5 = 1 + (__tid - 1)
            p1_restrict_to_c11_mg_vel_c5 = par3[i_restrict_to_c11_mg_vel_c5, 1]
            p2_restrict_to_c11_mg_vel_c5 = par3[i_restrict_to_c11_mg_vel_c5, 2]
            h_restrict_to_c11_mg_vel_c5 = 0.5 * r3[i_restrict_to_c11_mg_vel_c5]
            __stade_wa_add!(f2, p1_restrict_to_c11_mg_vel_c5, h_restrict_to_c11_mg_vel_c5)
            __stade_wa_add!(f2, p2_restrict_to_c11_mg_vel_c5, h_restrict_to_c11_mg_vel_c5)
            return nothing
        end
end

function cuda_kernel_root_step_38!(__inl_zero_at_12_3_mg_vel_c5, f2, lv2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_12_3_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c12_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c12_mg_vel_c5 = lv2[k_zero_at_c12_mg_vel_c5]
            f2[v_zero_at_c12_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_39!(__inl_fill_zero_13_2_mg_vel_c5, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_fill_zero_13_2_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_fill_zero_c13_mg_vel_c5 = 1 + (__tid - 1)
            u2[i_fill_zero_c13_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_40!(__inl_cheb_sweep_14_19_mg_vel_c5, a_v, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] = a_v[1] * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_41!(__inl_cheb_sweep_14_18_mg_vel_c5, area2, b_v, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_18_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = b_v * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_42!(__inl_cheb_sweep_14_19_mg_vel_c5, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = 1 + (__tid - 1)
            r2[i_residual_set_c1_cheb_sweep_c14_mg_vel_c5] = f2[i_residual_set_c1_cheb_sweep_c14_mg_vel_c5] - r2[i_residual_set_c1_cheb_sweep_c14_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_43!(__inl_cheb_sweep_14_17_mg_vel_c5, lv2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_17_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_vel_c5 = lv2[k_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_vel_c5]
            r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_44!(__inl_cheb_sweep_14_19_mg_vel_c5, dg2, e2, r2, theta_cheb_sweep_c14_mg_vel_c5, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c14_mg_vel_c5 = 1 + (__tid - 1)
            e2[i_cheb_sweep_c14_mg_vel_c5] = r2[i_cheb_sweep_c14_mg_vel_c5] / (dg2[i_cheb_sweep_c14_mg_vel_c5] * theta_cheb_sweep_c14_mg_vel_c5)
            u2[i_cheb_sweep_c14_mg_vel_c5] = u2[i_cheb_sweep_c14_mg_vel_c5] + e2[i_cheb_sweep_c14_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_45!(__inl_cheb_sweep_14_19_mg_vel_c5, a_v, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] = a_v[1] * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_46!(__inl_cheb_sweep_14_18_mg_vel_c5, area2, b_v, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_18_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = b_v * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_47!(__inl_cheb_sweep_14_19_mg_vel_c5, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = 1 + (__tid - 1)
            r2[i_residual_set_c2_cheb_sweep_c14_mg_vel_c5] = f2[i_residual_set_c2_cheb_sweep_c14_mg_vel_c5] - r2[i_residual_set_c2_cheb_sweep_c14_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_48!(__inl_cheb_sweep_14_17_mg_vel_c5, lv2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_17_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_vel_c5 = lv2[k_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_vel_c5]
            r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_49!(__inl_cheb_sweep_14_19_mg_vel_c5, delta_cheb_sweep_c14_mg_vel_c5, dg2, e2, r2, rho1_cheb_sweep_c14_mg_vel_c5, rho_cheb_sweep_c14_mg_vel_c5, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c14_mg_vel_c5 = 1 + (__tid - 1)
            e2[i2_cheb_sweep_c14_mg_vel_c5] = rho1_cheb_sweep_c14_mg_vel_c5 * rho_cheb_sweep_c14_mg_vel_c5 * e2[i2_cheb_sweep_c14_mg_vel_c5] + (((2.0rho1_cheb_sweep_c14_mg_vel_c5) / delta_cheb_sweep_c14_mg_vel_c5) * r2[i2_cheb_sweep_c14_mg_vel_c5]) / dg2[i2_cheb_sweep_c14_mg_vel_c5]
            u2[i2_cheb_sweep_c14_mg_vel_c5] = u2[i2_cheb_sweep_c14_mg_vel_c5] + e2[i2_cheb_sweep_c14_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_50!(__inl_residual_set_15_13_mg_vel_c5, a_v, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_15_13_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c15_mg_vel_c5 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c15_mg_vel_c5] = a_v[1] * m2[i_helm_apply_c1_residual_set_c15_mg_vel_c5] * u2[i_helm_apply_c1_residual_set_c15_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_51!(__inl_residual_set_15_12_mg_vel_c5, area2, b_v, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_15_12_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c15_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c15_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c15_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c15_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c15_mg_vel_c5 = gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c15_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c15_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c15_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c15_mg_vel_c5 = gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c15_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c15_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c15_mg_vel_c5]
            w_helm_apply_c1_residual_set_c15_mg_vel_c5 = b_v * area2[c_helm_apply_c1_residual_set_c15_mg_vel_c5]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c15_mg_vel_c5, w_helm_apply_c1_residual_set_c15_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c15_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c15_mg_vel_c5))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c15_mg_vel_c5, w_helm_apply_c1_residual_set_c15_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c15_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c15_mg_vel_c5))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c15_mg_vel_c5, w_helm_apply_c1_residual_set_c15_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c15_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c15_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_52!(__inl_residual_set_15_13_mg_vel_c5, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_15_13_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c15_mg_vel_c5 = 1 + (__tid - 1)
            r2[i_residual_set_c15_mg_vel_c5] = f2[i_residual_set_c15_mg_vel_c5] - r2[i_residual_set_c15_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_53!(__inl_residual_set_15_11_mg_vel_c5, lv2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_15_11_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c15_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c15_mg_vel_c5 = lv2[k_zero_at_c2_residual_set_c15_mg_vel_c5]
            r2[v_zero_at_c2_residual_set_c15_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_54!(__inl_restrict_to_16_4_mg_vel_c5, f1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_16_4_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            j_restrict_to_c16_mg_vel_c5 = 1 + (__tid - 1)
            f1[j_restrict_to_c16_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_55!(__inl_restrict_to_16_3_mg_vel_c5, f1, par2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_16_3_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_restrict_to_c16_mg_vel_c5 = 1 + (__tid - 1)
            p1_restrict_to_c16_mg_vel_c5 = par2[i_restrict_to_c16_mg_vel_c5, 1]
            p2_restrict_to_c16_mg_vel_c5 = par2[i_restrict_to_c16_mg_vel_c5, 2]
            h_restrict_to_c16_mg_vel_c5 = 0.5 * r2[i_restrict_to_c16_mg_vel_c5]
            __stade_wa_add!(f1, p1_restrict_to_c16_mg_vel_c5, h_restrict_to_c16_mg_vel_c5)
            __stade_wa_add!(f1, p2_restrict_to_c16_mg_vel_c5, h_restrict_to_c16_mg_vel_c5)
            return nothing
        end
end

function cuda_kernel_root_step_56!(__inl_zero_at_17_3_mg_vel_c5, f1, lv1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_17_3_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c17_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c17_mg_vel_c5 = lv1[k_zero_at_c17_mg_vel_c5]
            f1[v_zero_at_c17_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_57!(__inl_fill_zero_18_2_mg_vel_c5, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_fill_zero_18_2_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_fill_zero_c18_mg_vel_c5 = 1 + (__tid - 1)
            u1[i_fill_zero_c18_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_58!(__inl_cheb_sweep_19_19_mg_vel_c5, a_v, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] = a_v[1] * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_59!(__inl_cheb_sweep_19_18_mg_vel_c5, area1, b_v, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_18_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_60!(__inl_cheb_sweep_19_19_mg_vel_c5, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = 1 + (__tid - 1)
            r1[i_residual_set_c1_cheb_sweep_c19_mg_vel_c5] = f1[i_residual_set_c1_cheb_sweep_c19_mg_vel_c5] - r1[i_residual_set_c1_cheb_sweep_c19_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_61!(__inl_cheb_sweep_19_17_mg_vel_c5, lv1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_17_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_vel_c5]
            r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_62!(__inl_cheb_sweep_19_19_mg_vel_c5, dg1, e1, r1, theta_cheb_sweep_c19_mg_vel_c5, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c19_mg_vel_c5 = 1 + (__tid - 1)
            e1[i_cheb_sweep_c19_mg_vel_c5] = r1[i_cheb_sweep_c19_mg_vel_c5] / (dg1[i_cheb_sweep_c19_mg_vel_c5] * theta_cheb_sweep_c19_mg_vel_c5)
            u1[i_cheb_sweep_c19_mg_vel_c5] = u1[i_cheb_sweep_c19_mg_vel_c5] + e1[i_cheb_sweep_c19_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_63!(__inl_cheb_sweep_19_19_mg_vel_c5, a_v, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] = a_v[1] * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_64!(__inl_cheb_sweep_19_18_mg_vel_c5, area1, b_v, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_18_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_65!(__inl_cheb_sweep_19_19_mg_vel_c5, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = 1 + (__tid - 1)
            r1[i_residual_set_c2_cheb_sweep_c19_mg_vel_c5] = f1[i_residual_set_c2_cheb_sweep_c19_mg_vel_c5] - r1[i_residual_set_c2_cheb_sweep_c19_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_66!(__inl_cheb_sweep_19_17_mg_vel_c5, lv1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_17_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_vel_c5]
            r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_67!(__inl_cheb_sweep_19_19_mg_vel_c5, delta_cheb_sweep_c19_mg_vel_c5, dg1, e1, r1, rho1_cheb_sweep_c19_mg_vel_c5, rho_cheb_sweep_c19_mg_vel_c5, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c19_mg_vel_c5 = 1 + (__tid - 1)
            e1[i2_cheb_sweep_c19_mg_vel_c5] = rho1_cheb_sweep_c19_mg_vel_c5 * rho_cheb_sweep_c19_mg_vel_c5 * e1[i2_cheb_sweep_c19_mg_vel_c5] + (((2.0rho1_cheb_sweep_c19_mg_vel_c5) / delta_cheb_sweep_c19_mg_vel_c5) * r1[i2_cheb_sweep_c19_mg_vel_c5]) / dg1[i2_cheb_sweep_c19_mg_vel_c5]
            u1[i2_cheb_sweep_c19_mg_vel_c5] = u1[i2_cheb_sweep_c19_mg_vel_c5] + e1[i2_cheb_sweep_c19_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_68!(__inl_residual_set_20_13_mg_vel_c5, a_v, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_20_13_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c20_mg_vel_c5 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c20_mg_vel_c5] = a_v[1] * m1[i_helm_apply_c1_residual_set_c20_mg_vel_c5] * u1[i_helm_apply_c1_residual_set_c20_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_69!(__inl_residual_set_20_12_mg_vel_c5, area1, b_v, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_20_12_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c20_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c20_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c20_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c20_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c20_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c20_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c20_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c20_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c20_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c20_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c20_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c20_mg_vel_c5]
            w_helm_apply_c1_residual_set_c20_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c20_mg_vel_c5]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c20_mg_vel_c5, w_helm_apply_c1_residual_set_c20_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c20_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c20_mg_vel_c5))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c20_mg_vel_c5, w_helm_apply_c1_residual_set_c20_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c20_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c20_mg_vel_c5))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c20_mg_vel_c5, w_helm_apply_c1_residual_set_c20_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c20_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c20_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_70!(__inl_residual_set_20_13_mg_vel_c5, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_20_13_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c20_mg_vel_c5 = 1 + (__tid - 1)
            r1[i_residual_set_c20_mg_vel_c5] = f1[i_residual_set_c20_mg_vel_c5] - r1[i_residual_set_c20_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_71!(__inl_residual_set_20_11_mg_vel_c5, lv1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_20_11_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c20_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c20_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c20_mg_vel_c5]
            r1[v_zero_at_c2_residual_set_c20_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_72!(__inl_restrict_to_21_4_mg_vel_c5, f0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_21_4_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            j_restrict_to_c21_mg_vel_c5 = 1 + (__tid - 1)
            f0[j_restrict_to_c21_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_73!(__inl_restrict_to_21_3_mg_vel_c5, f0, par1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_21_3_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_restrict_to_c21_mg_vel_c5 = 1 + (__tid - 1)
            p1_restrict_to_c21_mg_vel_c5 = par1[i_restrict_to_c21_mg_vel_c5, 1]
            p2_restrict_to_c21_mg_vel_c5 = par1[i_restrict_to_c21_mg_vel_c5, 2]
            h_restrict_to_c21_mg_vel_c5 = 0.5 * r1[i_restrict_to_c21_mg_vel_c5]
            __stade_wa_add!(f0, p1_restrict_to_c21_mg_vel_c5, h_restrict_to_c21_mg_vel_c5)
            __stade_wa_add!(f0, p2_restrict_to_c21_mg_vel_c5, h_restrict_to_c21_mg_vel_c5)
            return nothing
        end
end

function cuda_kernel_root_step_74!(__inl_zero_at_22_3_mg_vel_c5, f0, lv0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_22_3_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c22_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c22_mg_vel_c5 = lv0[k_zero_at_c22_mg_vel_c5]
            f0[v_zero_at_c22_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_75!(__inl_fill_zero_23_2_mg_vel_c5, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_fill_zero_23_2_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_fill_zero_c23_mg_vel_c5 = 1 + (__tid - 1)
            u0[i_fill_zero_c23_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_76!(__inl_cheb_sweep_24_19_mg_vel_c5, a_v, m0, r0, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = 1 + (__tid - 1)
            r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] = a_v[1] * m0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] * u0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_77!(__inl_cheb_sweep_24_18_mg_vel_c5, area0, b_v, c2v0, gx0, gy0, r0, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_18_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = b_v * area0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5]
            __stade_wa_add!(r0, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5))
            __stade_wa_add!(r0, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5))
            __stade_wa_add!(r0, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_78!(__inl_cheb_sweep_24_19_mg_vel_c5, f0, r0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = 1 + (__tid - 1)
            r0[i_residual_set_c1_cheb_sweep_c24_mg_vel_c5] = f0[i_residual_set_c1_cheb_sweep_c24_mg_vel_c5] - r0[i_residual_set_c1_cheb_sweep_c24_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_79!(__inl_cheb_sweep_24_17_mg_vel_c5, lv0, r0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_17_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_vel_c5 = lv0[k_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_vel_c5]
            r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_80!(__inl_cheb_sweep_24_19_mg_vel_c5, dg0, e0, r0, theta_cheb_sweep_c24_mg_vel_c5, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c24_mg_vel_c5 = 1 + (__tid - 1)
            e0[i_cheb_sweep_c24_mg_vel_c5] = r0[i_cheb_sweep_c24_mg_vel_c5] / (dg0[i_cheb_sweep_c24_mg_vel_c5] * theta_cheb_sweep_c24_mg_vel_c5)
            u0[i_cheb_sweep_c24_mg_vel_c5] = u0[i_cheb_sweep_c24_mg_vel_c5] + e0[i_cheb_sweep_c24_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_81!(__inl_cheb_sweep_24_19_mg_vel_c5, a_v, m0, r0, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = 1 + (__tid - 1)
            r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] = a_v[1] * m0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] * u0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_82!(__inl_cheb_sweep_24_18_mg_vel_c5, area0, b_v, c2v0, gx0, gy0, r0, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_18_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = b_v * area0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5]
            __stade_wa_add!(r0, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5))
            __stade_wa_add!(r0, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5))
            __stade_wa_add!(r0, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_83!(__inl_cheb_sweep_24_19_mg_vel_c5, f0, r0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = 1 + (__tid - 1)
            r0[i_residual_set_c2_cheb_sweep_c24_mg_vel_c5] = f0[i_residual_set_c2_cheb_sweep_c24_mg_vel_c5] - r0[i_residual_set_c2_cheb_sweep_c24_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_84!(__inl_cheb_sweep_24_17_mg_vel_c5, lv0, r0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_17_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_vel_c5 = lv0[k_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_vel_c5]
            r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_85!(__inl_cheb_sweep_24_19_mg_vel_c5, delta_cheb_sweep_c24_mg_vel_c5, dg0, e0, r0, rho1_cheb_sweep_c24_mg_vel_c5, rho_cheb_sweep_c24_mg_vel_c5, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c24_mg_vel_c5 = 1 + (__tid - 1)
            e0[i2_cheb_sweep_c24_mg_vel_c5] = rho1_cheb_sweep_c24_mg_vel_c5 * rho_cheb_sweep_c24_mg_vel_c5 * e0[i2_cheb_sweep_c24_mg_vel_c5] + (((2.0rho1_cheb_sweep_c24_mg_vel_c5) / delta_cheb_sweep_c24_mg_vel_c5) * r0[i2_cheb_sweep_c24_mg_vel_c5]) / dg0[i2_cheb_sweep_c24_mg_vel_c5]
            u0[i2_cheb_sweep_c24_mg_vel_c5] = u0[i2_cheb_sweep_c24_mg_vel_c5] + e0[i2_cheb_sweep_c24_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_86!(__inl_prolong_set_25_3_mg_vel_c5, e1, par1, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_prolong_set_25_3_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_prolong_set_c25_mg_vel_c5 = 1 + (__tid - 1)
            p1_prolong_set_c25_mg_vel_c5 = par1[i_prolong_set_c25_mg_vel_c5, 1]
            p2_prolong_set_c25_mg_vel_c5 = par1[i_prolong_set_c25_mg_vel_c5, 2]
            e1[i_prolong_set_c25_mg_vel_c5] = 0.5 * (u0[p1_prolong_set_c25_mg_vel_c5] + u0[p2_prolong_set_c25_mg_vel_c5])
            return nothing
        end
end

function cuda_kernel_root_step_87!(__inl_zero_at_26_3_mg_vel_c5, e1, lv1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_26_3_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c26_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c26_mg_vel_c5 = lv1[k_zero_at_c26_mg_vel_c5]
            e1[v_zero_at_c26_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_88!(__inl_add_to_27_3_mg_vel_c5, e1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_add_to_27_3_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_add_to_c27_mg_vel_c5 = 1 + (__tid - 1)
            u1[i_add_to_c27_mg_vel_c5] = u1[i_add_to_c27_mg_vel_c5] + e1[i_add_to_c27_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_89!(__inl_cheb_sweep_28_19_mg_vel_c5, a_v, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] = a_v[1] * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_90!(__inl_cheb_sweep_28_18_mg_vel_c5, area1, b_v, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_18_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_91!(__inl_cheb_sweep_28_19_mg_vel_c5, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = 1 + (__tid - 1)
            r1[i_residual_set_c1_cheb_sweep_c28_mg_vel_c5] = f1[i_residual_set_c1_cheb_sweep_c28_mg_vel_c5] - r1[i_residual_set_c1_cheb_sweep_c28_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_92!(__inl_cheb_sweep_28_17_mg_vel_c5, lv1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_17_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_vel_c5]
            r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_93!(__inl_cheb_sweep_28_19_mg_vel_c5, dg1, e1, r1, theta_cheb_sweep_c28_mg_vel_c5, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c28_mg_vel_c5 = 1 + (__tid - 1)
            e1[i_cheb_sweep_c28_mg_vel_c5] = r1[i_cheb_sweep_c28_mg_vel_c5] / (dg1[i_cheb_sweep_c28_mg_vel_c5] * theta_cheb_sweep_c28_mg_vel_c5)
            u1[i_cheb_sweep_c28_mg_vel_c5] = u1[i_cheb_sweep_c28_mg_vel_c5] + e1[i_cheb_sweep_c28_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_94!(__inl_cheb_sweep_28_19_mg_vel_c5, a_v, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] = a_v[1] * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_95!(__inl_cheb_sweep_28_18_mg_vel_c5, area1, b_v, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_18_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = b_v * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_96!(__inl_cheb_sweep_28_19_mg_vel_c5, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = 1 + (__tid - 1)
            r1[i_residual_set_c2_cheb_sweep_c28_mg_vel_c5] = f1[i_residual_set_c2_cheb_sweep_c28_mg_vel_c5] - r1[i_residual_set_c2_cheb_sweep_c28_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_97!(__inl_cheb_sweep_28_17_mg_vel_c5, lv1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_17_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_vel_c5 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_vel_c5]
            r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_98!(__inl_cheb_sweep_28_19_mg_vel_c5, delta_cheb_sweep_c28_mg_vel_c5, dg1, e1, r1, rho1_cheb_sweep_c28_mg_vel_c5, rho_cheb_sweep_c28_mg_vel_c5, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c28_mg_vel_c5 = 1 + (__tid - 1)
            e1[i2_cheb_sweep_c28_mg_vel_c5] = rho1_cheb_sweep_c28_mg_vel_c5 * rho_cheb_sweep_c28_mg_vel_c5 * e1[i2_cheb_sweep_c28_mg_vel_c5] + (((2.0rho1_cheb_sweep_c28_mg_vel_c5) / delta_cheb_sweep_c28_mg_vel_c5) * r1[i2_cheb_sweep_c28_mg_vel_c5]) / dg1[i2_cheb_sweep_c28_mg_vel_c5]
            u1[i2_cheb_sweep_c28_mg_vel_c5] = u1[i2_cheb_sweep_c28_mg_vel_c5] + e1[i2_cheb_sweep_c28_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_99!(__inl_prolong_set_29_3_mg_vel_c5, e2, par2, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_prolong_set_29_3_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_prolong_set_c29_mg_vel_c5 = 1 + (__tid - 1)
            p1_prolong_set_c29_mg_vel_c5 = par2[i_prolong_set_c29_mg_vel_c5, 1]
            p2_prolong_set_c29_mg_vel_c5 = par2[i_prolong_set_c29_mg_vel_c5, 2]
            e2[i_prolong_set_c29_mg_vel_c5] = 0.5 * (u1[p1_prolong_set_c29_mg_vel_c5] + u1[p2_prolong_set_c29_mg_vel_c5])
            return nothing
        end
end

function cuda_kernel_root_step_100!(__inl_zero_at_30_3_mg_vel_c5, e2, lv2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_30_3_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c30_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c30_mg_vel_c5 = lv2[k_zero_at_c30_mg_vel_c5]
            e2[v_zero_at_c30_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_101!(__inl_add_to_31_3_mg_vel_c5, e2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_add_to_31_3_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_add_to_c31_mg_vel_c5 = 1 + (__tid - 1)
            u2[i_add_to_c31_mg_vel_c5] = u2[i_add_to_c31_mg_vel_c5] + e2[i_add_to_c31_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_102!(__inl_cheb_sweep_32_19_mg_vel_c5, a_v, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] = a_v[1] * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_103!(__inl_cheb_sweep_32_18_mg_vel_c5, area2, b_v, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_18_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = b_v * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_104!(__inl_cheb_sweep_32_19_mg_vel_c5, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = 1 + (__tid - 1)
            r2[i_residual_set_c1_cheb_sweep_c32_mg_vel_c5] = f2[i_residual_set_c1_cheb_sweep_c32_mg_vel_c5] - r2[i_residual_set_c1_cheb_sweep_c32_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_105!(__inl_cheb_sweep_32_17_mg_vel_c5, lv2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_17_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_vel_c5 = lv2[k_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_vel_c5]
            r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_106!(__inl_cheb_sweep_32_19_mg_vel_c5, dg2, e2, r2, theta_cheb_sweep_c32_mg_vel_c5, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c32_mg_vel_c5 = 1 + (__tid - 1)
            e2[i_cheb_sweep_c32_mg_vel_c5] = r2[i_cheb_sweep_c32_mg_vel_c5] / (dg2[i_cheb_sweep_c32_mg_vel_c5] * theta_cheb_sweep_c32_mg_vel_c5)
            u2[i_cheb_sweep_c32_mg_vel_c5] = u2[i_cheb_sweep_c32_mg_vel_c5] + e2[i_cheb_sweep_c32_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_107!(__inl_cheb_sweep_32_19_mg_vel_c5, a_v, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] = a_v[1] * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_108!(__inl_cheb_sweep_32_18_mg_vel_c5, area2, b_v, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_18_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = b_v * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_109!(__inl_cheb_sweep_32_19_mg_vel_c5, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = 1 + (__tid - 1)
            r2[i_residual_set_c2_cheb_sweep_c32_mg_vel_c5] = f2[i_residual_set_c2_cheb_sweep_c32_mg_vel_c5] - r2[i_residual_set_c2_cheb_sweep_c32_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_110!(__inl_cheb_sweep_32_17_mg_vel_c5, lv2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_17_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_vel_c5 = lv2[k_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_vel_c5]
            r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_111!(__inl_cheb_sweep_32_19_mg_vel_c5, delta_cheb_sweep_c32_mg_vel_c5, dg2, e2, r2, rho1_cheb_sweep_c32_mg_vel_c5, rho_cheb_sweep_c32_mg_vel_c5, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c32_mg_vel_c5 = 1 + (__tid - 1)
            e2[i2_cheb_sweep_c32_mg_vel_c5] = rho1_cheb_sweep_c32_mg_vel_c5 * rho_cheb_sweep_c32_mg_vel_c5 * e2[i2_cheb_sweep_c32_mg_vel_c5] + (((2.0rho1_cheb_sweep_c32_mg_vel_c5) / delta_cheb_sweep_c32_mg_vel_c5) * r2[i2_cheb_sweep_c32_mg_vel_c5]) / dg2[i2_cheb_sweep_c32_mg_vel_c5]
            u2[i2_cheb_sweep_c32_mg_vel_c5] = u2[i2_cheb_sweep_c32_mg_vel_c5] + e2[i2_cheb_sweep_c32_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_112!(__inl_prolong_set_33_3_mg_vel_c5, e3, par3, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_prolong_set_33_3_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_prolong_set_c33_mg_vel_c5 = 1 + (__tid - 1)
            p1_prolong_set_c33_mg_vel_c5 = par3[i_prolong_set_c33_mg_vel_c5, 1]
            p2_prolong_set_c33_mg_vel_c5 = par3[i_prolong_set_c33_mg_vel_c5, 2]
            e3[i_prolong_set_c33_mg_vel_c5] = 0.5 * (u2[p1_prolong_set_c33_mg_vel_c5] + u2[p2_prolong_set_c33_mg_vel_c5])
            return nothing
        end
end

function cuda_kernel_root_step_113!(__inl_zero_at_34_3_mg_vel_c5, e3, lv3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_34_3_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c34_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c34_mg_vel_c5 = lv3[k_zero_at_c34_mg_vel_c5]
            e3[v_zero_at_c34_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_114!(__inl_add_to_35_3_mg_vel_c5, e3, sx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_add_to_35_3_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_add_to_c35_mg_vel_c5 = 1 + (__tid - 1)
            sx[i_add_to_c35_mg_vel_c5] = sx[i_add_to_c35_mg_vel_c5] + e3[i_add_to_c35_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_115!(__inl_cheb_sweep_36_19_mg_vel_c5, a_v, m3, r3, sx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] = a_v[1] * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_116!(__inl_cheb_sweep_36_18_mg_vel_c5, area3, b_v, c2v3, gx3, gy3, r3, sx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_18_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = b_v * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_117!(__inl_cheb_sweep_36_19_mg_vel_c5, fx, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = 1 + (__tid - 1)
            r3[i_residual_set_c1_cheb_sweep_c36_mg_vel_c5] = fx[i_residual_set_c1_cheb_sweep_c36_mg_vel_c5] - r3[i_residual_set_c1_cheb_sweep_c36_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_118!(__inl_cheb_sweep_36_17_mg_vel_c5, lv3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_17_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_vel_c5 = lv3[k_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_vel_c5]
            r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_119!(__inl_cheb_sweep_36_19_mg_vel_c5, dg3, e3, r3, sx, theta_cheb_sweep_c36_mg_vel_c5)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c36_mg_vel_c5 = 1 + (__tid - 1)
            e3[i_cheb_sweep_c36_mg_vel_c5] = r3[i_cheb_sweep_c36_mg_vel_c5] / (dg3[i_cheb_sweep_c36_mg_vel_c5] * theta_cheb_sweep_c36_mg_vel_c5)
            sx[i_cheb_sweep_c36_mg_vel_c5] = sx[i_cheb_sweep_c36_mg_vel_c5] + e3[i_cheb_sweep_c36_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_120!(__inl_cheb_sweep_36_19_mg_vel_c5, a_v, m3, r3, sx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] = a_v[1] * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_121!(__inl_cheb_sweep_36_18_mg_vel_c5, area3, b_v, c2v3, gx3, gy3, r3, sx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_18_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = b_v * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_122!(__inl_cheb_sweep_36_19_mg_vel_c5, fx, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = 1 + (__tid - 1)
            r3[i_residual_set_c2_cheb_sweep_c36_mg_vel_c5] = fx[i_residual_set_c2_cheb_sweep_c36_mg_vel_c5] - r3[i_residual_set_c2_cheb_sweep_c36_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_123!(__inl_cheb_sweep_36_17_mg_vel_c5, lv3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_17_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_vel_c5 = lv3[k_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_vel_c5]
            r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_124!(__inl_cheb_sweep_36_19_mg_vel_c5, delta_cheb_sweep_c36_mg_vel_c5, dg3, e3, r3, rho1_cheb_sweep_c36_mg_vel_c5, rho_cheb_sweep_c36_mg_vel_c5, sx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c36_mg_vel_c5 = 1 + (__tid - 1)
            e3[i2_cheb_sweep_c36_mg_vel_c5] = rho1_cheb_sweep_c36_mg_vel_c5 * rho_cheb_sweep_c36_mg_vel_c5 * e3[i2_cheb_sweep_c36_mg_vel_c5] + (((2.0rho1_cheb_sweep_c36_mg_vel_c5) / delta_cheb_sweep_c36_mg_vel_c5) * r3[i2_cheb_sweep_c36_mg_vel_c5]) / dg3[i2_cheb_sweep_c36_mg_vel_c5]
            sx[i2_cheb_sweep_c36_mg_vel_c5] = sx[i2_cheb_sweep_c36_mg_vel_c5] + e3[i2_cheb_sweep_c36_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_125!(__inl_residual_set_37_13_mg_vel_c5, a_v, m3, r3, sx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_37_13_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c37_mg_vel_c5 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c37_mg_vel_c5] = a_v[1] * m3[i_helm_apply_c1_residual_set_c37_mg_vel_c5] * sx[i_helm_apply_c1_residual_set_c37_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_126!(__inl_residual_set_37_12_mg_vel_c5, area3, b_v, c2v3, gx3, gy3, r3, sx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_37_12_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c37_mg_vel_c5 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c37_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 1]
            n2_helm_apply_c1_residual_set_c37_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 2]
            n3_helm_apply_c1_residual_set_c37_mg_vel_c5 = c2v3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 3]
            ux_helm_apply_c1_residual_set_c37_mg_vel_c5 = gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c37_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c37_mg_vel_c5] + gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c37_mg_vel_c5]
            uy_helm_apply_c1_residual_set_c37_mg_vel_c5 = gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 1] * sx[n1_helm_apply_c1_residual_set_c37_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 2] * sx[n2_helm_apply_c1_residual_set_c37_mg_vel_c5] + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 3] * sx[n3_helm_apply_c1_residual_set_c37_mg_vel_c5]
            w_helm_apply_c1_residual_set_c37_mg_vel_c5 = b_v * area3[c_helm_apply_c1_residual_set_c37_mg_vel_c5]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c37_mg_vel_c5, w_helm_apply_c1_residual_set_c37_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 1] * ux_helm_apply_c1_residual_set_c37_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 1] * uy_helm_apply_c1_residual_set_c37_mg_vel_c5))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c37_mg_vel_c5, w_helm_apply_c1_residual_set_c37_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 2] * ux_helm_apply_c1_residual_set_c37_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 2] * uy_helm_apply_c1_residual_set_c37_mg_vel_c5))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c37_mg_vel_c5, w_helm_apply_c1_residual_set_c37_mg_vel_c5 * (gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 3] * ux_helm_apply_c1_residual_set_c37_mg_vel_c5 + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c5, 3] * uy_helm_apply_c1_residual_set_c37_mg_vel_c5))
            return nothing
        end
end

function cuda_kernel_root_step_127!(__inl_residual_set_37_13_mg_vel_c5, fx, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_37_13_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c37_mg_vel_c5 = 1 + (__tid - 1)
            r3[i_residual_set_c37_mg_vel_c5] = fx[i_residual_set_c37_mg_vel_c5] - r3[i_residual_set_c37_mg_vel_c5]
            return nothing
        end
end

function cuda_kernel_root_step_128!(__inl_residual_set_37_11_mg_vel_c5, lv3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_37_11_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c37_mg_vel_c5 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c37_mg_vel_c5 = lv3[k_zero_at_c2_residual_set_c37_mg_vel_c5]
            r3[v_zero_at_c2_residual_set_c37_mg_vel_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_129!(__inl_sqnorm_set_38_2_mg_vel_c5, r3, rnv)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_sqnorm_set_38_2_mg_vel_c5 - 1, 1) + 1
                return nothing
            end
            i_sqnorm_set_c38_mg_vel_c5 = 1 + (__tid - 1)
            __stade_wa_add!(rnv, 1, r3[i_sqnorm_set_c38_mg_vel_c5] * r3[i_sqnorm_set_c38_mg_vel_c5])
            return nothing
        end
end

function cuda_kernel_root_step_130!(__inl_sqnorm_set_38_2_mg_vel_c5, r3, rnv)
    @inbounds begin
            __rb_n = div(__inl_sqnorm_set_38_2_mg_vel_c5 - 1, 1) + 1
            __rb_acc = zero(eltype(rnv))
            __rb_t = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            __rb_stride = (gridDim()).x * (blockDim()).x
            while __rb_t <= __rb_n
                i_sqnorm_set_c38_mg_vel_c5 = 1 + (__rb_t - 1)
                __rb_acc = __rb_acc + oftype(__rb_acc, r3[i_sqnorm_set_c38_mg_vel_c5] * r3[i_sqnorm_set_c38_mg_vel_c5])
                __rb_t = __rb_t + __rb_stride
            end
            __rb_acc = __stade_rb_sum(__rb_acc)
            if (threadIdx()).x == 1
                CUDA.@atomic rnv[1] += __rb_acc
            end
            return nothing
        end
end

function cuda_kernel_root_step_131!(__inl_diag_set_1_5_mg_vel_c6, a_v, b_v, dg0, kd0, m0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_diag_set_1_5_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_diag_set_c1_mg_vel_c6 = 1 + (__tid - 1)
            dg0[i_diag_set_c1_mg_vel_c6] = a_v[1] * m0[i_diag_set_c1_mg_vel_c6] + b_v * kd0[i_diag_set_c1_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_132!(__inl_diag_set_2_5_mg_vel_c6, a_v, b_v, dg1, kd1, m1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_diag_set_2_5_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_diag_set_c2_mg_vel_c6 = 1 + (__tid - 1)
            dg1[i_diag_set_c2_mg_vel_c6] = a_v[1] * m1[i_diag_set_c2_mg_vel_c6] + b_v * kd1[i_diag_set_c2_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_133!(__inl_diag_set_3_5_mg_vel_c6, a_v, b_v, dg2, kd2, m2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_diag_set_3_5_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_diag_set_c3_mg_vel_c6 = 1 + (__tid - 1)
            dg2[i_diag_set_c3_mg_vel_c6] = a_v[1] * m2[i_diag_set_c3_mg_vel_c6] + b_v * kd2[i_diag_set_c3_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_134!(__inl_diag_set_4_5_mg_vel_c6, a_v, b_v, dg3, kd3, m3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_diag_set_4_5_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_diag_set_c4_mg_vel_c6 = 1 + (__tid - 1)
            dg3[i_diag_set_c4_mg_vel_c6] = a_v[1] * m3[i_diag_set_c4_mg_vel_c6] + b_v * kd3[i_diag_set_c4_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_135!(__inl_zero_at_5_3_mg_vel_c6, fy, lv3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_5_3_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c5_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c5_mg_vel_c6 = lv3[k_zero_at_c5_mg_vel_c6]
            fy[v_zero_at_c5_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_136!(__inl_sqnorm_set_6_2_mg_vel_c6, fy, rnv)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_sqnorm_set_6_2_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_sqnorm_set_c6_mg_vel_c6 = 1 + (__tid - 1)
            __stade_wa_add!(rnv, 1, fy[i_sqnorm_set_c6_mg_vel_c6] * fy[i_sqnorm_set_c6_mg_vel_c6])
            return nothing
        end
end

function cuda_kernel_root_step_137!(__inl_sqnorm_set_6_2_mg_vel_c6, fy, rnv)
    @inbounds begin
            __rb_n = div(__inl_sqnorm_set_6_2_mg_vel_c6 - 1, 1) + 1
            __rb_acc = zero(eltype(rnv))
            __rb_t = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            __rb_stride = (gridDim()).x * (blockDim()).x
            while __rb_t <= __rb_n
                i_sqnorm_set_c6_mg_vel_c6 = 1 + (__rb_t - 1)
                __rb_acc = __rb_acc + oftype(__rb_acc, fy[i_sqnorm_set_c6_mg_vel_c6] * fy[i_sqnorm_set_c6_mg_vel_c6])
                __rb_t = __rb_t + __rb_stride
            end
            __rb_acc = __stade_rb_sum(__rb_acc)
            if (threadIdx()).x == 1
                CUDA.@atomic rnv[1] += __rb_acc
            end
            return nothing
        end
end

function cuda_kernel_root_step_138!(__inl_residual_set_7_13_mg_vel_c6, a_v, m3, r3, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_7_13_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c7_mg_vel_c6 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c7_mg_vel_c6] = a_v[1] * m3[i_helm_apply_c1_residual_set_c7_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c7_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_139!(__inl_residual_set_7_12_mg_vel_c6, area3, b_v, c2v3, gx3, gy3, r3, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_7_12_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c7_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c7_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c7_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c7_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c7_mg_vel_c6 = gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c7_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c7_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c7_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c7_mg_vel_c6 = gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c7_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c7_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c7_mg_vel_c6]
            w_helm_apply_c1_residual_set_c7_mg_vel_c6 = b_v * area3[c_helm_apply_c1_residual_set_c7_mg_vel_c6]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c7_mg_vel_c6, w_helm_apply_c1_residual_set_c7_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c7_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c7_mg_vel_c6))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c7_mg_vel_c6, w_helm_apply_c1_residual_set_c7_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c7_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c7_mg_vel_c6))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c7_mg_vel_c6, w_helm_apply_c1_residual_set_c7_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c7_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c7_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c7_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_140!(__inl_residual_set_7_13_mg_vel_c6, fy, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_7_13_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c7_mg_vel_c6 = 1 + (__tid - 1)
            r3[i_residual_set_c7_mg_vel_c6] = fy[i_residual_set_c7_mg_vel_c6] - r3[i_residual_set_c7_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_141!(__inl_residual_set_7_11_mg_vel_c6, lv3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_7_11_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c7_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c7_mg_vel_c6 = lv3[k_zero_at_c2_residual_set_c7_mg_vel_c6]
            r3[v_zero_at_c2_residual_set_c7_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_142!(__inl_sqnorm_set_8_2_mg_vel_c6, r3, rnv)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_sqnorm_set_8_2_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_sqnorm_set_c8_mg_vel_c6 = 1 + (__tid - 1)
            __stade_wa_add!(rnv, 1, r3[i_sqnorm_set_c8_mg_vel_c6] * r3[i_sqnorm_set_c8_mg_vel_c6])
            return nothing
        end
end

function cuda_kernel_root_step_143!(__inl_sqnorm_set_8_2_mg_vel_c6, r3, rnv)
    @inbounds begin
            __rb_n = div(__inl_sqnorm_set_8_2_mg_vel_c6 - 1, 1) + 1
            __rb_acc = zero(eltype(rnv))
            __rb_t = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            __rb_stride = (gridDim()).x * (blockDim()).x
            while __rb_t <= __rb_n
                i_sqnorm_set_c8_mg_vel_c6 = 1 + (__rb_t - 1)
                __rb_acc = __rb_acc + oftype(__rb_acc, r3[i_sqnorm_set_c8_mg_vel_c6] * r3[i_sqnorm_set_c8_mg_vel_c6])
                __rb_t = __rb_t + __rb_stride
            end
            __rb_acc = __stade_rb_sum(__rb_acc)
            if (threadIdx()).x == 1
                CUDA.@atomic rnv[1] += __rb_acc
            end
            return nothing
        end
end

function cuda_kernel_root_step_144!(__inl_cheb_sweep_9_19_mg_vel_c6, a_v, m3, r3, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] = a_v[1] * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_145!(__inl_cheb_sweep_9_18_mg_vel_c6, area3, b_v, c2v3, gx3, gy3, r3, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_18_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = b_v * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_146!(__inl_cheb_sweep_9_19_mg_vel_c6, fy, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = 1 + (__tid - 1)
            r3[i_residual_set_c1_cheb_sweep_c9_mg_vel_c6] = fy[i_residual_set_c1_cheb_sweep_c9_mg_vel_c6] - r3[i_residual_set_c1_cheb_sweep_c9_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_147!(__inl_cheb_sweep_9_17_mg_vel_c6, lv3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_17_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_vel_c6 = lv3[k_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_vel_c6]
            r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_148!(__inl_cheb_sweep_9_19_mg_vel_c6, dg3, e3, r3, sy, theta_cheb_sweep_c9_mg_vel_c6)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c9_mg_vel_c6 = 1 + (__tid - 1)
            e3[i_cheb_sweep_c9_mg_vel_c6] = r3[i_cheb_sweep_c9_mg_vel_c6] / (dg3[i_cheb_sweep_c9_mg_vel_c6] * theta_cheb_sweep_c9_mg_vel_c6)
            sy[i_cheb_sweep_c9_mg_vel_c6] = sy[i_cheb_sweep_c9_mg_vel_c6] + e3[i_cheb_sweep_c9_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_149!(__inl_cheb_sweep_9_19_mg_vel_c6, a_v, m3, r3, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] = a_v[1] * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_150!(__inl_cheb_sweep_9_18_mg_vel_c6, area3, b_v, c2v3, gx3, gy3, r3, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_18_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = b_v * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_151!(__inl_cheb_sweep_9_19_mg_vel_c6, fy, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = 1 + (__tid - 1)
            r3[i_residual_set_c2_cheb_sweep_c9_mg_vel_c6] = fy[i_residual_set_c2_cheb_sweep_c9_mg_vel_c6] - r3[i_residual_set_c2_cheb_sweep_c9_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_152!(__inl_cheb_sweep_9_17_mg_vel_c6, lv3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_17_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_vel_c6 = lv3[k_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_vel_c6]
            r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_153!(__inl_cheb_sweep_9_19_mg_vel_c6, delta_cheb_sweep_c9_mg_vel_c6, dg3, e3, r3, rho1_cheb_sweep_c9_mg_vel_c6, rho_cheb_sweep_c9_mg_vel_c6, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c9_mg_vel_c6 = 1 + (__tid - 1)
            e3[i2_cheb_sweep_c9_mg_vel_c6] = rho1_cheb_sweep_c9_mg_vel_c6 * rho_cheb_sweep_c9_mg_vel_c6 * e3[i2_cheb_sweep_c9_mg_vel_c6] + (((2.0rho1_cheb_sweep_c9_mg_vel_c6) / delta_cheb_sweep_c9_mg_vel_c6) * r3[i2_cheb_sweep_c9_mg_vel_c6]) / dg3[i2_cheb_sweep_c9_mg_vel_c6]
            sy[i2_cheb_sweep_c9_mg_vel_c6] = sy[i2_cheb_sweep_c9_mg_vel_c6] + e3[i2_cheb_sweep_c9_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_154!(__inl_residual_set_10_13_mg_vel_c6, a_v, m3, r3, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_10_13_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c10_mg_vel_c6 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c10_mg_vel_c6] = a_v[1] * m3[i_helm_apply_c1_residual_set_c10_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c10_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_155!(__inl_residual_set_10_12_mg_vel_c6, area3, b_v, c2v3, gx3, gy3, r3, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_10_12_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c10_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c10_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c10_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c10_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c10_mg_vel_c6 = gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c10_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c10_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c10_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c10_mg_vel_c6 = gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c10_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c10_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c10_mg_vel_c6]
            w_helm_apply_c1_residual_set_c10_mg_vel_c6 = b_v * area3[c_helm_apply_c1_residual_set_c10_mg_vel_c6]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c10_mg_vel_c6, w_helm_apply_c1_residual_set_c10_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c10_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c10_mg_vel_c6))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c10_mg_vel_c6, w_helm_apply_c1_residual_set_c10_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c10_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c10_mg_vel_c6))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c10_mg_vel_c6, w_helm_apply_c1_residual_set_c10_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c10_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c10_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c10_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_156!(__inl_residual_set_10_13_mg_vel_c6, fy, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_10_13_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c10_mg_vel_c6 = 1 + (__tid - 1)
            r3[i_residual_set_c10_mg_vel_c6] = fy[i_residual_set_c10_mg_vel_c6] - r3[i_residual_set_c10_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_157!(__inl_residual_set_10_11_mg_vel_c6, lv3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_10_11_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c10_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c10_mg_vel_c6 = lv3[k_zero_at_c2_residual_set_c10_mg_vel_c6]
            r3[v_zero_at_c2_residual_set_c10_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_158!(__inl_restrict_to_11_4_mg_vel_c6, f2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_11_4_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            j_restrict_to_c11_mg_vel_c6 = 1 + (__tid - 1)
            f2[j_restrict_to_c11_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_159!(__inl_restrict_to_11_3_mg_vel_c6, f2, par3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_11_3_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_restrict_to_c11_mg_vel_c6 = 1 + (__tid - 1)
            p1_restrict_to_c11_mg_vel_c6 = par3[i_restrict_to_c11_mg_vel_c6, 1]
            p2_restrict_to_c11_mg_vel_c6 = par3[i_restrict_to_c11_mg_vel_c6, 2]
            h_restrict_to_c11_mg_vel_c6 = 0.5 * r3[i_restrict_to_c11_mg_vel_c6]
            __stade_wa_add!(f2, p1_restrict_to_c11_mg_vel_c6, h_restrict_to_c11_mg_vel_c6)
            __stade_wa_add!(f2, p2_restrict_to_c11_mg_vel_c6, h_restrict_to_c11_mg_vel_c6)
            return nothing
        end
end

function cuda_kernel_root_step_160!(__inl_zero_at_12_3_mg_vel_c6, f2, lv2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_12_3_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c12_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c12_mg_vel_c6 = lv2[k_zero_at_c12_mg_vel_c6]
            f2[v_zero_at_c12_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_161!(__inl_fill_zero_13_2_mg_vel_c6, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_fill_zero_13_2_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_fill_zero_c13_mg_vel_c6 = 1 + (__tid - 1)
            u2[i_fill_zero_c13_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_162!(__inl_cheb_sweep_14_19_mg_vel_c6, a_v, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] = a_v[1] * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_163!(__inl_cheb_sweep_14_18_mg_vel_c6, area2, b_v, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_18_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = b_v * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_164!(__inl_cheb_sweep_14_19_mg_vel_c6, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = 1 + (__tid - 1)
            r2[i_residual_set_c1_cheb_sweep_c14_mg_vel_c6] = f2[i_residual_set_c1_cheb_sweep_c14_mg_vel_c6] - r2[i_residual_set_c1_cheb_sweep_c14_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_165!(__inl_cheb_sweep_14_17_mg_vel_c6, lv2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_17_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_vel_c6 = lv2[k_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_vel_c6]
            r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_166!(__inl_cheb_sweep_14_19_mg_vel_c6, dg2, e2, r2, theta_cheb_sweep_c14_mg_vel_c6, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c14_mg_vel_c6 = 1 + (__tid - 1)
            e2[i_cheb_sweep_c14_mg_vel_c6] = r2[i_cheb_sweep_c14_mg_vel_c6] / (dg2[i_cheb_sweep_c14_mg_vel_c6] * theta_cheb_sweep_c14_mg_vel_c6)
            u2[i_cheb_sweep_c14_mg_vel_c6] = u2[i_cheb_sweep_c14_mg_vel_c6] + e2[i_cheb_sweep_c14_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_167!(__inl_cheb_sweep_14_19_mg_vel_c6, a_v, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] = a_v[1] * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_168!(__inl_cheb_sweep_14_18_mg_vel_c6, area2, b_v, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_18_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = b_v * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_169!(__inl_cheb_sweep_14_19_mg_vel_c6, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = 1 + (__tid - 1)
            r2[i_residual_set_c2_cheb_sweep_c14_mg_vel_c6] = f2[i_residual_set_c2_cheb_sweep_c14_mg_vel_c6] - r2[i_residual_set_c2_cheb_sweep_c14_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_170!(__inl_cheb_sweep_14_17_mg_vel_c6, lv2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_17_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_vel_c6 = lv2[k_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_vel_c6]
            r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_171!(__inl_cheb_sweep_14_19_mg_vel_c6, delta_cheb_sweep_c14_mg_vel_c6, dg2, e2, r2, rho1_cheb_sweep_c14_mg_vel_c6, rho_cheb_sweep_c14_mg_vel_c6, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c14_mg_vel_c6 = 1 + (__tid - 1)
            e2[i2_cheb_sweep_c14_mg_vel_c6] = rho1_cheb_sweep_c14_mg_vel_c6 * rho_cheb_sweep_c14_mg_vel_c6 * e2[i2_cheb_sweep_c14_mg_vel_c6] + (((2.0rho1_cheb_sweep_c14_mg_vel_c6) / delta_cheb_sweep_c14_mg_vel_c6) * r2[i2_cheb_sweep_c14_mg_vel_c6]) / dg2[i2_cheb_sweep_c14_mg_vel_c6]
            u2[i2_cheb_sweep_c14_mg_vel_c6] = u2[i2_cheb_sweep_c14_mg_vel_c6] + e2[i2_cheb_sweep_c14_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_172!(__inl_residual_set_15_13_mg_vel_c6, a_v, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_15_13_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c15_mg_vel_c6 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c15_mg_vel_c6] = a_v[1] * m2[i_helm_apply_c1_residual_set_c15_mg_vel_c6] * u2[i_helm_apply_c1_residual_set_c15_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_173!(__inl_residual_set_15_12_mg_vel_c6, area2, b_v, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_15_12_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c15_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c15_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c15_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c15_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c15_mg_vel_c6 = gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c15_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c15_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c15_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c15_mg_vel_c6 = gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c15_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c15_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c15_mg_vel_c6]
            w_helm_apply_c1_residual_set_c15_mg_vel_c6 = b_v * area2[c_helm_apply_c1_residual_set_c15_mg_vel_c6]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c15_mg_vel_c6, w_helm_apply_c1_residual_set_c15_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c15_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c15_mg_vel_c6))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c15_mg_vel_c6, w_helm_apply_c1_residual_set_c15_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c15_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c15_mg_vel_c6))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c15_mg_vel_c6, w_helm_apply_c1_residual_set_c15_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c15_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c15_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c15_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_174!(__inl_residual_set_15_13_mg_vel_c6, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_15_13_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c15_mg_vel_c6 = 1 + (__tid - 1)
            r2[i_residual_set_c15_mg_vel_c6] = f2[i_residual_set_c15_mg_vel_c6] - r2[i_residual_set_c15_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_175!(__inl_residual_set_15_11_mg_vel_c6, lv2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_15_11_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c15_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c15_mg_vel_c6 = lv2[k_zero_at_c2_residual_set_c15_mg_vel_c6]
            r2[v_zero_at_c2_residual_set_c15_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_176!(__inl_restrict_to_16_4_mg_vel_c6, f1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_16_4_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            j_restrict_to_c16_mg_vel_c6 = 1 + (__tid - 1)
            f1[j_restrict_to_c16_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_177!(__inl_restrict_to_16_3_mg_vel_c6, f1, par2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_16_3_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_restrict_to_c16_mg_vel_c6 = 1 + (__tid - 1)
            p1_restrict_to_c16_mg_vel_c6 = par2[i_restrict_to_c16_mg_vel_c6, 1]
            p2_restrict_to_c16_mg_vel_c6 = par2[i_restrict_to_c16_mg_vel_c6, 2]
            h_restrict_to_c16_mg_vel_c6 = 0.5 * r2[i_restrict_to_c16_mg_vel_c6]
            __stade_wa_add!(f1, p1_restrict_to_c16_mg_vel_c6, h_restrict_to_c16_mg_vel_c6)
            __stade_wa_add!(f1, p2_restrict_to_c16_mg_vel_c6, h_restrict_to_c16_mg_vel_c6)
            return nothing
        end
end

function cuda_kernel_root_step_178!(__inl_zero_at_17_3_mg_vel_c6, f1, lv1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_17_3_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c17_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c17_mg_vel_c6 = lv1[k_zero_at_c17_mg_vel_c6]
            f1[v_zero_at_c17_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_179!(__inl_fill_zero_18_2_mg_vel_c6, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_fill_zero_18_2_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_fill_zero_c18_mg_vel_c6 = 1 + (__tid - 1)
            u1[i_fill_zero_c18_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_180!(__inl_cheb_sweep_19_19_mg_vel_c6, a_v, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] = a_v[1] * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_181!(__inl_cheb_sweep_19_18_mg_vel_c6, area1, b_v, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_18_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_182!(__inl_cheb_sweep_19_19_mg_vel_c6, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = 1 + (__tid - 1)
            r1[i_residual_set_c1_cheb_sweep_c19_mg_vel_c6] = f1[i_residual_set_c1_cheb_sweep_c19_mg_vel_c6] - r1[i_residual_set_c1_cheb_sweep_c19_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_183!(__inl_cheb_sweep_19_17_mg_vel_c6, lv1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_17_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_vel_c6]
            r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_184!(__inl_cheb_sweep_19_19_mg_vel_c6, dg1, e1, r1, theta_cheb_sweep_c19_mg_vel_c6, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c19_mg_vel_c6 = 1 + (__tid - 1)
            e1[i_cheb_sweep_c19_mg_vel_c6] = r1[i_cheb_sweep_c19_mg_vel_c6] / (dg1[i_cheb_sweep_c19_mg_vel_c6] * theta_cheb_sweep_c19_mg_vel_c6)
            u1[i_cheb_sweep_c19_mg_vel_c6] = u1[i_cheb_sweep_c19_mg_vel_c6] + e1[i_cheb_sweep_c19_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_185!(__inl_cheb_sweep_19_19_mg_vel_c6, a_v, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] = a_v[1] * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_186!(__inl_cheb_sweep_19_18_mg_vel_c6, area1, b_v, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_18_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_187!(__inl_cheb_sweep_19_19_mg_vel_c6, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = 1 + (__tid - 1)
            r1[i_residual_set_c2_cheb_sweep_c19_mg_vel_c6] = f1[i_residual_set_c2_cheb_sweep_c19_mg_vel_c6] - r1[i_residual_set_c2_cheb_sweep_c19_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_188!(__inl_cheb_sweep_19_17_mg_vel_c6, lv1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_17_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_vel_c6]
            r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_189!(__inl_cheb_sweep_19_19_mg_vel_c6, delta_cheb_sweep_c19_mg_vel_c6, dg1, e1, r1, rho1_cheb_sweep_c19_mg_vel_c6, rho_cheb_sweep_c19_mg_vel_c6, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c19_mg_vel_c6 = 1 + (__tid - 1)
            e1[i2_cheb_sweep_c19_mg_vel_c6] = rho1_cheb_sweep_c19_mg_vel_c6 * rho_cheb_sweep_c19_mg_vel_c6 * e1[i2_cheb_sweep_c19_mg_vel_c6] + (((2.0rho1_cheb_sweep_c19_mg_vel_c6) / delta_cheb_sweep_c19_mg_vel_c6) * r1[i2_cheb_sweep_c19_mg_vel_c6]) / dg1[i2_cheb_sweep_c19_mg_vel_c6]
            u1[i2_cheb_sweep_c19_mg_vel_c6] = u1[i2_cheb_sweep_c19_mg_vel_c6] + e1[i2_cheb_sweep_c19_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_190!(__inl_residual_set_20_13_mg_vel_c6, a_v, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_20_13_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c20_mg_vel_c6 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c20_mg_vel_c6] = a_v[1] * m1[i_helm_apply_c1_residual_set_c20_mg_vel_c6] * u1[i_helm_apply_c1_residual_set_c20_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_191!(__inl_residual_set_20_12_mg_vel_c6, area1, b_v, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_20_12_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c20_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c20_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c20_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c20_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c20_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c20_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c20_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c20_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c20_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c20_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c20_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c20_mg_vel_c6]
            w_helm_apply_c1_residual_set_c20_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c20_mg_vel_c6]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c20_mg_vel_c6, w_helm_apply_c1_residual_set_c20_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c20_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c20_mg_vel_c6))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c20_mg_vel_c6, w_helm_apply_c1_residual_set_c20_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c20_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c20_mg_vel_c6))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c20_mg_vel_c6, w_helm_apply_c1_residual_set_c20_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c20_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c20_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c20_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_192!(__inl_residual_set_20_13_mg_vel_c6, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_20_13_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c20_mg_vel_c6 = 1 + (__tid - 1)
            r1[i_residual_set_c20_mg_vel_c6] = f1[i_residual_set_c20_mg_vel_c6] - r1[i_residual_set_c20_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_193!(__inl_residual_set_20_11_mg_vel_c6, lv1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_20_11_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c20_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c20_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c20_mg_vel_c6]
            r1[v_zero_at_c2_residual_set_c20_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_194!(__inl_restrict_to_21_4_mg_vel_c6, f0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_21_4_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            j_restrict_to_c21_mg_vel_c6 = 1 + (__tid - 1)
            f0[j_restrict_to_c21_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_195!(__inl_restrict_to_21_3_mg_vel_c6, f0, par1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_21_3_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_restrict_to_c21_mg_vel_c6 = 1 + (__tid - 1)
            p1_restrict_to_c21_mg_vel_c6 = par1[i_restrict_to_c21_mg_vel_c6, 1]
            p2_restrict_to_c21_mg_vel_c6 = par1[i_restrict_to_c21_mg_vel_c6, 2]
            h_restrict_to_c21_mg_vel_c6 = 0.5 * r1[i_restrict_to_c21_mg_vel_c6]
            __stade_wa_add!(f0, p1_restrict_to_c21_mg_vel_c6, h_restrict_to_c21_mg_vel_c6)
            __stade_wa_add!(f0, p2_restrict_to_c21_mg_vel_c6, h_restrict_to_c21_mg_vel_c6)
            return nothing
        end
end

function cuda_kernel_root_step_196!(__inl_zero_at_22_3_mg_vel_c6, f0, lv0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_22_3_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c22_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c22_mg_vel_c6 = lv0[k_zero_at_c22_mg_vel_c6]
            f0[v_zero_at_c22_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_197!(__inl_fill_zero_23_2_mg_vel_c6, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_fill_zero_23_2_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_fill_zero_c23_mg_vel_c6 = 1 + (__tid - 1)
            u0[i_fill_zero_c23_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_198!(__inl_cheb_sweep_24_19_mg_vel_c6, a_v, m0, r0, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = 1 + (__tid - 1)
            r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] = a_v[1] * m0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] * u0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_199!(__inl_cheb_sweep_24_18_mg_vel_c6, area0, b_v, c2v0, gx0, gy0, r0, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_18_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = b_v * area0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6]
            __stade_wa_add!(r0, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6))
            __stade_wa_add!(r0, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6))
            __stade_wa_add!(r0, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_200!(__inl_cheb_sweep_24_19_mg_vel_c6, f0, r0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = 1 + (__tid - 1)
            r0[i_residual_set_c1_cheb_sweep_c24_mg_vel_c6] = f0[i_residual_set_c1_cheb_sweep_c24_mg_vel_c6] - r0[i_residual_set_c1_cheb_sweep_c24_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_201!(__inl_cheb_sweep_24_17_mg_vel_c6, lv0, r0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_17_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_vel_c6 = lv0[k_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_vel_c6]
            r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_202!(__inl_cheb_sweep_24_19_mg_vel_c6, dg0, e0, r0, theta_cheb_sweep_c24_mg_vel_c6, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c24_mg_vel_c6 = 1 + (__tid - 1)
            e0[i_cheb_sweep_c24_mg_vel_c6] = r0[i_cheb_sweep_c24_mg_vel_c6] / (dg0[i_cheb_sweep_c24_mg_vel_c6] * theta_cheb_sweep_c24_mg_vel_c6)
            u0[i_cheb_sweep_c24_mg_vel_c6] = u0[i_cheb_sweep_c24_mg_vel_c6] + e0[i_cheb_sweep_c24_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_203!(__inl_cheb_sweep_24_19_mg_vel_c6, a_v, m0, r0, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = 1 + (__tid - 1)
            r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] = a_v[1] * m0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] * u0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_204!(__inl_cheb_sweep_24_18_mg_vel_c6, area0, b_v, c2v0, gx0, gy0, r0, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_18_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = b_v * area0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6]
            __stade_wa_add!(r0, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6))
            __stade_wa_add!(r0, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6))
            __stade_wa_add!(r0, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_205!(__inl_cheb_sweep_24_19_mg_vel_c6, f0, r0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = 1 + (__tid - 1)
            r0[i_residual_set_c2_cheb_sweep_c24_mg_vel_c6] = f0[i_residual_set_c2_cheb_sweep_c24_mg_vel_c6] - r0[i_residual_set_c2_cheb_sweep_c24_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_206!(__inl_cheb_sweep_24_17_mg_vel_c6, lv0, r0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_17_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_vel_c6 = lv0[k_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_vel_c6]
            r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_207!(__inl_cheb_sweep_24_19_mg_vel_c6, delta_cheb_sweep_c24_mg_vel_c6, dg0, e0, r0, rho1_cheb_sweep_c24_mg_vel_c6, rho_cheb_sweep_c24_mg_vel_c6, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c24_mg_vel_c6 = 1 + (__tid - 1)
            e0[i2_cheb_sweep_c24_mg_vel_c6] = rho1_cheb_sweep_c24_mg_vel_c6 * rho_cheb_sweep_c24_mg_vel_c6 * e0[i2_cheb_sweep_c24_mg_vel_c6] + (((2.0rho1_cheb_sweep_c24_mg_vel_c6) / delta_cheb_sweep_c24_mg_vel_c6) * r0[i2_cheb_sweep_c24_mg_vel_c6]) / dg0[i2_cheb_sweep_c24_mg_vel_c6]
            u0[i2_cheb_sweep_c24_mg_vel_c6] = u0[i2_cheb_sweep_c24_mg_vel_c6] + e0[i2_cheb_sweep_c24_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_208!(__inl_prolong_set_25_3_mg_vel_c6, e1, par1, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_prolong_set_25_3_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_prolong_set_c25_mg_vel_c6 = 1 + (__tid - 1)
            p1_prolong_set_c25_mg_vel_c6 = par1[i_prolong_set_c25_mg_vel_c6, 1]
            p2_prolong_set_c25_mg_vel_c6 = par1[i_prolong_set_c25_mg_vel_c6, 2]
            e1[i_prolong_set_c25_mg_vel_c6] = 0.5 * (u0[p1_prolong_set_c25_mg_vel_c6] + u0[p2_prolong_set_c25_mg_vel_c6])
            return nothing
        end
end

function cuda_kernel_root_step_209!(__inl_zero_at_26_3_mg_vel_c6, e1, lv1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_26_3_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c26_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c26_mg_vel_c6 = lv1[k_zero_at_c26_mg_vel_c6]
            e1[v_zero_at_c26_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_210!(__inl_add_to_27_3_mg_vel_c6, e1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_add_to_27_3_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_add_to_c27_mg_vel_c6 = 1 + (__tid - 1)
            u1[i_add_to_c27_mg_vel_c6] = u1[i_add_to_c27_mg_vel_c6] + e1[i_add_to_c27_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_211!(__inl_cheb_sweep_28_19_mg_vel_c6, a_v, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] = a_v[1] * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_212!(__inl_cheb_sweep_28_18_mg_vel_c6, area1, b_v, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_18_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_213!(__inl_cheb_sweep_28_19_mg_vel_c6, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = 1 + (__tid - 1)
            r1[i_residual_set_c1_cheb_sweep_c28_mg_vel_c6] = f1[i_residual_set_c1_cheb_sweep_c28_mg_vel_c6] - r1[i_residual_set_c1_cheb_sweep_c28_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_214!(__inl_cheb_sweep_28_17_mg_vel_c6, lv1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_17_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_vel_c6]
            r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_215!(__inl_cheb_sweep_28_19_mg_vel_c6, dg1, e1, r1, theta_cheb_sweep_c28_mg_vel_c6, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c28_mg_vel_c6 = 1 + (__tid - 1)
            e1[i_cheb_sweep_c28_mg_vel_c6] = r1[i_cheb_sweep_c28_mg_vel_c6] / (dg1[i_cheb_sweep_c28_mg_vel_c6] * theta_cheb_sweep_c28_mg_vel_c6)
            u1[i_cheb_sweep_c28_mg_vel_c6] = u1[i_cheb_sweep_c28_mg_vel_c6] + e1[i_cheb_sweep_c28_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_216!(__inl_cheb_sweep_28_19_mg_vel_c6, a_v, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] = a_v[1] * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_217!(__inl_cheb_sweep_28_18_mg_vel_c6, area1, b_v, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_18_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = b_v * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_218!(__inl_cheb_sweep_28_19_mg_vel_c6, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = 1 + (__tid - 1)
            r1[i_residual_set_c2_cheb_sweep_c28_mg_vel_c6] = f1[i_residual_set_c2_cheb_sweep_c28_mg_vel_c6] - r1[i_residual_set_c2_cheb_sweep_c28_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_219!(__inl_cheb_sweep_28_17_mg_vel_c6, lv1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_17_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_vel_c6 = lv1[k_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_vel_c6]
            r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_220!(__inl_cheb_sweep_28_19_mg_vel_c6, delta_cheb_sweep_c28_mg_vel_c6, dg1, e1, r1, rho1_cheb_sweep_c28_mg_vel_c6, rho_cheb_sweep_c28_mg_vel_c6, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c28_mg_vel_c6 = 1 + (__tid - 1)
            e1[i2_cheb_sweep_c28_mg_vel_c6] = rho1_cheb_sweep_c28_mg_vel_c6 * rho_cheb_sweep_c28_mg_vel_c6 * e1[i2_cheb_sweep_c28_mg_vel_c6] + (((2.0rho1_cheb_sweep_c28_mg_vel_c6) / delta_cheb_sweep_c28_mg_vel_c6) * r1[i2_cheb_sweep_c28_mg_vel_c6]) / dg1[i2_cheb_sweep_c28_mg_vel_c6]
            u1[i2_cheb_sweep_c28_mg_vel_c6] = u1[i2_cheb_sweep_c28_mg_vel_c6] + e1[i2_cheb_sweep_c28_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_221!(__inl_prolong_set_29_3_mg_vel_c6, e2, par2, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_prolong_set_29_3_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_prolong_set_c29_mg_vel_c6 = 1 + (__tid - 1)
            p1_prolong_set_c29_mg_vel_c6 = par2[i_prolong_set_c29_mg_vel_c6, 1]
            p2_prolong_set_c29_mg_vel_c6 = par2[i_prolong_set_c29_mg_vel_c6, 2]
            e2[i_prolong_set_c29_mg_vel_c6] = 0.5 * (u1[p1_prolong_set_c29_mg_vel_c6] + u1[p2_prolong_set_c29_mg_vel_c6])
            return nothing
        end
end

function cuda_kernel_root_step_222!(__inl_zero_at_30_3_mg_vel_c6, e2, lv2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_30_3_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c30_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c30_mg_vel_c6 = lv2[k_zero_at_c30_mg_vel_c6]
            e2[v_zero_at_c30_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_223!(__inl_add_to_31_3_mg_vel_c6, e2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_add_to_31_3_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_add_to_c31_mg_vel_c6 = 1 + (__tid - 1)
            u2[i_add_to_c31_mg_vel_c6] = u2[i_add_to_c31_mg_vel_c6] + e2[i_add_to_c31_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_224!(__inl_cheb_sweep_32_19_mg_vel_c6, a_v, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] = a_v[1] * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_225!(__inl_cheb_sweep_32_18_mg_vel_c6, area2, b_v, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_18_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = b_v * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_226!(__inl_cheb_sweep_32_19_mg_vel_c6, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = 1 + (__tid - 1)
            r2[i_residual_set_c1_cheb_sweep_c32_mg_vel_c6] = f2[i_residual_set_c1_cheb_sweep_c32_mg_vel_c6] - r2[i_residual_set_c1_cheb_sweep_c32_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_227!(__inl_cheb_sweep_32_17_mg_vel_c6, lv2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_17_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_vel_c6 = lv2[k_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_vel_c6]
            r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_228!(__inl_cheb_sweep_32_19_mg_vel_c6, dg2, e2, r2, theta_cheb_sweep_c32_mg_vel_c6, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c32_mg_vel_c6 = 1 + (__tid - 1)
            e2[i_cheb_sweep_c32_mg_vel_c6] = r2[i_cheb_sweep_c32_mg_vel_c6] / (dg2[i_cheb_sweep_c32_mg_vel_c6] * theta_cheb_sweep_c32_mg_vel_c6)
            u2[i_cheb_sweep_c32_mg_vel_c6] = u2[i_cheb_sweep_c32_mg_vel_c6] + e2[i_cheb_sweep_c32_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_229!(__inl_cheb_sweep_32_19_mg_vel_c6, a_v, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] = a_v[1] * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_230!(__inl_cheb_sweep_32_18_mg_vel_c6, area2, b_v, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_18_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = b_v * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_231!(__inl_cheb_sweep_32_19_mg_vel_c6, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = 1 + (__tid - 1)
            r2[i_residual_set_c2_cheb_sweep_c32_mg_vel_c6] = f2[i_residual_set_c2_cheb_sweep_c32_mg_vel_c6] - r2[i_residual_set_c2_cheb_sweep_c32_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_232!(__inl_cheb_sweep_32_17_mg_vel_c6, lv2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_17_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_vel_c6 = lv2[k_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_vel_c6]
            r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_233!(__inl_cheb_sweep_32_19_mg_vel_c6, delta_cheb_sweep_c32_mg_vel_c6, dg2, e2, r2, rho1_cheb_sweep_c32_mg_vel_c6, rho_cheb_sweep_c32_mg_vel_c6, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c32_mg_vel_c6 = 1 + (__tid - 1)
            e2[i2_cheb_sweep_c32_mg_vel_c6] = rho1_cheb_sweep_c32_mg_vel_c6 * rho_cheb_sweep_c32_mg_vel_c6 * e2[i2_cheb_sweep_c32_mg_vel_c6] + (((2.0rho1_cheb_sweep_c32_mg_vel_c6) / delta_cheb_sweep_c32_mg_vel_c6) * r2[i2_cheb_sweep_c32_mg_vel_c6]) / dg2[i2_cheb_sweep_c32_mg_vel_c6]
            u2[i2_cheb_sweep_c32_mg_vel_c6] = u2[i2_cheb_sweep_c32_mg_vel_c6] + e2[i2_cheb_sweep_c32_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_234!(__inl_prolong_set_33_3_mg_vel_c6, e3, par3, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_prolong_set_33_3_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_prolong_set_c33_mg_vel_c6 = 1 + (__tid - 1)
            p1_prolong_set_c33_mg_vel_c6 = par3[i_prolong_set_c33_mg_vel_c6, 1]
            p2_prolong_set_c33_mg_vel_c6 = par3[i_prolong_set_c33_mg_vel_c6, 2]
            e3[i_prolong_set_c33_mg_vel_c6] = 0.5 * (u2[p1_prolong_set_c33_mg_vel_c6] + u2[p2_prolong_set_c33_mg_vel_c6])
            return nothing
        end
end

function cuda_kernel_root_step_235!(__inl_zero_at_34_3_mg_vel_c6, e3, lv3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_34_3_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c34_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c34_mg_vel_c6 = lv3[k_zero_at_c34_mg_vel_c6]
            e3[v_zero_at_c34_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_236!(__inl_add_to_35_3_mg_vel_c6, e3, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_add_to_35_3_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_add_to_c35_mg_vel_c6 = 1 + (__tid - 1)
            sy[i_add_to_c35_mg_vel_c6] = sy[i_add_to_c35_mg_vel_c6] + e3[i_add_to_c35_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_237!(__inl_cheb_sweep_36_19_mg_vel_c6, a_v, m3, r3, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] = a_v[1] * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_238!(__inl_cheb_sweep_36_18_mg_vel_c6, area3, b_v, c2v3, gx3, gy3, r3, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_18_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = b_v * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_239!(__inl_cheb_sweep_36_19_mg_vel_c6, fy, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = 1 + (__tid - 1)
            r3[i_residual_set_c1_cheb_sweep_c36_mg_vel_c6] = fy[i_residual_set_c1_cheb_sweep_c36_mg_vel_c6] - r3[i_residual_set_c1_cheb_sweep_c36_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_240!(__inl_cheb_sweep_36_17_mg_vel_c6, lv3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_17_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_vel_c6 = lv3[k_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_vel_c6]
            r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_241!(__inl_cheb_sweep_36_19_mg_vel_c6, dg3, e3, r3, sy, theta_cheb_sweep_c36_mg_vel_c6)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c36_mg_vel_c6 = 1 + (__tid - 1)
            e3[i_cheb_sweep_c36_mg_vel_c6] = r3[i_cheb_sweep_c36_mg_vel_c6] / (dg3[i_cheb_sweep_c36_mg_vel_c6] * theta_cheb_sweep_c36_mg_vel_c6)
            sy[i_cheb_sweep_c36_mg_vel_c6] = sy[i_cheb_sweep_c36_mg_vel_c6] + e3[i_cheb_sweep_c36_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_242!(__inl_cheb_sweep_36_19_mg_vel_c6, a_v, m3, r3, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] = a_v[1] * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_243!(__inl_cheb_sweep_36_18_mg_vel_c6, area3, b_v, c2v3, gx3, gy3, r3, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_18_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = b_v * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_244!(__inl_cheb_sweep_36_19_mg_vel_c6, fy, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = 1 + (__tid - 1)
            r3[i_residual_set_c2_cheb_sweep_c36_mg_vel_c6] = fy[i_residual_set_c2_cheb_sweep_c36_mg_vel_c6] - r3[i_residual_set_c2_cheb_sweep_c36_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_245!(__inl_cheb_sweep_36_17_mg_vel_c6, lv3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_17_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_vel_c6 = lv3[k_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_vel_c6]
            r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_246!(__inl_cheb_sweep_36_19_mg_vel_c6, delta_cheb_sweep_c36_mg_vel_c6, dg3, e3, r3, rho1_cheb_sweep_c36_mg_vel_c6, rho_cheb_sweep_c36_mg_vel_c6, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c36_mg_vel_c6 = 1 + (__tid - 1)
            e3[i2_cheb_sweep_c36_mg_vel_c6] = rho1_cheb_sweep_c36_mg_vel_c6 * rho_cheb_sweep_c36_mg_vel_c6 * e3[i2_cheb_sweep_c36_mg_vel_c6] + (((2.0rho1_cheb_sweep_c36_mg_vel_c6) / delta_cheb_sweep_c36_mg_vel_c6) * r3[i2_cheb_sweep_c36_mg_vel_c6]) / dg3[i2_cheb_sweep_c36_mg_vel_c6]
            sy[i2_cheb_sweep_c36_mg_vel_c6] = sy[i2_cheb_sweep_c36_mg_vel_c6] + e3[i2_cheb_sweep_c36_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_247!(__inl_residual_set_37_13_mg_vel_c6, a_v, m3, r3, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_37_13_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c37_mg_vel_c6 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c37_mg_vel_c6] = a_v[1] * m3[i_helm_apply_c1_residual_set_c37_mg_vel_c6] * sy[i_helm_apply_c1_residual_set_c37_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_248!(__inl_residual_set_37_12_mg_vel_c6, area3, b_v, c2v3, gx3, gy3, r3, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_37_12_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c37_mg_vel_c6 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c37_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 1]
            n2_helm_apply_c1_residual_set_c37_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 2]
            n3_helm_apply_c1_residual_set_c37_mg_vel_c6 = c2v3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 3]
            ux_helm_apply_c1_residual_set_c37_mg_vel_c6 = gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c37_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c37_mg_vel_c6] + gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c37_mg_vel_c6]
            uy_helm_apply_c1_residual_set_c37_mg_vel_c6 = gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 1] * sy[n1_helm_apply_c1_residual_set_c37_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 2] * sy[n2_helm_apply_c1_residual_set_c37_mg_vel_c6] + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 3] * sy[n3_helm_apply_c1_residual_set_c37_mg_vel_c6]
            w_helm_apply_c1_residual_set_c37_mg_vel_c6 = b_v * area3[c_helm_apply_c1_residual_set_c37_mg_vel_c6]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c37_mg_vel_c6, w_helm_apply_c1_residual_set_c37_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 1] * ux_helm_apply_c1_residual_set_c37_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 1] * uy_helm_apply_c1_residual_set_c37_mg_vel_c6))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c37_mg_vel_c6, w_helm_apply_c1_residual_set_c37_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 2] * ux_helm_apply_c1_residual_set_c37_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 2] * uy_helm_apply_c1_residual_set_c37_mg_vel_c6))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c37_mg_vel_c6, w_helm_apply_c1_residual_set_c37_mg_vel_c6 * (gx3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 3] * ux_helm_apply_c1_residual_set_c37_mg_vel_c6 + gy3[c_helm_apply_c1_residual_set_c37_mg_vel_c6, 3] * uy_helm_apply_c1_residual_set_c37_mg_vel_c6))
            return nothing
        end
end

function cuda_kernel_root_step_249!(__inl_residual_set_37_13_mg_vel_c6, fy, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_37_13_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c37_mg_vel_c6 = 1 + (__tid - 1)
            r3[i_residual_set_c37_mg_vel_c6] = fy[i_residual_set_c37_mg_vel_c6] - r3[i_residual_set_c37_mg_vel_c6]
            return nothing
        end
end

function cuda_kernel_root_step_250!(__inl_residual_set_37_11_mg_vel_c6, lv3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_37_11_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c37_mg_vel_c6 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c37_mg_vel_c6 = lv3[k_zero_at_c2_residual_set_c37_mg_vel_c6]
            r3[v_zero_at_c2_residual_set_c37_mg_vel_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_251!(__inl_sqnorm_set_38_2_mg_vel_c6, r3, rnv)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_sqnorm_set_38_2_mg_vel_c6 - 1, 1) + 1
                return nothing
            end
            i_sqnorm_set_c38_mg_vel_c6 = 1 + (__tid - 1)
            __stade_wa_add!(rnv, 1, r3[i_sqnorm_set_c38_mg_vel_c6] * r3[i_sqnorm_set_c38_mg_vel_c6])
            return nothing
        end
end

function cuda_kernel_root_step_252!(__inl_sqnorm_set_38_2_mg_vel_c6, r3, rnv)
    @inbounds begin
            __rb_n = div(__inl_sqnorm_set_38_2_mg_vel_c6 - 1, 1) + 1
            __rb_acc = zero(eltype(rnv))
            __rb_t = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            __rb_stride = (gridDim()).x * (blockDim()).x
            while __rb_t <= __rb_n
                i_sqnorm_set_c38_mg_vel_c6 = 1 + (__rb_t - 1)
                __rb_acc = __rb_acc + oftype(__rb_acc, r3[i_sqnorm_set_c38_mg_vel_c6] * r3[i_sqnorm_set_c38_mg_vel_c6])
                __rb_t = __rb_t + __rb_stride
            end
            __rb_acc = __stade_rb_sum(__rb_acc)
            if (threadIdx()).x == 1
                CUDA.@atomic rnv[1] += __rb_acc
            end
            return nothing
        end
end

function cuda_kernel_root_step_253!(__inl_div_apply_7_8, dv)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_div_apply_7_8 - 1, 1) + 1
                return nothing
            end
            i_div_apply_c7 = 1 + (__tid - 1)
            dv[i_div_apply_c7] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_254!(__inl_div_apply_7_7, area3, c2v3, dv, gx3, gy3, sx, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_div_apply_7_7 - 1, 1) + 1
                return nothing
            end
            c_div_apply_c7 = 1 + (__tid - 1)
            n1_div_apply_c7 = c2v3[c_div_apply_c7, 1]
            n2_div_apply_c7 = c2v3[c_div_apply_c7, 2]
            n3_div_apply_c7 = c2v3[c_div_apply_c7, 3]
            w_div_apply_c7 = area3[c_div_apply_c7] / 3.0
            d_div_apply_c7 = gx3[c_div_apply_c7, 1] * sx[n1_div_apply_c7] + gx3[c_div_apply_c7, 2] * sx[n2_div_apply_c7] + gx3[c_div_apply_c7, 3] * sx[n3_div_apply_c7] + gy3[c_div_apply_c7, 1] * sy[n1_div_apply_c7] + gy3[c_div_apply_c7, 2] * sy[n2_div_apply_c7] + gy3[c_div_apply_c7, 3] * sy[n3_div_apply_c7]
            __stade_wa_add!(dv, n1_div_apply_c7, w_div_apply_c7 * d_div_apply_c7)
            __stade_wa_add!(dv, n2_div_apply_c7, w_div_apply_c7 * d_div_apply_c7)
            __stade_wa_add!(dv, n3_div_apply_c7, w_div_apply_c7 * d_div_apply_c7)
            return nothing
        end
end

function cuda_kernel_root_step_255!(bd0, dt, dv, fp, phi)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(14904 - 1, 1) + 1
                return nothing
            end
            i3 = 1 + (__tid - 1)
            fp[i3] = (-bd0 / dt) * dv[i3]
            phi[i3] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_256!(__inl_diag_set_1_5_mg_prs_c8, __inl_mg_prs_8_1, __inl_mg_prs_8_2, dg0, kd0, m0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_diag_set_1_5_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_diag_set_c1_mg_prs_c8 = 1 + (__tid - 1)
            dg0[i_diag_set_c1_mg_prs_c8] = __inl_mg_prs_8_1 * m0[i_diag_set_c1_mg_prs_c8] + __inl_mg_prs_8_2 * kd0[i_diag_set_c1_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_257!(__inl_diag_set_2_5_mg_prs_c8, __inl_mg_prs_8_1, __inl_mg_prs_8_2, dg1, kd1, m1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_diag_set_2_5_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_diag_set_c2_mg_prs_c8 = 1 + (__tid - 1)
            dg1[i_diag_set_c2_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_diag_set_c2_mg_prs_c8] + __inl_mg_prs_8_2 * kd1[i_diag_set_c2_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_258!(__inl_diag_set_3_5_mg_prs_c8, __inl_mg_prs_8_1, __inl_mg_prs_8_2, dg2, kd2, m2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_diag_set_3_5_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_diag_set_c3_mg_prs_c8 = 1 + (__tid - 1)
            dg2[i_diag_set_c3_mg_prs_c8] = __inl_mg_prs_8_1 * m2[i_diag_set_c3_mg_prs_c8] + __inl_mg_prs_8_2 * kd2[i_diag_set_c3_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_259!(__inl_diag_set_4_5_mg_prs_c8, __inl_mg_prs_8_1, __inl_mg_prs_8_2, dg3, kd3, m3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_diag_set_4_5_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_diag_set_c4_mg_prs_c8 = 1 + (__tid - 1)
            dg3[i_diag_set_c4_mg_prs_c8] = __inl_mg_prs_8_1 * m3[i_diag_set_c4_mg_prs_c8] + __inl_mg_prs_8_2 * kd3[i_diag_set_c4_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_260!(__inl_zero_at_5_3_mg_prs_c8, fp, lp3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_5_3_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c5_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c5_mg_prs_c8 = lp3[k_zero_at_c5_mg_prs_c8]
            fp[v_zero_at_c5_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_261!(__inl_sqnorm_set_6_2_mg_prs_c8, fp, rnv)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_sqnorm_set_6_2_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_sqnorm_set_c6_mg_prs_c8 = 1 + (__tid - 1)
            __stade_wa_add!(rnv, 1, fp[i_sqnorm_set_c6_mg_prs_c8] * fp[i_sqnorm_set_c6_mg_prs_c8])
            return nothing
        end
end

function cuda_kernel_root_step_262!(__inl_sqnorm_set_6_2_mg_prs_c8, fp, rnv)
    @inbounds begin
            __rb_n = div(__inl_sqnorm_set_6_2_mg_prs_c8 - 1, 1) + 1
            __rb_acc = zero(eltype(rnv))
            __rb_t = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            __rb_stride = (gridDim()).x * (blockDim()).x
            while __rb_t <= __rb_n
                i_sqnorm_set_c6_mg_prs_c8 = 1 + (__rb_t - 1)
                __rb_acc = __rb_acc + oftype(__rb_acc, fp[i_sqnorm_set_c6_mg_prs_c8] * fp[i_sqnorm_set_c6_mg_prs_c8])
                __rb_t = __rb_t + __rb_stride
            end
            __rb_acc = __stade_rb_sum(__rb_acc)
            if (threadIdx()).x == 1
                CUDA.@atomic rnv[1] += __rb_acc
            end
            return nothing
        end
end

function cuda_kernel_root_step_263!(__inl_mg_prs_8_1, __inl_residual_set_7_13_mg_prs_c8, m3, phi, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_7_13_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c7_mg_prs_c8 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c7_mg_prs_c8] = __inl_mg_prs_8_1 * m3[i_helm_apply_c1_residual_set_c7_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c7_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_264!(__inl_mg_prs_8_2, __inl_residual_set_7_12_mg_prs_c8, area3, c2v3, gx3, gy3, phi, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_7_12_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c7_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c7_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c7_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c7_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c7_mg_prs_c8 = gx3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c7_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c7_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c7_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c7_mg_prs_c8 = gy3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c7_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c7_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c7_mg_prs_c8]
            w_helm_apply_c1_residual_set_c7_mg_prs_c8 = __inl_mg_prs_8_2 * area3[c_helm_apply_c1_residual_set_c7_mg_prs_c8]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c7_mg_prs_c8, w_helm_apply_c1_residual_set_c7_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c7_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c7_mg_prs_c8))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c7_mg_prs_c8, w_helm_apply_c1_residual_set_c7_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c7_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c7_mg_prs_c8))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c7_mg_prs_c8, w_helm_apply_c1_residual_set_c7_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c7_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c7_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c7_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_265!(__inl_residual_set_7_13_mg_prs_c8, fp, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_7_13_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c7_mg_prs_c8 = 1 + (__tid - 1)
            r3[i_residual_set_c7_mg_prs_c8] = fp[i_residual_set_c7_mg_prs_c8] - r3[i_residual_set_c7_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_266!(__inl_residual_set_7_11_mg_prs_c8, lp3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_7_11_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c7_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c7_mg_prs_c8 = lp3[k_zero_at_c2_residual_set_c7_mg_prs_c8]
            r3[v_zero_at_c2_residual_set_c7_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_267!(__inl_sqnorm_set_8_2_mg_prs_c8, r3, rnv)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_sqnorm_set_8_2_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_sqnorm_set_c8_mg_prs_c8 = 1 + (__tid - 1)
            __stade_wa_add!(rnv, 1, r3[i_sqnorm_set_c8_mg_prs_c8] * r3[i_sqnorm_set_c8_mg_prs_c8])
            return nothing
        end
end

function cuda_kernel_root_step_268!(__inl_sqnorm_set_8_2_mg_prs_c8, r3, rnv)
    @inbounds begin
            __rb_n = div(__inl_sqnorm_set_8_2_mg_prs_c8 - 1, 1) + 1
            __rb_acc = zero(eltype(rnv))
            __rb_t = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            __rb_stride = (gridDim()).x * (blockDim()).x
            while __rb_t <= __rb_n
                i_sqnorm_set_c8_mg_prs_c8 = 1 + (__rb_t - 1)
                __rb_acc = __rb_acc + oftype(__rb_acc, r3[i_sqnorm_set_c8_mg_prs_c8] * r3[i_sqnorm_set_c8_mg_prs_c8])
                __rb_t = __rb_t + __rb_stride
            end
            __rb_acc = __stade_rb_sum(__rb_acc)
            if (threadIdx()).x == 1
                CUDA.@atomic rnv[1] += __rb_acc
            end
            return nothing
        end
end

function cuda_kernel_root_step_269!(__inl_cheb_sweep_9_19_mg_prs_c8, __inl_mg_prs_8_1, m3, phi, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] = __inl_mg_prs_8_1 * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_270!(__inl_cheb_sweep_9_18_mg_prs_c8, __inl_mg_prs_8_2, area3, c2v3, gx3, gy3, phi, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_18_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = __inl_mg_prs_8_2 * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_271!(__inl_cheb_sweep_9_19_mg_prs_c8, fp, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = 1 + (__tid - 1)
            r3[i_residual_set_c1_cheb_sweep_c9_mg_prs_c8] = fp[i_residual_set_c1_cheb_sweep_c9_mg_prs_c8] - r3[i_residual_set_c1_cheb_sweep_c9_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_272!(__inl_cheb_sweep_9_17_mg_prs_c8, lp3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_17_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_prs_c8 = lp3[k_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_prs_c8]
            r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c9_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_273!(__inl_cheb_sweep_9_19_mg_prs_c8, dg3, e3, phi, r3, theta_cheb_sweep_c9_mg_prs_c8)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c9_mg_prs_c8 = 1 + (__tid - 1)
            e3[i_cheb_sweep_c9_mg_prs_c8] = r3[i_cheb_sweep_c9_mg_prs_c8] / (dg3[i_cheb_sweep_c9_mg_prs_c8] * theta_cheb_sweep_c9_mg_prs_c8)
            phi[i_cheb_sweep_c9_mg_prs_c8] = phi[i_cheb_sweep_c9_mg_prs_c8] + e3[i_cheb_sweep_c9_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_274!(__inl_cheb_sweep_9_19_mg_prs_c8, __inl_mg_prs_8_1, m3, phi, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] = __inl_mg_prs_8_1 * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_275!(__inl_cheb_sweep_9_18_mg_prs_c8, __inl_mg_prs_8_2, area3, c2v3, gx3, gy3, phi, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_18_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = __inl_mg_prs_8_2 * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_276!(__inl_cheb_sweep_9_19_mg_prs_c8, fp, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = 1 + (__tid - 1)
            r3[i_residual_set_c2_cheb_sweep_c9_mg_prs_c8] = fp[i_residual_set_c2_cheb_sweep_c9_mg_prs_c8] - r3[i_residual_set_c2_cheb_sweep_c9_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_277!(__inl_cheb_sweep_9_17_mg_prs_c8, lp3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_17_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_prs_c8 = lp3[k_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_prs_c8]
            r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c9_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_278!(__inl_cheb_sweep_9_19_mg_prs_c8, delta_cheb_sweep_c9_mg_prs_c8, dg3, e3, phi, r3, rho1_cheb_sweep_c9_mg_prs_c8, rho_cheb_sweep_c9_mg_prs_c8)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c9_mg_prs_c8 = 1 + (__tid - 1)
            e3[i2_cheb_sweep_c9_mg_prs_c8] = rho1_cheb_sweep_c9_mg_prs_c8 * rho_cheb_sweep_c9_mg_prs_c8 * e3[i2_cheb_sweep_c9_mg_prs_c8] + (((2.0rho1_cheb_sweep_c9_mg_prs_c8) / delta_cheb_sweep_c9_mg_prs_c8) * r3[i2_cheb_sweep_c9_mg_prs_c8]) / dg3[i2_cheb_sweep_c9_mg_prs_c8]
            phi[i2_cheb_sweep_c9_mg_prs_c8] = phi[i2_cheb_sweep_c9_mg_prs_c8] + e3[i2_cheb_sweep_c9_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_279!(__inl_mg_prs_8_1, __inl_residual_set_10_13_mg_prs_c8, m3, phi, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_10_13_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c10_mg_prs_c8 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c10_mg_prs_c8] = __inl_mg_prs_8_1 * m3[i_helm_apply_c1_residual_set_c10_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c10_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_280!(__inl_mg_prs_8_2, __inl_residual_set_10_12_mg_prs_c8, area3, c2v3, gx3, gy3, phi, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_10_12_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c10_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c10_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c10_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c10_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c10_mg_prs_c8 = gx3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c10_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c10_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c10_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c10_mg_prs_c8 = gy3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c10_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c10_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c10_mg_prs_c8]
            w_helm_apply_c1_residual_set_c10_mg_prs_c8 = __inl_mg_prs_8_2 * area3[c_helm_apply_c1_residual_set_c10_mg_prs_c8]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c10_mg_prs_c8, w_helm_apply_c1_residual_set_c10_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c10_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c10_mg_prs_c8))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c10_mg_prs_c8, w_helm_apply_c1_residual_set_c10_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c10_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c10_mg_prs_c8))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c10_mg_prs_c8, w_helm_apply_c1_residual_set_c10_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c10_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c10_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c10_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_281!(__inl_residual_set_10_13_mg_prs_c8, fp, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_10_13_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c10_mg_prs_c8 = 1 + (__tid - 1)
            r3[i_residual_set_c10_mg_prs_c8] = fp[i_residual_set_c10_mg_prs_c8] - r3[i_residual_set_c10_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_282!(__inl_residual_set_10_11_mg_prs_c8, lp3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_10_11_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c10_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c10_mg_prs_c8 = lp3[k_zero_at_c2_residual_set_c10_mg_prs_c8]
            r3[v_zero_at_c2_residual_set_c10_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_283!(__inl_restrict_to_11_4_mg_prs_c8, f2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_11_4_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            j_restrict_to_c11_mg_prs_c8 = 1 + (__tid - 1)
            f2[j_restrict_to_c11_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_284!(__inl_restrict_to_11_3_mg_prs_c8, f2, par3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_11_3_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_restrict_to_c11_mg_prs_c8 = 1 + (__tid - 1)
            p1_restrict_to_c11_mg_prs_c8 = par3[i_restrict_to_c11_mg_prs_c8, 1]
            p2_restrict_to_c11_mg_prs_c8 = par3[i_restrict_to_c11_mg_prs_c8, 2]
            h_restrict_to_c11_mg_prs_c8 = 0.5 * r3[i_restrict_to_c11_mg_prs_c8]
            __stade_wa_add!(f2, p1_restrict_to_c11_mg_prs_c8, h_restrict_to_c11_mg_prs_c8)
            __stade_wa_add!(f2, p2_restrict_to_c11_mg_prs_c8, h_restrict_to_c11_mg_prs_c8)
            return nothing
        end
end

function cuda_kernel_root_step_285!(__inl_zero_at_12_3_mg_prs_c8, f2, lp2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_12_3_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c12_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c12_mg_prs_c8 = lp2[k_zero_at_c12_mg_prs_c8]
            f2[v_zero_at_c12_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_286!(__inl_fill_zero_13_2_mg_prs_c8, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_fill_zero_13_2_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_fill_zero_c13_mg_prs_c8 = 1 + (__tid - 1)
            u2[i_fill_zero_c13_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_287!(__inl_cheb_sweep_14_19_mg_prs_c8, __inl_mg_prs_8_1, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] = __inl_mg_prs_8_1 * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_288!(__inl_cheb_sweep_14_18_mg_prs_c8, __inl_mg_prs_8_2, area2, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_18_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = __inl_mg_prs_8_2 * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_289!(__inl_cheb_sweep_14_19_mg_prs_c8, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = 1 + (__tid - 1)
            r2[i_residual_set_c1_cheb_sweep_c14_mg_prs_c8] = f2[i_residual_set_c1_cheb_sweep_c14_mg_prs_c8] - r2[i_residual_set_c1_cheb_sweep_c14_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_290!(__inl_cheb_sweep_14_17_mg_prs_c8, lp2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_17_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_prs_c8 = lp2[k_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_prs_c8]
            r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c14_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_291!(__inl_cheb_sweep_14_19_mg_prs_c8, dg2, e2, r2, theta_cheb_sweep_c14_mg_prs_c8, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c14_mg_prs_c8 = 1 + (__tid - 1)
            e2[i_cheb_sweep_c14_mg_prs_c8] = r2[i_cheb_sweep_c14_mg_prs_c8] / (dg2[i_cheb_sweep_c14_mg_prs_c8] * theta_cheb_sweep_c14_mg_prs_c8)
            u2[i_cheb_sweep_c14_mg_prs_c8] = u2[i_cheb_sweep_c14_mg_prs_c8] + e2[i_cheb_sweep_c14_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_292!(__inl_cheb_sweep_14_19_mg_prs_c8, __inl_mg_prs_8_1, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] = __inl_mg_prs_8_1 * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_293!(__inl_cheb_sweep_14_18_mg_prs_c8, __inl_mg_prs_8_2, area2, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_18_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = __inl_mg_prs_8_2 * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_294!(__inl_cheb_sweep_14_19_mg_prs_c8, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = 1 + (__tid - 1)
            r2[i_residual_set_c2_cheb_sweep_c14_mg_prs_c8] = f2[i_residual_set_c2_cheb_sweep_c14_mg_prs_c8] - r2[i_residual_set_c2_cheb_sweep_c14_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_295!(__inl_cheb_sweep_14_17_mg_prs_c8, lp2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_17_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_prs_c8 = lp2[k_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_prs_c8]
            r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c14_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_296!(__inl_cheb_sweep_14_19_mg_prs_c8, delta_cheb_sweep_c14_mg_prs_c8, dg2, e2, r2, rho1_cheb_sweep_c14_mg_prs_c8, rho_cheb_sweep_c14_mg_prs_c8, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c14_mg_prs_c8 = 1 + (__tid - 1)
            e2[i2_cheb_sweep_c14_mg_prs_c8] = rho1_cheb_sweep_c14_mg_prs_c8 * rho_cheb_sweep_c14_mg_prs_c8 * e2[i2_cheb_sweep_c14_mg_prs_c8] + (((2.0rho1_cheb_sweep_c14_mg_prs_c8) / delta_cheb_sweep_c14_mg_prs_c8) * r2[i2_cheb_sweep_c14_mg_prs_c8]) / dg2[i2_cheb_sweep_c14_mg_prs_c8]
            u2[i2_cheb_sweep_c14_mg_prs_c8] = u2[i2_cheb_sweep_c14_mg_prs_c8] + e2[i2_cheb_sweep_c14_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_297!(__inl_mg_prs_8_1, __inl_residual_set_15_13_mg_prs_c8, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_15_13_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c15_mg_prs_c8 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c15_mg_prs_c8] = __inl_mg_prs_8_1 * m2[i_helm_apply_c1_residual_set_c15_mg_prs_c8] * u2[i_helm_apply_c1_residual_set_c15_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_298!(__inl_mg_prs_8_2, __inl_residual_set_15_12_mg_prs_c8, area2, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_15_12_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c15_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c15_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c15_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c15_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c15_mg_prs_c8 = gx2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c15_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c15_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c15_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c15_mg_prs_c8 = gy2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c15_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c15_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c15_mg_prs_c8]
            w_helm_apply_c1_residual_set_c15_mg_prs_c8 = __inl_mg_prs_8_2 * area2[c_helm_apply_c1_residual_set_c15_mg_prs_c8]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c15_mg_prs_c8, w_helm_apply_c1_residual_set_c15_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c15_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c15_mg_prs_c8))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c15_mg_prs_c8, w_helm_apply_c1_residual_set_c15_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c15_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c15_mg_prs_c8))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c15_mg_prs_c8, w_helm_apply_c1_residual_set_c15_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c15_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c15_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c15_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_299!(__inl_residual_set_15_13_mg_prs_c8, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_15_13_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c15_mg_prs_c8 = 1 + (__tid - 1)
            r2[i_residual_set_c15_mg_prs_c8] = f2[i_residual_set_c15_mg_prs_c8] - r2[i_residual_set_c15_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_300!(__inl_residual_set_15_11_mg_prs_c8, lp2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_15_11_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c15_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c15_mg_prs_c8 = lp2[k_zero_at_c2_residual_set_c15_mg_prs_c8]
            r2[v_zero_at_c2_residual_set_c15_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_301!(__inl_restrict_to_16_4_mg_prs_c8, f1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_16_4_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            j_restrict_to_c16_mg_prs_c8 = 1 + (__tid - 1)
            f1[j_restrict_to_c16_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_302!(__inl_restrict_to_16_3_mg_prs_c8, f1, par2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_16_3_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_restrict_to_c16_mg_prs_c8 = 1 + (__tid - 1)
            p1_restrict_to_c16_mg_prs_c8 = par2[i_restrict_to_c16_mg_prs_c8, 1]
            p2_restrict_to_c16_mg_prs_c8 = par2[i_restrict_to_c16_mg_prs_c8, 2]
            h_restrict_to_c16_mg_prs_c8 = 0.5 * r2[i_restrict_to_c16_mg_prs_c8]
            __stade_wa_add!(f1, p1_restrict_to_c16_mg_prs_c8, h_restrict_to_c16_mg_prs_c8)
            __stade_wa_add!(f1, p2_restrict_to_c16_mg_prs_c8, h_restrict_to_c16_mg_prs_c8)
            return nothing
        end
end

function cuda_kernel_root_step_303!(__inl_zero_at_17_3_mg_prs_c8, f1, lp1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_17_3_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c17_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c17_mg_prs_c8 = lp1[k_zero_at_c17_mg_prs_c8]
            f1[v_zero_at_c17_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_304!(__inl_fill_zero_18_2_mg_prs_c8, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_fill_zero_18_2_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_fill_zero_c18_mg_prs_c8 = 1 + (__tid - 1)
            u1[i_fill_zero_c18_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_305!(__inl_cheb_sweep_19_19_mg_prs_c8, __inl_mg_prs_8_1, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_306!(__inl_cheb_sweep_19_18_mg_prs_c8, __inl_mg_prs_8_2, area1, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_18_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_307!(__inl_cheb_sweep_19_19_mg_prs_c8, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = 1 + (__tid - 1)
            r1[i_residual_set_c1_cheb_sweep_c19_mg_prs_c8] = f1[i_residual_set_c1_cheb_sweep_c19_mg_prs_c8] - r1[i_residual_set_c1_cheb_sweep_c19_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_308!(__inl_cheb_sweep_19_17_mg_prs_c8, lp1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_17_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_prs_c8]
            r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c19_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_309!(__inl_cheb_sweep_19_19_mg_prs_c8, dg1, e1, r1, theta_cheb_sweep_c19_mg_prs_c8, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c19_mg_prs_c8 = 1 + (__tid - 1)
            e1[i_cheb_sweep_c19_mg_prs_c8] = r1[i_cheb_sweep_c19_mg_prs_c8] / (dg1[i_cheb_sweep_c19_mg_prs_c8] * theta_cheb_sweep_c19_mg_prs_c8)
            u1[i_cheb_sweep_c19_mg_prs_c8] = u1[i_cheb_sweep_c19_mg_prs_c8] + e1[i_cheb_sweep_c19_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_310!(__inl_cheb_sweep_19_19_mg_prs_c8, __inl_mg_prs_8_1, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_311!(__inl_cheb_sweep_19_18_mg_prs_c8, __inl_mg_prs_8_2, area1, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_18_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_312!(__inl_cheb_sweep_19_19_mg_prs_c8, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = 1 + (__tid - 1)
            r1[i_residual_set_c2_cheb_sweep_c19_mg_prs_c8] = f1[i_residual_set_c2_cheb_sweep_c19_mg_prs_c8] - r1[i_residual_set_c2_cheb_sweep_c19_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_313!(__inl_cheb_sweep_19_17_mg_prs_c8, lp1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_17_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_prs_c8]
            r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c19_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_314!(__inl_cheb_sweep_19_19_mg_prs_c8, delta_cheb_sweep_c19_mg_prs_c8, dg1, e1, r1, rho1_cheb_sweep_c19_mg_prs_c8, rho_cheb_sweep_c19_mg_prs_c8, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c19_mg_prs_c8 = 1 + (__tid - 1)
            e1[i2_cheb_sweep_c19_mg_prs_c8] = rho1_cheb_sweep_c19_mg_prs_c8 * rho_cheb_sweep_c19_mg_prs_c8 * e1[i2_cheb_sweep_c19_mg_prs_c8] + (((2.0rho1_cheb_sweep_c19_mg_prs_c8) / delta_cheb_sweep_c19_mg_prs_c8) * r1[i2_cheb_sweep_c19_mg_prs_c8]) / dg1[i2_cheb_sweep_c19_mg_prs_c8]
            u1[i2_cheb_sweep_c19_mg_prs_c8] = u1[i2_cheb_sweep_c19_mg_prs_c8] + e1[i2_cheb_sweep_c19_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_315!(__inl_mg_prs_8_1, __inl_residual_set_20_13_mg_prs_c8, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_20_13_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c20_mg_prs_c8 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c20_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c20_mg_prs_c8] * u1[i_helm_apply_c1_residual_set_c20_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_316!(__inl_mg_prs_8_2, __inl_residual_set_20_12_mg_prs_c8, area1, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_20_12_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c20_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c20_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c20_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c20_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c20_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c20_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c20_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c20_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c20_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c20_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c20_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c20_mg_prs_c8]
            w_helm_apply_c1_residual_set_c20_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c20_mg_prs_c8]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c20_mg_prs_c8, w_helm_apply_c1_residual_set_c20_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c20_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c20_mg_prs_c8))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c20_mg_prs_c8, w_helm_apply_c1_residual_set_c20_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c20_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c20_mg_prs_c8))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c20_mg_prs_c8, w_helm_apply_c1_residual_set_c20_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c20_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c20_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c20_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_317!(__inl_residual_set_20_13_mg_prs_c8, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_20_13_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c20_mg_prs_c8 = 1 + (__tid - 1)
            r1[i_residual_set_c20_mg_prs_c8] = f1[i_residual_set_c20_mg_prs_c8] - r1[i_residual_set_c20_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_318!(__inl_residual_set_20_11_mg_prs_c8, lp1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_20_11_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c20_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c20_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c20_mg_prs_c8]
            r1[v_zero_at_c2_residual_set_c20_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_319!(__inl_restrict_to_21_4_mg_prs_c8, f0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_21_4_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            j_restrict_to_c21_mg_prs_c8 = 1 + (__tid - 1)
            f0[j_restrict_to_c21_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_320!(__inl_restrict_to_21_3_mg_prs_c8, f0, par1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_21_3_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_restrict_to_c21_mg_prs_c8 = 1 + (__tid - 1)
            p1_restrict_to_c21_mg_prs_c8 = par1[i_restrict_to_c21_mg_prs_c8, 1]
            p2_restrict_to_c21_mg_prs_c8 = par1[i_restrict_to_c21_mg_prs_c8, 2]
            h_restrict_to_c21_mg_prs_c8 = 0.5 * r1[i_restrict_to_c21_mg_prs_c8]
            __stade_wa_add!(f0, p1_restrict_to_c21_mg_prs_c8, h_restrict_to_c21_mg_prs_c8)
            __stade_wa_add!(f0, p2_restrict_to_c21_mg_prs_c8, h_restrict_to_c21_mg_prs_c8)
            return nothing
        end
end

function cuda_kernel_root_step_321!(__inl_zero_at_22_3_mg_prs_c8, f0, lp0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_22_3_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c22_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c22_mg_prs_c8 = lp0[k_zero_at_c22_mg_prs_c8]
            f0[v_zero_at_c22_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_322!(__inl_fill_zero_23_2_mg_prs_c8, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_fill_zero_23_2_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_fill_zero_c23_mg_prs_c8 = 1 + (__tid - 1)
            u0[i_fill_zero_c23_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_323!(__inl_cheb_sweep_24_19_mg_prs_c8, __inl_mg_prs_8_1, m0, r0, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = 1 + (__tid - 1)
            r0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] = __inl_mg_prs_8_1 * m0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] * u0[i_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_324!(__inl_cheb_sweep_24_18_mg_prs_c8, __inl_mg_prs_8_2, area0, c2v0, gx0, gy0, r0, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_18_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] + gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 1] * u0[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 2] * u0[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8] + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 3] * u0[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = __inl_mg_prs_8_2 * area0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8]
            __stade_wa_add!(r0, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8))
            __stade_wa_add!(r0, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8))
            __stade_wa_add!(r0, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c24_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_325!(__inl_cheb_sweep_24_19_mg_prs_c8, f0, r0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = 1 + (__tid - 1)
            r0[i_residual_set_c1_cheb_sweep_c24_mg_prs_c8] = f0[i_residual_set_c1_cheb_sweep_c24_mg_prs_c8] - r0[i_residual_set_c1_cheb_sweep_c24_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_326!(__inl_cheb_sweep_24_17_mg_prs_c8, lp0, r0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_17_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_prs_c8 = lp0[k_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_prs_c8]
            r0[v_zero_at_c2_residual_set_c1_cheb_sweep_c24_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_327!(__inl_cheb_sweep_24_19_mg_prs_c8, dg0, e0, r0, theta_cheb_sweep_c24_mg_prs_c8, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c24_mg_prs_c8 = 1 + (__tid - 1)
            e0[i_cheb_sweep_c24_mg_prs_c8] = r0[i_cheb_sweep_c24_mg_prs_c8] / (dg0[i_cheb_sweep_c24_mg_prs_c8] * theta_cheb_sweep_c24_mg_prs_c8)
            u0[i_cheb_sweep_c24_mg_prs_c8] = u0[i_cheb_sweep_c24_mg_prs_c8] + e0[i_cheb_sweep_c24_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_328!(__inl_cheb_sweep_24_19_mg_prs_c8, __inl_mg_prs_8_1, m0, r0, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = 1 + (__tid - 1)
            r0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] = __inl_mg_prs_8_1 * m0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] * u0[i_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_329!(__inl_cheb_sweep_24_18_mg_prs_c8, __inl_mg_prs_8_2, area0, c2v0, gx0, gy0, r0, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_18_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = c2v0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] + gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 1] * u0[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 2] * u0[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8] + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 3] * u0[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = __inl_mg_prs_8_2 * area0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8]
            __stade_wa_add!(r0, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8))
            __stade_wa_add!(r0, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8))
            __stade_wa_add!(r0, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 * (gx0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8 + gy0[c_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c24_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_330!(__inl_cheb_sweep_24_19_mg_prs_c8, f0, r0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = 1 + (__tid - 1)
            r0[i_residual_set_c2_cheb_sweep_c24_mg_prs_c8] = f0[i_residual_set_c2_cheb_sweep_c24_mg_prs_c8] - r0[i_residual_set_c2_cheb_sweep_c24_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_331!(__inl_cheb_sweep_24_17_mg_prs_c8, lp0, r0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_17_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_prs_c8 = lp0[k_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_prs_c8]
            r0[v_zero_at_c2_residual_set_c2_cheb_sweep_c24_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_332!(__inl_cheb_sweep_24_19_mg_prs_c8, delta_cheb_sweep_c24_mg_prs_c8, dg0, e0, r0, rho1_cheb_sweep_c24_mg_prs_c8, rho_cheb_sweep_c24_mg_prs_c8, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_24_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c24_mg_prs_c8 = 1 + (__tid - 1)
            e0[i2_cheb_sweep_c24_mg_prs_c8] = rho1_cheb_sweep_c24_mg_prs_c8 * rho_cheb_sweep_c24_mg_prs_c8 * e0[i2_cheb_sweep_c24_mg_prs_c8] + (((2.0rho1_cheb_sweep_c24_mg_prs_c8) / delta_cheb_sweep_c24_mg_prs_c8) * r0[i2_cheb_sweep_c24_mg_prs_c8]) / dg0[i2_cheb_sweep_c24_mg_prs_c8]
            u0[i2_cheb_sweep_c24_mg_prs_c8] = u0[i2_cheb_sweep_c24_mg_prs_c8] + e0[i2_cheb_sweep_c24_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_333!(__inl_prolong_set_25_3_mg_prs_c8, e1, par1, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_prolong_set_25_3_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_prolong_set_c25_mg_prs_c8 = 1 + (__tid - 1)
            p1_prolong_set_c25_mg_prs_c8 = par1[i_prolong_set_c25_mg_prs_c8, 1]
            p2_prolong_set_c25_mg_prs_c8 = par1[i_prolong_set_c25_mg_prs_c8, 2]
            e1[i_prolong_set_c25_mg_prs_c8] = 0.5 * (u0[p1_prolong_set_c25_mg_prs_c8] + u0[p2_prolong_set_c25_mg_prs_c8])
            return nothing
        end
end

function cuda_kernel_root_step_334!(__inl_zero_at_26_3_mg_prs_c8, e1, lp1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_26_3_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c26_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c26_mg_prs_c8 = lp1[k_zero_at_c26_mg_prs_c8]
            e1[v_zero_at_c26_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_335!(__inl_add_to_27_3_mg_prs_c8, e1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_add_to_27_3_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_add_to_c27_mg_prs_c8 = 1 + (__tid - 1)
            u1[i_add_to_c27_mg_prs_c8] = u1[i_add_to_c27_mg_prs_c8] + e1[i_add_to_c27_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_336!(__inl_cheb_sweep_28_19_mg_prs_c8, __inl_mg_prs_8_1, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_337!(__inl_cheb_sweep_28_18_mg_prs_c8, __inl_mg_prs_8_2, area1, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_18_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_338!(__inl_cheb_sweep_28_19_mg_prs_c8, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = 1 + (__tid - 1)
            r1[i_residual_set_c1_cheb_sweep_c28_mg_prs_c8] = f1[i_residual_set_c1_cheb_sweep_c28_mg_prs_c8] - r1[i_residual_set_c1_cheb_sweep_c28_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_339!(__inl_cheb_sweep_28_17_mg_prs_c8, lp1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_17_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_prs_c8]
            r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c28_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_340!(__inl_cheb_sweep_28_19_mg_prs_c8, dg1, e1, r1, theta_cheb_sweep_c28_mg_prs_c8, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c28_mg_prs_c8 = 1 + (__tid - 1)
            e1[i_cheb_sweep_c28_mg_prs_c8] = r1[i_cheb_sweep_c28_mg_prs_c8] / (dg1[i_cheb_sweep_c28_mg_prs_c8] * theta_cheb_sweep_c28_mg_prs_c8)
            u1[i_cheb_sweep_c28_mg_prs_c8] = u1[i_cheb_sweep_c28_mg_prs_c8] + e1[i_cheb_sweep_c28_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_341!(__inl_cheb_sweep_28_19_mg_prs_c8, __inl_mg_prs_8_1, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] = __inl_mg_prs_8_1 * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_342!(__inl_cheb_sweep_28_18_mg_prs_c8, __inl_mg_prs_8_2, area1, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_18_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = __inl_mg_prs_8_2 * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_343!(__inl_cheb_sweep_28_19_mg_prs_c8, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = 1 + (__tid - 1)
            r1[i_residual_set_c2_cheb_sweep_c28_mg_prs_c8] = f1[i_residual_set_c2_cheb_sweep_c28_mg_prs_c8] - r1[i_residual_set_c2_cheb_sweep_c28_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_344!(__inl_cheb_sweep_28_17_mg_prs_c8, lp1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_17_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_prs_c8 = lp1[k_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_prs_c8]
            r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c28_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_345!(__inl_cheb_sweep_28_19_mg_prs_c8, delta_cheb_sweep_c28_mg_prs_c8, dg1, e1, r1, rho1_cheb_sweep_c28_mg_prs_c8, rho_cheb_sweep_c28_mg_prs_c8, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c28_mg_prs_c8 = 1 + (__tid - 1)
            e1[i2_cheb_sweep_c28_mg_prs_c8] = rho1_cheb_sweep_c28_mg_prs_c8 * rho_cheb_sweep_c28_mg_prs_c8 * e1[i2_cheb_sweep_c28_mg_prs_c8] + (((2.0rho1_cheb_sweep_c28_mg_prs_c8) / delta_cheb_sweep_c28_mg_prs_c8) * r1[i2_cheb_sweep_c28_mg_prs_c8]) / dg1[i2_cheb_sweep_c28_mg_prs_c8]
            u1[i2_cheb_sweep_c28_mg_prs_c8] = u1[i2_cheb_sweep_c28_mg_prs_c8] + e1[i2_cheb_sweep_c28_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_346!(__inl_prolong_set_29_3_mg_prs_c8, e2, par2, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_prolong_set_29_3_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_prolong_set_c29_mg_prs_c8 = 1 + (__tid - 1)
            p1_prolong_set_c29_mg_prs_c8 = par2[i_prolong_set_c29_mg_prs_c8, 1]
            p2_prolong_set_c29_mg_prs_c8 = par2[i_prolong_set_c29_mg_prs_c8, 2]
            e2[i_prolong_set_c29_mg_prs_c8] = 0.5 * (u1[p1_prolong_set_c29_mg_prs_c8] + u1[p2_prolong_set_c29_mg_prs_c8])
            return nothing
        end
end

function cuda_kernel_root_step_347!(__inl_zero_at_30_3_mg_prs_c8, e2, lp2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_30_3_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c30_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c30_mg_prs_c8 = lp2[k_zero_at_c30_mg_prs_c8]
            e2[v_zero_at_c30_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_348!(__inl_add_to_31_3_mg_prs_c8, e2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_add_to_31_3_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_add_to_c31_mg_prs_c8 = 1 + (__tid - 1)
            u2[i_add_to_c31_mg_prs_c8] = u2[i_add_to_c31_mg_prs_c8] + e2[i_add_to_c31_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_349!(__inl_cheb_sweep_32_19_mg_prs_c8, __inl_mg_prs_8_1, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] = __inl_mg_prs_8_1 * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_350!(__inl_cheb_sweep_32_18_mg_prs_c8, __inl_mg_prs_8_2, area2, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_18_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = __inl_mg_prs_8_2 * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_351!(__inl_cheb_sweep_32_19_mg_prs_c8, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = 1 + (__tid - 1)
            r2[i_residual_set_c1_cheb_sweep_c32_mg_prs_c8] = f2[i_residual_set_c1_cheb_sweep_c32_mg_prs_c8] - r2[i_residual_set_c1_cheb_sweep_c32_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_352!(__inl_cheb_sweep_32_17_mg_prs_c8, lp2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_17_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_prs_c8 = lp2[k_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_prs_c8]
            r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c32_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_353!(__inl_cheb_sweep_32_19_mg_prs_c8, dg2, e2, r2, theta_cheb_sweep_c32_mg_prs_c8, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c32_mg_prs_c8 = 1 + (__tid - 1)
            e2[i_cheb_sweep_c32_mg_prs_c8] = r2[i_cheb_sweep_c32_mg_prs_c8] / (dg2[i_cheb_sweep_c32_mg_prs_c8] * theta_cheb_sweep_c32_mg_prs_c8)
            u2[i_cheb_sweep_c32_mg_prs_c8] = u2[i_cheb_sweep_c32_mg_prs_c8] + e2[i_cheb_sweep_c32_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_354!(__inl_cheb_sweep_32_19_mg_prs_c8, __inl_mg_prs_8_1, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] = __inl_mg_prs_8_1 * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_355!(__inl_cheb_sweep_32_18_mg_prs_c8, __inl_mg_prs_8_2, area2, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_18_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = __inl_mg_prs_8_2 * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_356!(__inl_cheb_sweep_32_19_mg_prs_c8, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = 1 + (__tid - 1)
            r2[i_residual_set_c2_cheb_sweep_c32_mg_prs_c8] = f2[i_residual_set_c2_cheb_sweep_c32_mg_prs_c8] - r2[i_residual_set_c2_cheb_sweep_c32_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_357!(__inl_cheb_sweep_32_17_mg_prs_c8, lp2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_17_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_prs_c8 = lp2[k_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_prs_c8]
            r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c32_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_358!(__inl_cheb_sweep_32_19_mg_prs_c8, delta_cheb_sweep_c32_mg_prs_c8, dg2, e2, r2, rho1_cheb_sweep_c32_mg_prs_c8, rho_cheb_sweep_c32_mg_prs_c8, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c32_mg_prs_c8 = 1 + (__tid - 1)
            e2[i2_cheb_sweep_c32_mg_prs_c8] = rho1_cheb_sweep_c32_mg_prs_c8 * rho_cheb_sweep_c32_mg_prs_c8 * e2[i2_cheb_sweep_c32_mg_prs_c8] + (((2.0rho1_cheb_sweep_c32_mg_prs_c8) / delta_cheb_sweep_c32_mg_prs_c8) * r2[i2_cheb_sweep_c32_mg_prs_c8]) / dg2[i2_cheb_sweep_c32_mg_prs_c8]
            u2[i2_cheb_sweep_c32_mg_prs_c8] = u2[i2_cheb_sweep_c32_mg_prs_c8] + e2[i2_cheb_sweep_c32_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_359!(__inl_prolong_set_33_3_mg_prs_c8, e3, par3, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_prolong_set_33_3_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_prolong_set_c33_mg_prs_c8 = 1 + (__tid - 1)
            p1_prolong_set_c33_mg_prs_c8 = par3[i_prolong_set_c33_mg_prs_c8, 1]
            p2_prolong_set_c33_mg_prs_c8 = par3[i_prolong_set_c33_mg_prs_c8, 2]
            e3[i_prolong_set_c33_mg_prs_c8] = 0.5 * (u2[p1_prolong_set_c33_mg_prs_c8] + u2[p2_prolong_set_c33_mg_prs_c8])
            return nothing
        end
end

function cuda_kernel_root_step_360!(__inl_zero_at_34_3_mg_prs_c8, e3, lp3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_zero_at_34_3_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c34_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c34_mg_prs_c8 = lp3[k_zero_at_c34_mg_prs_c8]
            e3[v_zero_at_c34_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_361!(__inl_add_to_35_3_mg_prs_c8, e3, phi)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_add_to_35_3_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_add_to_c35_mg_prs_c8 = 1 + (__tid - 1)
            phi[i_add_to_c35_mg_prs_c8] = phi[i_add_to_c35_mg_prs_c8] + e3[i_add_to_c35_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_362!(__inl_cheb_sweep_36_19_mg_prs_c8, __inl_mg_prs_8_1, m3, phi, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] = __inl_mg_prs_8_1 * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_363!(__inl_cheb_sweep_36_18_mg_prs_c8, __inl_mg_prs_8_2, area3, c2v3, gx3, gy3, phi, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_18_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = __inl_mg_prs_8_2 * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, w_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_364!(__inl_cheb_sweep_36_19_mg_prs_c8, fp, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = 1 + (__tid - 1)
            r3[i_residual_set_c1_cheb_sweep_c36_mg_prs_c8] = fp[i_residual_set_c1_cheb_sweep_c36_mg_prs_c8] - r3[i_residual_set_c1_cheb_sweep_c36_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_365!(__inl_cheb_sweep_36_17_mg_prs_c8, lp3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_17_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_prs_c8 = lp3[k_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_prs_c8]
            r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c36_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_366!(__inl_cheb_sweep_36_19_mg_prs_c8, dg3, e3, phi, r3, theta_cheb_sweep_c36_mg_prs_c8)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c36_mg_prs_c8 = 1 + (__tid - 1)
            e3[i_cheb_sweep_c36_mg_prs_c8] = r3[i_cheb_sweep_c36_mg_prs_c8] / (dg3[i_cheb_sweep_c36_mg_prs_c8] * theta_cheb_sweep_c36_mg_prs_c8)
            phi[i_cheb_sweep_c36_mg_prs_c8] = phi[i_cheb_sweep_c36_mg_prs_c8] + e3[i_cheb_sweep_c36_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_367!(__inl_cheb_sweep_36_19_mg_prs_c8, __inl_mg_prs_8_1, m3, phi, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] = __inl_mg_prs_8_1 * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_368!(__inl_cheb_sweep_36_18_mg_prs_c8, __inl_mg_prs_8_2, area3, c2v3, gx3, gy3, phi, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_18_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = __inl_mg_prs_8_2 * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, w_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_369!(__inl_cheb_sweep_36_19_mg_prs_c8, fp, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = 1 + (__tid - 1)
            r3[i_residual_set_c2_cheb_sweep_c36_mg_prs_c8] = fp[i_residual_set_c2_cheb_sweep_c36_mg_prs_c8] - r3[i_residual_set_c2_cheb_sweep_c36_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_370!(__inl_cheb_sweep_36_17_mg_prs_c8, lp3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_17_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_prs_c8 = lp3[k_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_prs_c8]
            r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c36_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_371!(__inl_cheb_sweep_36_19_mg_prs_c8, delta_cheb_sweep_c36_mg_prs_c8, dg3, e3, phi, r3, rho1_cheb_sweep_c36_mg_prs_c8, rho_cheb_sweep_c36_mg_prs_c8)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c36_mg_prs_c8 = 1 + (__tid - 1)
            e3[i2_cheb_sweep_c36_mg_prs_c8] = rho1_cheb_sweep_c36_mg_prs_c8 * rho_cheb_sweep_c36_mg_prs_c8 * e3[i2_cheb_sweep_c36_mg_prs_c8] + (((2.0rho1_cheb_sweep_c36_mg_prs_c8) / delta_cheb_sweep_c36_mg_prs_c8) * r3[i2_cheb_sweep_c36_mg_prs_c8]) / dg3[i2_cheb_sweep_c36_mg_prs_c8]
            phi[i2_cheb_sweep_c36_mg_prs_c8] = phi[i2_cheb_sweep_c36_mg_prs_c8] + e3[i2_cheb_sweep_c36_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_372!(__inl_mg_prs_8_1, __inl_residual_set_37_13_mg_prs_c8, m3, phi, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_37_13_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c37_mg_prs_c8 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c37_mg_prs_c8] = __inl_mg_prs_8_1 * m3[i_helm_apply_c1_residual_set_c37_mg_prs_c8] * phi[i_helm_apply_c1_residual_set_c37_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_373!(__inl_mg_prs_8_2, __inl_residual_set_37_12_mg_prs_c8, area3, c2v3, gx3, gy3, phi, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_37_12_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c37_mg_prs_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c37_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 1]
            n2_helm_apply_c1_residual_set_c37_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 2]
            n3_helm_apply_c1_residual_set_c37_mg_prs_c8 = c2v3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 3]
            ux_helm_apply_c1_residual_set_c37_mg_prs_c8 = gx3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c37_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c37_mg_prs_c8] + gx3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c37_mg_prs_c8]
            uy_helm_apply_c1_residual_set_c37_mg_prs_c8 = gy3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 1] * phi[n1_helm_apply_c1_residual_set_c37_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 2] * phi[n2_helm_apply_c1_residual_set_c37_mg_prs_c8] + gy3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 3] * phi[n3_helm_apply_c1_residual_set_c37_mg_prs_c8]
            w_helm_apply_c1_residual_set_c37_mg_prs_c8 = __inl_mg_prs_8_2 * area3[c_helm_apply_c1_residual_set_c37_mg_prs_c8]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c37_mg_prs_c8, w_helm_apply_c1_residual_set_c37_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 1] * ux_helm_apply_c1_residual_set_c37_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 1] * uy_helm_apply_c1_residual_set_c37_mg_prs_c8))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c37_mg_prs_c8, w_helm_apply_c1_residual_set_c37_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 2] * ux_helm_apply_c1_residual_set_c37_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 2] * uy_helm_apply_c1_residual_set_c37_mg_prs_c8))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c37_mg_prs_c8, w_helm_apply_c1_residual_set_c37_mg_prs_c8 * (gx3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 3] * ux_helm_apply_c1_residual_set_c37_mg_prs_c8 + gy3[c_helm_apply_c1_residual_set_c37_mg_prs_c8, 3] * uy_helm_apply_c1_residual_set_c37_mg_prs_c8))
            return nothing
        end
end

function cuda_kernel_root_step_374!(__inl_residual_set_37_13_mg_prs_c8, fp, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_37_13_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c37_mg_prs_c8 = 1 + (__tid - 1)
            r3[i_residual_set_c37_mg_prs_c8] = fp[i_residual_set_c37_mg_prs_c8] - r3[i_residual_set_c37_mg_prs_c8]
            return nothing
        end
end

function cuda_kernel_root_step_375!(__inl_residual_set_37_11_mg_prs_c8, lp3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_37_11_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c37_mg_prs_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c37_mg_prs_c8 = lp3[k_zero_at_c2_residual_set_c37_mg_prs_c8]
            r3[v_zero_at_c2_residual_set_c37_mg_prs_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_376!(__inl_sqnorm_set_38_2_mg_prs_c8, r3, rnv)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_sqnorm_set_38_2_mg_prs_c8 - 1, 1) + 1
                return nothing
            end
            i_sqnorm_set_c38_mg_prs_c8 = 1 + (__tid - 1)
            __stade_wa_add!(rnv, 1, r3[i_sqnorm_set_c38_mg_prs_c8] * r3[i_sqnorm_set_c38_mg_prs_c8])
            return nothing
        end
end

function cuda_kernel_root_step_377!(__inl_sqnorm_set_38_2_mg_prs_c8, r3, rnv)
    @inbounds begin
            __rb_n = div(__inl_sqnorm_set_38_2_mg_prs_c8 - 1, 1) + 1
            __rb_acc = zero(eltype(rnv))
            __rb_t = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            __rb_stride = (gridDim()).x * (blockDim()).x
            while __rb_t <= __rb_n
                i_sqnorm_set_c38_mg_prs_c8 = 1 + (__rb_t - 1)
                __rb_acc = __rb_acc + oftype(__rb_acc, r3[i_sqnorm_set_c38_mg_prs_c8] * r3[i_sqnorm_set_c38_mg_prs_c8])
                __rb_t = __rb_t + __rb_stride
            end
            __rb_acc = __stade_rb_sum(__rb_acc)
            if (threadIdx()).x == 1
                CUDA.@atomic rnv[1] += __rb_acc
            end
            return nothing
        end
end

function cuda_kernel_root_step_378!(__inl_grad_apply_9_7, qx, qy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_grad_apply_9_7 - 1, 1) + 1
                return nothing
            end
            i_grad_apply_c9 = 1 + (__tid - 1)
            qx[i_grad_apply_c9] = 0.0
            qy[i_grad_apply_c9] = 0.0
            return nothing
        end
end

function cuda_kernel_root_step_379!(__inl_grad_apply_9_6, area3, c2v3, gx3, gy3, phi, qx, qy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_grad_apply_9_6 - 1, 1) + 1
                return nothing
            end
            c_grad_apply_c9 = 1 + (__tid - 1)
            n1_grad_apply_c9 = c2v3[c_grad_apply_c9, 1]
            n2_grad_apply_c9 = c2v3[c_grad_apply_c9, 2]
            n3_grad_apply_c9 = c2v3[c_grad_apply_c9, 3]
            w_grad_apply_c9 = area3[c_grad_apply_c9] / 3.0
            px_grad_apply_c9 = gx3[c_grad_apply_c9, 1] * phi[n1_grad_apply_c9] + gx3[c_grad_apply_c9, 2] * phi[n2_grad_apply_c9] + gx3[c_grad_apply_c9, 3] * phi[n3_grad_apply_c9]
            py_grad_apply_c9 = gy3[c_grad_apply_c9, 1] * phi[n1_grad_apply_c9] + gy3[c_grad_apply_c9, 2] * phi[n2_grad_apply_c9] + gy3[c_grad_apply_c9, 3] * phi[n3_grad_apply_c9]
            __stade_wa_add!(qx, n1_grad_apply_c9, w_grad_apply_c9 * px_grad_apply_c9)
            __stade_wa_add!(qx, n2_grad_apply_c9, w_grad_apply_c9 * px_grad_apply_c9)
            __stade_wa_add!(qx, n3_grad_apply_c9, w_grad_apply_c9 * px_grad_apply_c9)
            __stade_wa_add!(qy, n1_grad_apply_c9, w_grad_apply_c9 * py_grad_apply_c9)
            __stade_wa_add!(qy, n2_grad_apply_c9, w_grad_apply_c9 * py_grad_apply_c9)
            __stade_wa_add!(qy, n3_grad_apply_c9, w_grad_apply_c9 * py_grad_apply_c9)
            return nothing
        end
end

function cuda_kernel_root_step_380!(bd0, chi, dt, dv, m3, nu, p, phi, pn, qx, qy, sx, sy, unx, uny)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(14904 - 1, 1) + 1
                return nothing
            end
            i4 = 1 + (__tid - 1)
            unx[i4] = sx[i4] - ((dt / bd0) * qx[i4]) / m3[i4]
            uny[i4] = sy[i4] - ((dt / bd0) * qy[i4]) / m3[i4]
            pn[i4] = (p[i4] + phi[i4]) - (chi * nu * dv[i4]) / m3[i4]
            return nothing
        end
end

function cuda_kernel_root_step_381!(__inl_set_at_10_5, amp, lv3, unx, vbx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_set_at_10_5 - 1, 1) + 1
                return nothing
            end
            k_set_at_c10 = 1 + (__tid - 1)
            v_set_at_c10 = lv3[k_set_at_c10]
            unx[v_set_at_c10] = amp * vbx[k_set_at_c10]
            return nothing
        end
end

function cuda_kernel_root_step_382!(__inl_set_at_11_5, amp, lv3, uny, vby)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_set_at_11_5 - 1, 1) + 1
                return nothing
            end
            k_set_at_c11 = 1 + (__tid - 1)
            v_set_at_c11 = lv3[k_set_at_c11]
            uny[v_set_at_c11] = amp * vby[k_set_at_c11]
            return nothing
        end
end

function cuda_glue_root_step_1!(bd0, dt, a_v)
    @inbounds begin
            a_v[1] = bd0 / dt
            return nothing
        end
end

function cuda_glue_root_step_2!(rnv)
    @inbounds begin
            rnv[1] = 0.0
            return nothing
        end
end

function cuda_glue_root_step_3!(rnv)
    @inbounds begin
            rnv[1] = 0.0
            return nothing
        end
end

function cuda_glue_root_step_4!(nitx)
    @inbounds begin
            nitx[1] = 0.0
            return nothing
        end
end

function cuda_glue_root_step_5!(rnv)
    @inbounds begin
            rnv[1] = 0.0
            return nothing
        end
end

function cuda_glue_root_step_6!(nitx)
    @inbounds begin
            nitx[1] = nitx[1] + 1.0
            return nothing
        end
end

function cuda_glue_root_step_7!(rnv)
    @inbounds begin
            rnv[1] = 0.0
            return nothing
        end
end

function cuda_glue_root_step_8!(rnv)
    @inbounds begin
            rnv[1] = 0.0
            return nothing
        end
end

function cuda_glue_root_step_9!(nity)
    @inbounds begin
            nity[1] = 0.0
            return nothing
        end
end

function cuda_glue_root_step_10!(rnv)
    @inbounds begin
            rnv[1] = 0.0
            return nothing
        end
end

function cuda_glue_root_step_11!(nity)
    @inbounds begin
            nity[1] = nity[1] + 1.0
            return nothing
        end
end

function cuda_glue_root_step_12!(rnv)
    @inbounds begin
            rnv[1] = 0.0
            return nothing
        end
end

function cuda_glue_root_step_13!(rnv)
    @inbounds begin
            rnv[1] = 0.0
            return nothing
        end
end

function cuda_glue_root_step_14!(nitp)
    @inbounds begin
            nitp[1] = 0.0
            return nothing
        end
end

function cuda_glue_root_step_15!(rnv)
    @inbounds begin
            rnv[1] = 0.0
            return nothing
        end
end

function cuda_glue_root_step_16!(nitp)
    @inbounds begin
            nitp[1] = nitp[1] + 1.0
            return nothing
        end
end

function root_step_cuda(prm, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, c2v0, area0, gx0, gy0, m0, kd0, dg0, lv0, lp0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lv1, lp1, r1, e1, u1, f1, par1, c2v2, area2, gx2, gy2, m2, kd2, dg2, lv2, lp2, r2, e2, u2, f2, par2, c2v3, area3, gx3, gy3, m3, kd3, dg3, lv3, lp3, r3, e3, par3, vbx, vby, ux, uy, p, uxo, uyo, unx, uny, pn, wx, wy, cvx, cvy, gpx, gpy, fx, fy, sx, sy, dv, phi, fp, qx, qy, rnv, nitx, nity, nitp)
    a_v = CuArray([0.0])
    nthread_per_block = 256
    begin
        CUDA.@allowscalar begin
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
            end
        @cuda threads = 1 blocks = 1 cuda_glue_root_step_1!(bd0, dt, a_v)
        begin
            b_v = nu
        end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(14904 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_1!(ex1, ex2, ux, uxo, uy, uyo, wx, wy)
    __inl_conv_apply_1_11 = 29056
    __inl_conv_apply_1_12 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_conv_apply_1_12 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_2!(__inl_conv_apply_1_12, cvx, cvy)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_conv_apply_1_11 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_3!(__inl_conv_apply_1_11, area3, c2v3, cstab, cvx, cvy, epsv, gx3, gy3, ux, uy, wx, wy)
    __inl_grad_apply_2_6 = 29056
    __inl_grad_apply_2_7 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_grad_apply_2_7 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_4!(__inl_grad_apply_2_7, gpx, gpy)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_grad_apply_2_6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_5!(__inl_grad_apply_2_6, area3, c2v3, gpx, gpy, gx3, gy3, p)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(14904 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_6!(bd1, bd2, cvx, cvy, dt, fx, fy, gpx, gpy, m3, sx, sy, ux, uxo, uy, uyo)
    __inl_set_at_3_5 = 728
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_set_at_3_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_7!(__inl_set_at_3_5, amp, lv3, sx, vbx)
    __inl_set_at_4_5 = 728
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_set_at_4_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_8!(__inl_set_at_4_5, amp, lv3, sy, vby)
    __inl_diag_set_1_5_mg_vel_c5 = 274
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_1_5_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_9!(__inl_diag_set_1_5_mg_vel_c5, a_v, b_v, dg0, kd0, m0)
    __inl_diag_set_2_5_mg_vel_c5 = 1002
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_2_5_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_10!(__inl_diag_set_2_5_mg_vel_c5, a_v, b_v, dg1, kd1, m1)
    __inl_diag_set_3_5_mg_vel_c5 = 3820
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_3_5_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_11!(__inl_diag_set_3_5_mg_vel_c5, a_v, b_v, dg2, kd2, m2)
    __inl_diag_set_4_5_mg_vel_c5 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_4_5_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_12!(__inl_diag_set_4_5_mg_vel_c5, a_v, b_v, dg3, kd3, m3)
    __inl_zero_at_5_3_mg_vel_c5 = 728
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_5_3_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_13!(__inl_zero_at_5_3_mg_vel_c5, fx, lv3)
    begin
        __inl_sqnorm_set_6_2_mg_vel_c5 = 14904
        @cuda threads = 1 blocks = 1 cuda_glue_root_step_2!(rnv)
    end
    if div(__inl_sqnorm_set_6_2_mg_vel_c5 - 1, 1) + 1 < 32768
        @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_sqnorm_set_6_2_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_14!(__inl_sqnorm_set_6_2_mg_vel_c5, fx, rnv)
    else
        @cuda threads = nthread_per_block blocks = min(max(1, Base.cld(div(__inl_sqnorm_set_6_2_mg_vel_c5 - 1, 1) + 1, nthread_per_block)), 1024) cuda_kernel_root_step_15!(__inl_sqnorm_set_6_2_mg_vel_c5, fx, rnv)
    end
    begin
        __inl_residual_set_7_11_mg_vel_c5 = 728
        __inl_residual_set_7_12_mg_vel_c5 = 29056
        __inl_residual_set_7_13_mg_vel_c5 = 14904
        CUDA.@allowscalar begin
                tolsq_mg_vel_c5 = rtol * rtol * rnv[1] + atol * atol
            end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_7_13_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_16!(__inl_residual_set_7_13_mg_vel_c5, a_v, m3, r3, sx)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_7_12_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_17!(__inl_residual_set_7_12_mg_vel_c5, area3, b_v, c2v3, gx3, gy3, r3, sx)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_7_13_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_18!(__inl_residual_set_7_13_mg_vel_c5, fx, r3)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_7_11_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_19!(__inl_residual_set_7_11_mg_vel_c5, lv3, r3)
    begin
        __inl_sqnorm_set_8_2_mg_vel_c5 = 14904
        @cuda threads = 1 blocks = 1 cuda_glue_root_step_3!(rnv)
    end
    if div(__inl_sqnorm_set_8_2_mg_vel_c5 - 1, 1) + 1 < 32768
        @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_sqnorm_set_8_2_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_20!(__inl_sqnorm_set_8_2_mg_vel_c5, r3, rnv)
    else
        @cuda threads = nthread_per_block blocks = min(max(1, Base.cld(div(__inl_sqnorm_set_8_2_mg_vel_c5 - 1, 1) + 1, nthread_per_block)), 1024) cuda_kernel_root_step_21!(__inl_sqnorm_set_8_2_mg_vel_c5, r3, rnv)
    end
    begin
        CUDA.@allowscalar begin
                rn_mg_vel_c5 = rnv[1]
            end
        @cuda threads = 1 blocks = 1 cuda_glue_root_step_4!(nitx)
    end
    for kk_mg_vel_c5 = 1:maxit
        if rn_mg_vel_c5 > tolsq_mg_vel_c5
            for sa1_mg_vel_c5 = 1:nu1
                begin
                    __inl_cheb_sweep_9_17_mg_vel_c5 = 728
                    __inl_cheb_sweep_9_18_mg_vel_c5 = 29056
                    __inl_cheb_sweep_9_19_mg_vel_c5 = 14904
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_9_3_mg_vel_c5 = lmax[4]
                            lmin_cheb_sweep_c9_mg_vel_c5 = __inl_cheb_sweep_9_3_mg_vel_c5 / cratio
                            theta_cheb_sweep_c9_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_9_3_mg_vel_c5 + lmin_cheb_sweep_c9_mg_vel_c5)
                            delta_cheb_sweep_c9_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_9_3_mg_vel_c5 - lmin_cheb_sweep_c9_mg_vel_c5)
                            sig_cheb_sweep_c9_mg_vel_c5 = theta_cheb_sweep_c9_mg_vel_c5 / delta_cheb_sweep_c9_mg_vel_c5
                            rho_cheb_sweep_c9_mg_vel_c5 = 1.0 / sig_cheb_sweep_c9_mg_vel_c5
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_22!(__inl_cheb_sweep_9_19_mg_vel_c5, a_v, m3, r3, sx)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_18_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_23!(__inl_cheb_sweep_9_18_mg_vel_c5, area3, b_v, c2v3, gx3, gy3, r3, sx)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_24!(__inl_cheb_sweep_9_19_mg_vel_c5, fx, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_17_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_25!(__inl_cheb_sweep_9_17_mg_vel_c5, lv3, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_26!(__inl_cheb_sweep_9_19_mg_vel_c5, dg3, e3, r3, sx, theta_cheb_sweep_c9_mg_vel_c5)
                for j_cheb_sweep_c9_mg_vel_c5 = 2:cdeg
                    rho1_cheb_sweep_c9_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c9_mg_vel_c5 - rho_cheb_sweep_c9_mg_vel_c5)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_27!(__inl_cheb_sweep_9_19_mg_vel_c5, a_v, m3, r3, sx)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_18_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_28!(__inl_cheb_sweep_9_18_mg_vel_c5, area3, b_v, c2v3, gx3, gy3, r3, sx)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_29!(__inl_cheb_sweep_9_19_mg_vel_c5, fx, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_17_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_30!(__inl_cheb_sweep_9_17_mg_vel_c5, lv3, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_31!(__inl_cheb_sweep_9_19_mg_vel_c5, delta_cheb_sweep_c9_mg_vel_c5, dg3, e3, r3, rho1_cheb_sweep_c9_mg_vel_c5, rho_cheb_sweep_c9_mg_vel_c5, sx)
                    rho_cheb_sweep_c9_mg_vel_c5 = rho1_cheb_sweep_c9_mg_vel_c5
                end
            end
            __inl_residual_set_10_11_mg_vel_c5 = 728
            __inl_residual_set_10_12_mg_vel_c5 = 29056
            __inl_residual_set_10_13_mg_vel_c5 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_10_13_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_32!(__inl_residual_set_10_13_mg_vel_c5, a_v, m3, r3, sx)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_10_12_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_33!(__inl_residual_set_10_12_mg_vel_c5, area3, b_v, c2v3, gx3, gy3, r3, sx)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_10_13_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_34!(__inl_residual_set_10_13_mg_vel_c5, fx, r3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_10_11_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_35!(__inl_residual_set_10_11_mg_vel_c5, lv3, r3)
            __inl_restrict_to_11_3_mg_vel_c5 = 14904
            __inl_restrict_to_11_4_mg_vel_c5 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_11_4_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_36!(__inl_restrict_to_11_4_mg_vel_c5, f2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_11_3_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_37!(__inl_restrict_to_11_3_mg_vel_c5, f2, par3, r3)
            __inl_zero_at_12_3_mg_vel_c5 = 364
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_12_3_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_38!(__inl_zero_at_12_3_mg_vel_c5, f2, lv2)
            __inl_fill_zero_13_2_mg_vel_c5 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_fill_zero_13_2_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_39!(__inl_fill_zero_13_2_mg_vel_c5, u2)
            for sa2_mg_vel_c5 = 1:nu1
                begin
                    __inl_cheb_sweep_14_17_mg_vel_c5 = 364
                    __inl_cheb_sweep_14_18_mg_vel_c5 = 7264
                    __inl_cheb_sweep_14_19_mg_vel_c5 = 3820
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_14_3_mg_vel_c5 = lmax[3]
                            lmin_cheb_sweep_c14_mg_vel_c5 = __inl_cheb_sweep_14_3_mg_vel_c5 / cratio
                            theta_cheb_sweep_c14_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_14_3_mg_vel_c5 + lmin_cheb_sweep_c14_mg_vel_c5)
                            delta_cheb_sweep_c14_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_14_3_mg_vel_c5 - lmin_cheb_sweep_c14_mg_vel_c5)
                            sig_cheb_sweep_c14_mg_vel_c5 = theta_cheb_sweep_c14_mg_vel_c5 / delta_cheb_sweep_c14_mg_vel_c5
                            rho_cheb_sweep_c14_mg_vel_c5 = 1.0 / sig_cheb_sweep_c14_mg_vel_c5
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_40!(__inl_cheb_sweep_14_19_mg_vel_c5, a_v, m2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_18_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_41!(__inl_cheb_sweep_14_18_mg_vel_c5, area2, b_v, c2v2, gx2, gy2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_42!(__inl_cheb_sweep_14_19_mg_vel_c5, f2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_17_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_43!(__inl_cheb_sweep_14_17_mg_vel_c5, lv2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_44!(__inl_cheb_sweep_14_19_mg_vel_c5, dg2, e2, r2, theta_cheb_sweep_c14_mg_vel_c5, u2)
                for j_cheb_sweep_c14_mg_vel_c5 = 2:cdeg
                    rho1_cheb_sweep_c14_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c14_mg_vel_c5 - rho_cheb_sweep_c14_mg_vel_c5)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_45!(__inl_cheb_sweep_14_19_mg_vel_c5, a_v, m2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_18_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_46!(__inl_cheb_sweep_14_18_mg_vel_c5, area2, b_v, c2v2, gx2, gy2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_47!(__inl_cheb_sweep_14_19_mg_vel_c5, f2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_17_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_48!(__inl_cheb_sweep_14_17_mg_vel_c5, lv2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_49!(__inl_cheb_sweep_14_19_mg_vel_c5, delta_cheb_sweep_c14_mg_vel_c5, dg2, e2, r2, rho1_cheb_sweep_c14_mg_vel_c5, rho_cheb_sweep_c14_mg_vel_c5, u2)
                    rho_cheb_sweep_c14_mg_vel_c5 = rho1_cheb_sweep_c14_mg_vel_c5
                end
            end
            __inl_residual_set_15_11_mg_vel_c5 = 364
            __inl_residual_set_15_12_mg_vel_c5 = 7264
            __inl_residual_set_15_13_mg_vel_c5 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_15_13_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_50!(__inl_residual_set_15_13_mg_vel_c5, a_v, m2, r2, u2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_15_12_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_51!(__inl_residual_set_15_12_mg_vel_c5, area2, b_v, c2v2, gx2, gy2, r2, u2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_15_13_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_52!(__inl_residual_set_15_13_mg_vel_c5, f2, r2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_15_11_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_53!(__inl_residual_set_15_11_mg_vel_c5, lv2, r2)
            __inl_restrict_to_16_3_mg_vel_c5 = 3820
            __inl_restrict_to_16_4_mg_vel_c5 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_16_4_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_54!(__inl_restrict_to_16_4_mg_vel_c5, f1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_16_3_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_55!(__inl_restrict_to_16_3_mg_vel_c5, f1, par2, r2)
            __inl_zero_at_17_3_mg_vel_c5 = 182
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_17_3_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_56!(__inl_zero_at_17_3_mg_vel_c5, f1, lv1)
            __inl_fill_zero_18_2_mg_vel_c5 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_fill_zero_18_2_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_57!(__inl_fill_zero_18_2_mg_vel_c5, u1)
            for sa3_mg_vel_c5 = 1:nu1
                begin
                    __inl_cheb_sweep_19_17_mg_vel_c5 = 182
                    __inl_cheb_sweep_19_18_mg_vel_c5 = 1816
                    __inl_cheb_sweep_19_19_mg_vel_c5 = 1002
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_19_3_mg_vel_c5 = lmax[2]
                            lmin_cheb_sweep_c19_mg_vel_c5 = __inl_cheb_sweep_19_3_mg_vel_c5 / cratio
                            theta_cheb_sweep_c19_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_19_3_mg_vel_c5 + lmin_cheb_sweep_c19_mg_vel_c5)
                            delta_cheb_sweep_c19_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_19_3_mg_vel_c5 - lmin_cheb_sweep_c19_mg_vel_c5)
                            sig_cheb_sweep_c19_mg_vel_c5 = theta_cheb_sweep_c19_mg_vel_c5 / delta_cheb_sweep_c19_mg_vel_c5
                            rho_cheb_sweep_c19_mg_vel_c5 = 1.0 / sig_cheb_sweep_c19_mg_vel_c5
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_58!(__inl_cheb_sweep_19_19_mg_vel_c5, a_v, m1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_18_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_59!(__inl_cheb_sweep_19_18_mg_vel_c5, area1, b_v, c2v1, gx1, gy1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_60!(__inl_cheb_sweep_19_19_mg_vel_c5, f1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_17_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_61!(__inl_cheb_sweep_19_17_mg_vel_c5, lv1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_62!(__inl_cheb_sweep_19_19_mg_vel_c5, dg1, e1, r1, theta_cheb_sweep_c19_mg_vel_c5, u1)
                for j_cheb_sweep_c19_mg_vel_c5 = 2:cdeg
                    rho1_cheb_sweep_c19_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c19_mg_vel_c5 - rho_cheb_sweep_c19_mg_vel_c5)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_63!(__inl_cheb_sweep_19_19_mg_vel_c5, a_v, m1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_18_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_64!(__inl_cheb_sweep_19_18_mg_vel_c5, area1, b_v, c2v1, gx1, gy1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_65!(__inl_cheb_sweep_19_19_mg_vel_c5, f1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_17_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_66!(__inl_cheb_sweep_19_17_mg_vel_c5, lv1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_67!(__inl_cheb_sweep_19_19_mg_vel_c5, delta_cheb_sweep_c19_mg_vel_c5, dg1, e1, r1, rho1_cheb_sweep_c19_mg_vel_c5, rho_cheb_sweep_c19_mg_vel_c5, u1)
                    rho_cheb_sweep_c19_mg_vel_c5 = rho1_cheb_sweep_c19_mg_vel_c5
                end
            end
            __inl_residual_set_20_11_mg_vel_c5 = 182
            __inl_residual_set_20_12_mg_vel_c5 = 1816
            __inl_residual_set_20_13_mg_vel_c5 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_20_13_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_68!(__inl_residual_set_20_13_mg_vel_c5, a_v, m1, r1, u1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_20_12_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_69!(__inl_residual_set_20_12_mg_vel_c5, area1, b_v, c2v1, gx1, gy1, r1, u1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_20_13_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_70!(__inl_residual_set_20_13_mg_vel_c5, f1, r1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_20_11_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_71!(__inl_residual_set_20_11_mg_vel_c5, lv1, r1)
            __inl_restrict_to_21_3_mg_vel_c5 = 1002
            __inl_restrict_to_21_4_mg_vel_c5 = 274
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_21_4_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_72!(__inl_restrict_to_21_4_mg_vel_c5, f0)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_21_3_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_73!(__inl_restrict_to_21_3_mg_vel_c5, f0, par1, r1)
            __inl_zero_at_22_3_mg_vel_c5 = 91
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_22_3_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_74!(__inl_zero_at_22_3_mg_vel_c5, f0, lv0)
            __inl_fill_zero_23_2_mg_vel_c5 = 274
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_fill_zero_23_2_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_75!(__inl_fill_zero_23_2_mg_vel_c5, u0)
            for sb4_mg_vel_c5 = 1:ncs
                begin
                    __inl_cheb_sweep_24_17_mg_vel_c5 = 91
                    __inl_cheb_sweep_24_18_mg_vel_c5 = 454
                    __inl_cheb_sweep_24_19_mg_vel_c5 = 274
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_24_3_mg_vel_c5 = lmax[1]
                            lmin_cheb_sweep_c24_mg_vel_c5 = __inl_cheb_sweep_24_3_mg_vel_c5 / cratio0
                            theta_cheb_sweep_c24_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_24_3_mg_vel_c5 + lmin_cheb_sweep_c24_mg_vel_c5)
                            delta_cheb_sweep_c24_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_24_3_mg_vel_c5 - lmin_cheb_sweep_c24_mg_vel_c5)
                            sig_cheb_sweep_c24_mg_vel_c5 = theta_cheb_sweep_c24_mg_vel_c5 / delta_cheb_sweep_c24_mg_vel_c5
                            rho_cheb_sweep_c24_mg_vel_c5 = 1.0 / sig_cheb_sweep_c24_mg_vel_c5
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_76!(__inl_cheb_sweep_24_19_mg_vel_c5, a_v, m0, r0, u0)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_18_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_77!(__inl_cheb_sweep_24_18_mg_vel_c5, area0, b_v, c2v0, gx0, gy0, r0, u0)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_78!(__inl_cheb_sweep_24_19_mg_vel_c5, f0, r0)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_17_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_79!(__inl_cheb_sweep_24_17_mg_vel_c5, lv0, r0)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_80!(__inl_cheb_sweep_24_19_mg_vel_c5, dg0, e0, r0, theta_cheb_sweep_c24_mg_vel_c5, u0)
                for j_cheb_sweep_c24_mg_vel_c5 = 2:cdeg0
                    rho1_cheb_sweep_c24_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c24_mg_vel_c5 - rho_cheb_sweep_c24_mg_vel_c5)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_81!(__inl_cheb_sweep_24_19_mg_vel_c5, a_v, m0, r0, u0)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_18_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_82!(__inl_cheb_sweep_24_18_mg_vel_c5, area0, b_v, c2v0, gx0, gy0, r0, u0)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_83!(__inl_cheb_sweep_24_19_mg_vel_c5, f0, r0)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_17_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_84!(__inl_cheb_sweep_24_17_mg_vel_c5, lv0, r0)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_85!(__inl_cheb_sweep_24_19_mg_vel_c5, delta_cheb_sweep_c24_mg_vel_c5, dg0, e0, r0, rho1_cheb_sweep_c24_mg_vel_c5, rho_cheb_sweep_c24_mg_vel_c5, u0)
                    rho_cheb_sweep_c24_mg_vel_c5 = rho1_cheb_sweep_c24_mg_vel_c5
                end
            end
            __inl_prolong_set_25_3_mg_vel_c5 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_prolong_set_25_3_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_86!(__inl_prolong_set_25_3_mg_vel_c5, e1, par1, u0)
            __inl_zero_at_26_3_mg_vel_c5 = 182
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_26_3_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_87!(__inl_zero_at_26_3_mg_vel_c5, e1, lv1)
            __inl_add_to_27_3_mg_vel_c5 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_add_to_27_3_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_88!(__inl_add_to_27_3_mg_vel_c5, e1, u1)
            for sc5_mg_vel_c5 = 1:nu2
                begin
                    __inl_cheb_sweep_28_17_mg_vel_c5 = 182
                    __inl_cheb_sweep_28_18_mg_vel_c5 = 1816
                    __inl_cheb_sweep_28_19_mg_vel_c5 = 1002
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_28_3_mg_vel_c5 = lmax[2]
                            lmin_cheb_sweep_c28_mg_vel_c5 = __inl_cheb_sweep_28_3_mg_vel_c5 / cratio
                            theta_cheb_sweep_c28_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_28_3_mg_vel_c5 + lmin_cheb_sweep_c28_mg_vel_c5)
                            delta_cheb_sweep_c28_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_28_3_mg_vel_c5 - lmin_cheb_sweep_c28_mg_vel_c5)
                            sig_cheb_sweep_c28_mg_vel_c5 = theta_cheb_sweep_c28_mg_vel_c5 / delta_cheb_sweep_c28_mg_vel_c5
                            rho_cheb_sweep_c28_mg_vel_c5 = 1.0 / sig_cheb_sweep_c28_mg_vel_c5
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_89!(__inl_cheb_sweep_28_19_mg_vel_c5, a_v, m1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_18_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_90!(__inl_cheb_sweep_28_18_mg_vel_c5, area1, b_v, c2v1, gx1, gy1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_91!(__inl_cheb_sweep_28_19_mg_vel_c5, f1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_17_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_92!(__inl_cheb_sweep_28_17_mg_vel_c5, lv1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_93!(__inl_cheb_sweep_28_19_mg_vel_c5, dg1, e1, r1, theta_cheb_sweep_c28_mg_vel_c5, u1)
                for j_cheb_sweep_c28_mg_vel_c5 = 2:cdeg
                    rho1_cheb_sweep_c28_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c28_mg_vel_c5 - rho_cheb_sweep_c28_mg_vel_c5)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_94!(__inl_cheb_sweep_28_19_mg_vel_c5, a_v, m1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_18_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_95!(__inl_cheb_sweep_28_18_mg_vel_c5, area1, b_v, c2v1, gx1, gy1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_96!(__inl_cheb_sweep_28_19_mg_vel_c5, f1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_17_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_97!(__inl_cheb_sweep_28_17_mg_vel_c5, lv1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_98!(__inl_cheb_sweep_28_19_mg_vel_c5, delta_cheb_sweep_c28_mg_vel_c5, dg1, e1, r1, rho1_cheb_sweep_c28_mg_vel_c5, rho_cheb_sweep_c28_mg_vel_c5, u1)
                    rho_cheb_sweep_c28_mg_vel_c5 = rho1_cheb_sweep_c28_mg_vel_c5
                end
            end
            __inl_prolong_set_29_3_mg_vel_c5 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_prolong_set_29_3_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_99!(__inl_prolong_set_29_3_mg_vel_c5, e2, par2, u1)
            __inl_zero_at_30_3_mg_vel_c5 = 364
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_30_3_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_100!(__inl_zero_at_30_3_mg_vel_c5, e2, lv2)
            __inl_add_to_31_3_mg_vel_c5 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_add_to_31_3_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_101!(__inl_add_to_31_3_mg_vel_c5, e2, u2)
            for sc6_mg_vel_c5 = 1:nu2
                begin
                    __inl_cheb_sweep_32_17_mg_vel_c5 = 364
                    __inl_cheb_sweep_32_18_mg_vel_c5 = 7264
                    __inl_cheb_sweep_32_19_mg_vel_c5 = 3820
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_32_3_mg_vel_c5 = lmax[3]
                            lmin_cheb_sweep_c32_mg_vel_c5 = __inl_cheb_sweep_32_3_mg_vel_c5 / cratio
                            theta_cheb_sweep_c32_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_32_3_mg_vel_c5 + lmin_cheb_sweep_c32_mg_vel_c5)
                            delta_cheb_sweep_c32_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_32_3_mg_vel_c5 - lmin_cheb_sweep_c32_mg_vel_c5)
                            sig_cheb_sweep_c32_mg_vel_c5 = theta_cheb_sweep_c32_mg_vel_c5 / delta_cheb_sweep_c32_mg_vel_c5
                            rho_cheb_sweep_c32_mg_vel_c5 = 1.0 / sig_cheb_sweep_c32_mg_vel_c5
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_102!(__inl_cheb_sweep_32_19_mg_vel_c5, a_v, m2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_18_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_103!(__inl_cheb_sweep_32_18_mg_vel_c5, area2, b_v, c2v2, gx2, gy2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_104!(__inl_cheb_sweep_32_19_mg_vel_c5, f2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_17_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_105!(__inl_cheb_sweep_32_17_mg_vel_c5, lv2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_106!(__inl_cheb_sweep_32_19_mg_vel_c5, dg2, e2, r2, theta_cheb_sweep_c32_mg_vel_c5, u2)
                for j_cheb_sweep_c32_mg_vel_c5 = 2:cdeg
                    rho1_cheb_sweep_c32_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c32_mg_vel_c5 - rho_cheb_sweep_c32_mg_vel_c5)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_107!(__inl_cheb_sweep_32_19_mg_vel_c5, a_v, m2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_18_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_108!(__inl_cheb_sweep_32_18_mg_vel_c5, area2, b_v, c2v2, gx2, gy2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_109!(__inl_cheb_sweep_32_19_mg_vel_c5, f2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_17_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_110!(__inl_cheb_sweep_32_17_mg_vel_c5, lv2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_111!(__inl_cheb_sweep_32_19_mg_vel_c5, delta_cheb_sweep_c32_mg_vel_c5, dg2, e2, r2, rho1_cheb_sweep_c32_mg_vel_c5, rho_cheb_sweep_c32_mg_vel_c5, u2)
                    rho_cheb_sweep_c32_mg_vel_c5 = rho1_cheb_sweep_c32_mg_vel_c5
                end
            end
            __inl_prolong_set_33_3_mg_vel_c5 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_prolong_set_33_3_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_112!(__inl_prolong_set_33_3_mg_vel_c5, e3, par3, u2)
            __inl_zero_at_34_3_mg_vel_c5 = 728
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_34_3_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_113!(__inl_zero_at_34_3_mg_vel_c5, e3, lv3)
            __inl_add_to_35_3_mg_vel_c5 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_add_to_35_3_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_114!(__inl_add_to_35_3_mg_vel_c5, e3, sx)
            for sc7_mg_vel_c5 = 1:nu2
                begin
                    __inl_cheb_sweep_36_17_mg_vel_c5 = 728
                    __inl_cheb_sweep_36_18_mg_vel_c5 = 29056
                    __inl_cheb_sweep_36_19_mg_vel_c5 = 14904
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_36_3_mg_vel_c5 = lmax[4]
                            lmin_cheb_sweep_c36_mg_vel_c5 = __inl_cheb_sweep_36_3_mg_vel_c5 / cratio
                            theta_cheb_sweep_c36_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_36_3_mg_vel_c5 + lmin_cheb_sweep_c36_mg_vel_c5)
                            delta_cheb_sweep_c36_mg_vel_c5 = 0.5 * (__inl_cheb_sweep_36_3_mg_vel_c5 - lmin_cheb_sweep_c36_mg_vel_c5)
                            sig_cheb_sweep_c36_mg_vel_c5 = theta_cheb_sweep_c36_mg_vel_c5 / delta_cheb_sweep_c36_mg_vel_c5
                            rho_cheb_sweep_c36_mg_vel_c5 = 1.0 / sig_cheb_sweep_c36_mg_vel_c5
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_115!(__inl_cheb_sweep_36_19_mg_vel_c5, a_v, m3, r3, sx)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_18_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_116!(__inl_cheb_sweep_36_18_mg_vel_c5, area3, b_v, c2v3, gx3, gy3, r3, sx)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_117!(__inl_cheb_sweep_36_19_mg_vel_c5, fx, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_17_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_118!(__inl_cheb_sweep_36_17_mg_vel_c5, lv3, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_119!(__inl_cheb_sweep_36_19_mg_vel_c5, dg3, e3, r3, sx, theta_cheb_sweep_c36_mg_vel_c5)
                for j_cheb_sweep_c36_mg_vel_c5 = 2:cdeg
                    rho1_cheb_sweep_c36_mg_vel_c5 = 1.0 / (2.0sig_cheb_sweep_c36_mg_vel_c5 - rho_cheb_sweep_c36_mg_vel_c5)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_120!(__inl_cheb_sweep_36_19_mg_vel_c5, a_v, m3, r3, sx)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_18_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_121!(__inl_cheb_sweep_36_18_mg_vel_c5, area3, b_v, c2v3, gx3, gy3, r3, sx)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_122!(__inl_cheb_sweep_36_19_mg_vel_c5, fx, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_17_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_123!(__inl_cheb_sweep_36_17_mg_vel_c5, lv3, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_124!(__inl_cheb_sweep_36_19_mg_vel_c5, delta_cheb_sweep_c36_mg_vel_c5, dg3, e3, r3, rho1_cheb_sweep_c36_mg_vel_c5, rho_cheb_sweep_c36_mg_vel_c5, sx)
                    rho_cheb_sweep_c36_mg_vel_c5 = rho1_cheb_sweep_c36_mg_vel_c5
                end
            end
            __inl_residual_set_37_11_mg_vel_c5 = 728
            __inl_residual_set_37_12_mg_vel_c5 = 29056
            __inl_residual_set_37_13_mg_vel_c5 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_37_13_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_125!(__inl_residual_set_37_13_mg_vel_c5, a_v, m3, r3, sx)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_37_12_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_126!(__inl_residual_set_37_12_mg_vel_c5, area3, b_v, c2v3, gx3, gy3, r3, sx)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_37_13_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_127!(__inl_residual_set_37_13_mg_vel_c5, fx, r3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_37_11_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_128!(__inl_residual_set_37_11_mg_vel_c5, lv3, r3)
            begin
                __inl_sqnorm_set_38_2_mg_vel_c5 = 14904
                @cuda threads = 1 blocks = 1 cuda_glue_root_step_5!(rnv)
            end
            if div(__inl_sqnorm_set_38_2_mg_vel_c5 - 1, 1) + 1 < 32768
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_sqnorm_set_38_2_mg_vel_c5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_129!(__inl_sqnorm_set_38_2_mg_vel_c5, r3, rnv)
            else
                @cuda threads = nthread_per_block blocks = min(max(1, Base.cld(div(__inl_sqnorm_set_38_2_mg_vel_c5 - 1, 1) + 1, nthread_per_block)), 1024) cuda_kernel_root_step_130!(__inl_sqnorm_set_38_2_mg_vel_c5, r3, rnv)
            end
            begin
                CUDA.@allowscalar begin
                        rn_mg_vel_c5 = rnv[1]
                    end
                @cuda threads = 1 blocks = 1 cuda_glue_root_step_6!(nitx)
            end
        end
    end
    __inl_diag_set_1_5_mg_vel_c6 = 274
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_1_5_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_131!(__inl_diag_set_1_5_mg_vel_c6, a_v, b_v, dg0, kd0, m0)
    __inl_diag_set_2_5_mg_vel_c6 = 1002
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_2_5_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_132!(__inl_diag_set_2_5_mg_vel_c6, a_v, b_v, dg1, kd1, m1)
    __inl_diag_set_3_5_mg_vel_c6 = 3820
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_3_5_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_133!(__inl_diag_set_3_5_mg_vel_c6, a_v, b_v, dg2, kd2, m2)
    __inl_diag_set_4_5_mg_vel_c6 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_4_5_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_134!(__inl_diag_set_4_5_mg_vel_c6, a_v, b_v, dg3, kd3, m3)
    __inl_zero_at_5_3_mg_vel_c6 = 728
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_5_3_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_135!(__inl_zero_at_5_3_mg_vel_c6, fy, lv3)
    begin
        __inl_sqnorm_set_6_2_mg_vel_c6 = 14904
        @cuda threads = 1 blocks = 1 cuda_glue_root_step_7!(rnv)
    end
    if div(__inl_sqnorm_set_6_2_mg_vel_c6 - 1, 1) + 1 < 32768
        @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_sqnorm_set_6_2_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_136!(__inl_sqnorm_set_6_2_mg_vel_c6, fy, rnv)
    else
        @cuda threads = nthread_per_block blocks = min(max(1, Base.cld(div(__inl_sqnorm_set_6_2_mg_vel_c6 - 1, 1) + 1, nthread_per_block)), 1024) cuda_kernel_root_step_137!(__inl_sqnorm_set_6_2_mg_vel_c6, fy, rnv)
    end
    begin
        __inl_residual_set_7_11_mg_vel_c6 = 728
        __inl_residual_set_7_12_mg_vel_c6 = 29056
        __inl_residual_set_7_13_mg_vel_c6 = 14904
        CUDA.@allowscalar begin
                tolsq_mg_vel_c6 = rtol * rtol * rnv[1] + atol * atol
            end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_7_13_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_138!(__inl_residual_set_7_13_mg_vel_c6, a_v, m3, r3, sy)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_7_12_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_139!(__inl_residual_set_7_12_mg_vel_c6, area3, b_v, c2v3, gx3, gy3, r3, sy)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_7_13_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_140!(__inl_residual_set_7_13_mg_vel_c6, fy, r3)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_7_11_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_141!(__inl_residual_set_7_11_mg_vel_c6, lv3, r3)
    begin
        __inl_sqnorm_set_8_2_mg_vel_c6 = 14904
        @cuda threads = 1 blocks = 1 cuda_glue_root_step_8!(rnv)
    end
    if div(__inl_sqnorm_set_8_2_mg_vel_c6 - 1, 1) + 1 < 32768
        @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_sqnorm_set_8_2_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_142!(__inl_sqnorm_set_8_2_mg_vel_c6, r3, rnv)
    else
        @cuda threads = nthread_per_block blocks = min(max(1, Base.cld(div(__inl_sqnorm_set_8_2_mg_vel_c6 - 1, 1) + 1, nthread_per_block)), 1024) cuda_kernel_root_step_143!(__inl_sqnorm_set_8_2_mg_vel_c6, r3, rnv)
    end
    begin
        CUDA.@allowscalar begin
                rn_mg_vel_c6 = rnv[1]
            end
        @cuda threads = 1 blocks = 1 cuda_glue_root_step_9!(nity)
    end
    for kk_mg_vel_c6 = 1:maxit
        if rn_mg_vel_c6 > tolsq_mg_vel_c6
            for sa1_mg_vel_c6 = 1:nu1
                begin
                    __inl_cheb_sweep_9_17_mg_vel_c6 = 728
                    __inl_cheb_sweep_9_18_mg_vel_c6 = 29056
                    __inl_cheb_sweep_9_19_mg_vel_c6 = 14904
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_9_3_mg_vel_c6 = lmax[4]
                            lmin_cheb_sweep_c9_mg_vel_c6 = __inl_cheb_sweep_9_3_mg_vel_c6 / cratio
                            theta_cheb_sweep_c9_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_9_3_mg_vel_c6 + lmin_cheb_sweep_c9_mg_vel_c6)
                            delta_cheb_sweep_c9_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_9_3_mg_vel_c6 - lmin_cheb_sweep_c9_mg_vel_c6)
                            sig_cheb_sweep_c9_mg_vel_c6 = theta_cheb_sweep_c9_mg_vel_c6 / delta_cheb_sweep_c9_mg_vel_c6
                            rho_cheb_sweep_c9_mg_vel_c6 = 1.0 / sig_cheb_sweep_c9_mg_vel_c6
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_144!(__inl_cheb_sweep_9_19_mg_vel_c6, a_v, m3, r3, sy)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_18_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_145!(__inl_cheb_sweep_9_18_mg_vel_c6, area3, b_v, c2v3, gx3, gy3, r3, sy)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_146!(__inl_cheb_sweep_9_19_mg_vel_c6, fy, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_17_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_147!(__inl_cheb_sweep_9_17_mg_vel_c6, lv3, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_148!(__inl_cheb_sweep_9_19_mg_vel_c6, dg3, e3, r3, sy, theta_cheb_sweep_c9_mg_vel_c6)
                for j_cheb_sweep_c9_mg_vel_c6 = 2:cdeg
                    rho1_cheb_sweep_c9_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c9_mg_vel_c6 - rho_cheb_sweep_c9_mg_vel_c6)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_149!(__inl_cheb_sweep_9_19_mg_vel_c6, a_v, m3, r3, sy)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_18_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_150!(__inl_cheb_sweep_9_18_mg_vel_c6, area3, b_v, c2v3, gx3, gy3, r3, sy)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_151!(__inl_cheb_sweep_9_19_mg_vel_c6, fy, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_17_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_152!(__inl_cheb_sweep_9_17_mg_vel_c6, lv3, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_153!(__inl_cheb_sweep_9_19_mg_vel_c6, delta_cheb_sweep_c9_mg_vel_c6, dg3, e3, r3, rho1_cheb_sweep_c9_mg_vel_c6, rho_cheb_sweep_c9_mg_vel_c6, sy)
                    rho_cheb_sweep_c9_mg_vel_c6 = rho1_cheb_sweep_c9_mg_vel_c6
                end
            end
            __inl_residual_set_10_11_mg_vel_c6 = 728
            __inl_residual_set_10_12_mg_vel_c6 = 29056
            __inl_residual_set_10_13_mg_vel_c6 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_10_13_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_154!(__inl_residual_set_10_13_mg_vel_c6, a_v, m3, r3, sy)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_10_12_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_155!(__inl_residual_set_10_12_mg_vel_c6, area3, b_v, c2v3, gx3, gy3, r3, sy)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_10_13_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_156!(__inl_residual_set_10_13_mg_vel_c6, fy, r3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_10_11_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_157!(__inl_residual_set_10_11_mg_vel_c6, lv3, r3)
            __inl_restrict_to_11_3_mg_vel_c6 = 14904
            __inl_restrict_to_11_4_mg_vel_c6 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_11_4_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_158!(__inl_restrict_to_11_4_mg_vel_c6, f2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_11_3_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_159!(__inl_restrict_to_11_3_mg_vel_c6, f2, par3, r3)
            __inl_zero_at_12_3_mg_vel_c6 = 364
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_12_3_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_160!(__inl_zero_at_12_3_mg_vel_c6, f2, lv2)
            __inl_fill_zero_13_2_mg_vel_c6 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_fill_zero_13_2_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_161!(__inl_fill_zero_13_2_mg_vel_c6, u2)
            for sa2_mg_vel_c6 = 1:nu1
                begin
                    __inl_cheb_sweep_14_17_mg_vel_c6 = 364
                    __inl_cheb_sweep_14_18_mg_vel_c6 = 7264
                    __inl_cheb_sweep_14_19_mg_vel_c6 = 3820
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_14_3_mg_vel_c6 = lmax[3]
                            lmin_cheb_sweep_c14_mg_vel_c6 = __inl_cheb_sweep_14_3_mg_vel_c6 / cratio
                            theta_cheb_sweep_c14_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_14_3_mg_vel_c6 + lmin_cheb_sweep_c14_mg_vel_c6)
                            delta_cheb_sweep_c14_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_14_3_mg_vel_c6 - lmin_cheb_sweep_c14_mg_vel_c6)
                            sig_cheb_sweep_c14_mg_vel_c6 = theta_cheb_sweep_c14_mg_vel_c6 / delta_cheb_sweep_c14_mg_vel_c6
                            rho_cheb_sweep_c14_mg_vel_c6 = 1.0 / sig_cheb_sweep_c14_mg_vel_c6
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_162!(__inl_cheb_sweep_14_19_mg_vel_c6, a_v, m2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_18_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_163!(__inl_cheb_sweep_14_18_mg_vel_c6, area2, b_v, c2v2, gx2, gy2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_164!(__inl_cheb_sweep_14_19_mg_vel_c6, f2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_17_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_165!(__inl_cheb_sweep_14_17_mg_vel_c6, lv2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_166!(__inl_cheb_sweep_14_19_mg_vel_c6, dg2, e2, r2, theta_cheb_sweep_c14_mg_vel_c6, u2)
                for j_cheb_sweep_c14_mg_vel_c6 = 2:cdeg
                    rho1_cheb_sweep_c14_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c14_mg_vel_c6 - rho_cheb_sweep_c14_mg_vel_c6)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_167!(__inl_cheb_sweep_14_19_mg_vel_c6, a_v, m2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_18_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_168!(__inl_cheb_sweep_14_18_mg_vel_c6, area2, b_v, c2v2, gx2, gy2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_169!(__inl_cheb_sweep_14_19_mg_vel_c6, f2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_17_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_170!(__inl_cheb_sweep_14_17_mg_vel_c6, lv2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_171!(__inl_cheb_sweep_14_19_mg_vel_c6, delta_cheb_sweep_c14_mg_vel_c6, dg2, e2, r2, rho1_cheb_sweep_c14_mg_vel_c6, rho_cheb_sweep_c14_mg_vel_c6, u2)
                    rho_cheb_sweep_c14_mg_vel_c6 = rho1_cheb_sweep_c14_mg_vel_c6
                end
            end
            __inl_residual_set_15_11_mg_vel_c6 = 364
            __inl_residual_set_15_12_mg_vel_c6 = 7264
            __inl_residual_set_15_13_mg_vel_c6 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_15_13_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_172!(__inl_residual_set_15_13_mg_vel_c6, a_v, m2, r2, u2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_15_12_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_173!(__inl_residual_set_15_12_mg_vel_c6, area2, b_v, c2v2, gx2, gy2, r2, u2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_15_13_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_174!(__inl_residual_set_15_13_mg_vel_c6, f2, r2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_15_11_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_175!(__inl_residual_set_15_11_mg_vel_c6, lv2, r2)
            __inl_restrict_to_16_3_mg_vel_c6 = 3820
            __inl_restrict_to_16_4_mg_vel_c6 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_16_4_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_176!(__inl_restrict_to_16_4_mg_vel_c6, f1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_16_3_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_177!(__inl_restrict_to_16_3_mg_vel_c6, f1, par2, r2)
            __inl_zero_at_17_3_mg_vel_c6 = 182
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_17_3_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_178!(__inl_zero_at_17_3_mg_vel_c6, f1, lv1)
            __inl_fill_zero_18_2_mg_vel_c6 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_fill_zero_18_2_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_179!(__inl_fill_zero_18_2_mg_vel_c6, u1)
            for sa3_mg_vel_c6 = 1:nu1
                begin
                    __inl_cheb_sweep_19_17_mg_vel_c6 = 182
                    __inl_cheb_sweep_19_18_mg_vel_c6 = 1816
                    __inl_cheb_sweep_19_19_mg_vel_c6 = 1002
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_19_3_mg_vel_c6 = lmax[2]
                            lmin_cheb_sweep_c19_mg_vel_c6 = __inl_cheb_sweep_19_3_mg_vel_c6 / cratio
                            theta_cheb_sweep_c19_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_19_3_mg_vel_c6 + lmin_cheb_sweep_c19_mg_vel_c6)
                            delta_cheb_sweep_c19_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_19_3_mg_vel_c6 - lmin_cheb_sweep_c19_mg_vel_c6)
                            sig_cheb_sweep_c19_mg_vel_c6 = theta_cheb_sweep_c19_mg_vel_c6 / delta_cheb_sweep_c19_mg_vel_c6
                            rho_cheb_sweep_c19_mg_vel_c6 = 1.0 / sig_cheb_sweep_c19_mg_vel_c6
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_180!(__inl_cheb_sweep_19_19_mg_vel_c6, a_v, m1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_18_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_181!(__inl_cheb_sweep_19_18_mg_vel_c6, area1, b_v, c2v1, gx1, gy1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_182!(__inl_cheb_sweep_19_19_mg_vel_c6, f1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_17_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_183!(__inl_cheb_sweep_19_17_mg_vel_c6, lv1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_184!(__inl_cheb_sweep_19_19_mg_vel_c6, dg1, e1, r1, theta_cheb_sweep_c19_mg_vel_c6, u1)
                for j_cheb_sweep_c19_mg_vel_c6 = 2:cdeg
                    rho1_cheb_sweep_c19_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c19_mg_vel_c6 - rho_cheb_sweep_c19_mg_vel_c6)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_185!(__inl_cheb_sweep_19_19_mg_vel_c6, a_v, m1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_18_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_186!(__inl_cheb_sweep_19_18_mg_vel_c6, area1, b_v, c2v1, gx1, gy1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_187!(__inl_cheb_sweep_19_19_mg_vel_c6, f1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_17_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_188!(__inl_cheb_sweep_19_17_mg_vel_c6, lv1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_189!(__inl_cheb_sweep_19_19_mg_vel_c6, delta_cheb_sweep_c19_mg_vel_c6, dg1, e1, r1, rho1_cheb_sweep_c19_mg_vel_c6, rho_cheb_sweep_c19_mg_vel_c6, u1)
                    rho_cheb_sweep_c19_mg_vel_c6 = rho1_cheb_sweep_c19_mg_vel_c6
                end
            end
            __inl_residual_set_20_11_mg_vel_c6 = 182
            __inl_residual_set_20_12_mg_vel_c6 = 1816
            __inl_residual_set_20_13_mg_vel_c6 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_20_13_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_190!(__inl_residual_set_20_13_mg_vel_c6, a_v, m1, r1, u1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_20_12_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_191!(__inl_residual_set_20_12_mg_vel_c6, area1, b_v, c2v1, gx1, gy1, r1, u1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_20_13_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_192!(__inl_residual_set_20_13_mg_vel_c6, f1, r1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_20_11_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_193!(__inl_residual_set_20_11_mg_vel_c6, lv1, r1)
            __inl_restrict_to_21_3_mg_vel_c6 = 1002
            __inl_restrict_to_21_4_mg_vel_c6 = 274
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_21_4_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_194!(__inl_restrict_to_21_4_mg_vel_c6, f0)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_21_3_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_195!(__inl_restrict_to_21_3_mg_vel_c6, f0, par1, r1)
            __inl_zero_at_22_3_mg_vel_c6 = 91
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_22_3_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_196!(__inl_zero_at_22_3_mg_vel_c6, f0, lv0)
            __inl_fill_zero_23_2_mg_vel_c6 = 274
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_fill_zero_23_2_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_197!(__inl_fill_zero_23_2_mg_vel_c6, u0)
            for sb4_mg_vel_c6 = 1:ncs
                begin
                    __inl_cheb_sweep_24_17_mg_vel_c6 = 91
                    __inl_cheb_sweep_24_18_mg_vel_c6 = 454
                    __inl_cheb_sweep_24_19_mg_vel_c6 = 274
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_24_3_mg_vel_c6 = lmax[1]
                            lmin_cheb_sweep_c24_mg_vel_c6 = __inl_cheb_sweep_24_3_mg_vel_c6 / cratio0
                            theta_cheb_sweep_c24_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_24_3_mg_vel_c6 + lmin_cheb_sweep_c24_mg_vel_c6)
                            delta_cheb_sweep_c24_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_24_3_mg_vel_c6 - lmin_cheb_sweep_c24_mg_vel_c6)
                            sig_cheb_sweep_c24_mg_vel_c6 = theta_cheb_sweep_c24_mg_vel_c6 / delta_cheb_sweep_c24_mg_vel_c6
                            rho_cheb_sweep_c24_mg_vel_c6 = 1.0 / sig_cheb_sweep_c24_mg_vel_c6
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_198!(__inl_cheb_sweep_24_19_mg_vel_c6, a_v, m0, r0, u0)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_18_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_199!(__inl_cheb_sweep_24_18_mg_vel_c6, area0, b_v, c2v0, gx0, gy0, r0, u0)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_200!(__inl_cheb_sweep_24_19_mg_vel_c6, f0, r0)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_17_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_201!(__inl_cheb_sweep_24_17_mg_vel_c6, lv0, r0)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_202!(__inl_cheb_sweep_24_19_mg_vel_c6, dg0, e0, r0, theta_cheb_sweep_c24_mg_vel_c6, u0)
                for j_cheb_sweep_c24_mg_vel_c6 = 2:cdeg0
                    rho1_cheb_sweep_c24_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c24_mg_vel_c6 - rho_cheb_sweep_c24_mg_vel_c6)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_203!(__inl_cheb_sweep_24_19_mg_vel_c6, a_v, m0, r0, u0)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_18_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_204!(__inl_cheb_sweep_24_18_mg_vel_c6, area0, b_v, c2v0, gx0, gy0, r0, u0)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_205!(__inl_cheb_sweep_24_19_mg_vel_c6, f0, r0)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_17_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_206!(__inl_cheb_sweep_24_17_mg_vel_c6, lv0, r0)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_207!(__inl_cheb_sweep_24_19_mg_vel_c6, delta_cheb_sweep_c24_mg_vel_c6, dg0, e0, r0, rho1_cheb_sweep_c24_mg_vel_c6, rho_cheb_sweep_c24_mg_vel_c6, u0)
                    rho_cheb_sweep_c24_mg_vel_c6 = rho1_cheb_sweep_c24_mg_vel_c6
                end
            end
            __inl_prolong_set_25_3_mg_vel_c6 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_prolong_set_25_3_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_208!(__inl_prolong_set_25_3_mg_vel_c6, e1, par1, u0)
            __inl_zero_at_26_3_mg_vel_c6 = 182
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_26_3_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_209!(__inl_zero_at_26_3_mg_vel_c6, e1, lv1)
            __inl_add_to_27_3_mg_vel_c6 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_add_to_27_3_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_210!(__inl_add_to_27_3_mg_vel_c6, e1, u1)
            for sc5_mg_vel_c6 = 1:nu2
                begin
                    __inl_cheb_sweep_28_17_mg_vel_c6 = 182
                    __inl_cheb_sweep_28_18_mg_vel_c6 = 1816
                    __inl_cheb_sweep_28_19_mg_vel_c6 = 1002
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_28_3_mg_vel_c6 = lmax[2]
                            lmin_cheb_sweep_c28_mg_vel_c6 = __inl_cheb_sweep_28_3_mg_vel_c6 / cratio
                            theta_cheb_sweep_c28_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_28_3_mg_vel_c6 + lmin_cheb_sweep_c28_mg_vel_c6)
                            delta_cheb_sweep_c28_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_28_3_mg_vel_c6 - lmin_cheb_sweep_c28_mg_vel_c6)
                            sig_cheb_sweep_c28_mg_vel_c6 = theta_cheb_sweep_c28_mg_vel_c6 / delta_cheb_sweep_c28_mg_vel_c6
                            rho_cheb_sweep_c28_mg_vel_c6 = 1.0 / sig_cheb_sweep_c28_mg_vel_c6
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_211!(__inl_cheb_sweep_28_19_mg_vel_c6, a_v, m1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_18_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_212!(__inl_cheb_sweep_28_18_mg_vel_c6, area1, b_v, c2v1, gx1, gy1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_213!(__inl_cheb_sweep_28_19_mg_vel_c6, f1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_17_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_214!(__inl_cheb_sweep_28_17_mg_vel_c6, lv1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_215!(__inl_cheb_sweep_28_19_mg_vel_c6, dg1, e1, r1, theta_cheb_sweep_c28_mg_vel_c6, u1)
                for j_cheb_sweep_c28_mg_vel_c6 = 2:cdeg
                    rho1_cheb_sweep_c28_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c28_mg_vel_c6 - rho_cheb_sweep_c28_mg_vel_c6)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_216!(__inl_cheb_sweep_28_19_mg_vel_c6, a_v, m1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_18_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_217!(__inl_cheb_sweep_28_18_mg_vel_c6, area1, b_v, c2v1, gx1, gy1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_218!(__inl_cheb_sweep_28_19_mg_vel_c6, f1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_17_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_219!(__inl_cheb_sweep_28_17_mg_vel_c6, lv1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_220!(__inl_cheb_sweep_28_19_mg_vel_c6, delta_cheb_sweep_c28_mg_vel_c6, dg1, e1, r1, rho1_cheb_sweep_c28_mg_vel_c6, rho_cheb_sweep_c28_mg_vel_c6, u1)
                    rho_cheb_sweep_c28_mg_vel_c6 = rho1_cheb_sweep_c28_mg_vel_c6
                end
            end
            __inl_prolong_set_29_3_mg_vel_c6 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_prolong_set_29_3_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_221!(__inl_prolong_set_29_3_mg_vel_c6, e2, par2, u1)
            __inl_zero_at_30_3_mg_vel_c6 = 364
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_30_3_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_222!(__inl_zero_at_30_3_mg_vel_c6, e2, lv2)
            __inl_add_to_31_3_mg_vel_c6 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_add_to_31_3_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_223!(__inl_add_to_31_3_mg_vel_c6, e2, u2)
            for sc6_mg_vel_c6 = 1:nu2
                begin
                    __inl_cheb_sweep_32_17_mg_vel_c6 = 364
                    __inl_cheb_sweep_32_18_mg_vel_c6 = 7264
                    __inl_cheb_sweep_32_19_mg_vel_c6 = 3820
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_32_3_mg_vel_c6 = lmax[3]
                            lmin_cheb_sweep_c32_mg_vel_c6 = __inl_cheb_sweep_32_3_mg_vel_c6 / cratio
                            theta_cheb_sweep_c32_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_32_3_mg_vel_c6 + lmin_cheb_sweep_c32_mg_vel_c6)
                            delta_cheb_sweep_c32_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_32_3_mg_vel_c6 - lmin_cheb_sweep_c32_mg_vel_c6)
                            sig_cheb_sweep_c32_mg_vel_c6 = theta_cheb_sweep_c32_mg_vel_c6 / delta_cheb_sweep_c32_mg_vel_c6
                            rho_cheb_sweep_c32_mg_vel_c6 = 1.0 / sig_cheb_sweep_c32_mg_vel_c6
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_224!(__inl_cheb_sweep_32_19_mg_vel_c6, a_v, m2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_18_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_225!(__inl_cheb_sweep_32_18_mg_vel_c6, area2, b_v, c2v2, gx2, gy2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_226!(__inl_cheb_sweep_32_19_mg_vel_c6, f2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_17_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_227!(__inl_cheb_sweep_32_17_mg_vel_c6, lv2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_228!(__inl_cheb_sweep_32_19_mg_vel_c6, dg2, e2, r2, theta_cheb_sweep_c32_mg_vel_c6, u2)
                for j_cheb_sweep_c32_mg_vel_c6 = 2:cdeg
                    rho1_cheb_sweep_c32_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c32_mg_vel_c6 - rho_cheb_sweep_c32_mg_vel_c6)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_229!(__inl_cheb_sweep_32_19_mg_vel_c6, a_v, m2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_18_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_230!(__inl_cheb_sweep_32_18_mg_vel_c6, area2, b_v, c2v2, gx2, gy2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_231!(__inl_cheb_sweep_32_19_mg_vel_c6, f2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_17_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_232!(__inl_cheb_sweep_32_17_mg_vel_c6, lv2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_233!(__inl_cheb_sweep_32_19_mg_vel_c6, delta_cheb_sweep_c32_mg_vel_c6, dg2, e2, r2, rho1_cheb_sweep_c32_mg_vel_c6, rho_cheb_sweep_c32_mg_vel_c6, u2)
                    rho_cheb_sweep_c32_mg_vel_c6 = rho1_cheb_sweep_c32_mg_vel_c6
                end
            end
            __inl_prolong_set_33_3_mg_vel_c6 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_prolong_set_33_3_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_234!(__inl_prolong_set_33_3_mg_vel_c6, e3, par3, u2)
            __inl_zero_at_34_3_mg_vel_c6 = 728
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_34_3_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_235!(__inl_zero_at_34_3_mg_vel_c6, e3, lv3)
            __inl_add_to_35_3_mg_vel_c6 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_add_to_35_3_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_236!(__inl_add_to_35_3_mg_vel_c6, e3, sy)
            for sc7_mg_vel_c6 = 1:nu2
                begin
                    __inl_cheb_sweep_36_17_mg_vel_c6 = 728
                    __inl_cheb_sweep_36_18_mg_vel_c6 = 29056
                    __inl_cheb_sweep_36_19_mg_vel_c6 = 14904
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_36_3_mg_vel_c6 = lmax[4]
                            lmin_cheb_sweep_c36_mg_vel_c6 = __inl_cheb_sweep_36_3_mg_vel_c6 / cratio
                            theta_cheb_sweep_c36_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_36_3_mg_vel_c6 + lmin_cheb_sweep_c36_mg_vel_c6)
                            delta_cheb_sweep_c36_mg_vel_c6 = 0.5 * (__inl_cheb_sweep_36_3_mg_vel_c6 - lmin_cheb_sweep_c36_mg_vel_c6)
                            sig_cheb_sweep_c36_mg_vel_c6 = theta_cheb_sweep_c36_mg_vel_c6 / delta_cheb_sweep_c36_mg_vel_c6
                            rho_cheb_sweep_c36_mg_vel_c6 = 1.0 / sig_cheb_sweep_c36_mg_vel_c6
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_237!(__inl_cheb_sweep_36_19_mg_vel_c6, a_v, m3, r3, sy)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_18_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_238!(__inl_cheb_sweep_36_18_mg_vel_c6, area3, b_v, c2v3, gx3, gy3, r3, sy)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_239!(__inl_cheb_sweep_36_19_mg_vel_c6, fy, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_17_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_240!(__inl_cheb_sweep_36_17_mg_vel_c6, lv3, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_241!(__inl_cheb_sweep_36_19_mg_vel_c6, dg3, e3, r3, sy, theta_cheb_sweep_c36_mg_vel_c6)
                for j_cheb_sweep_c36_mg_vel_c6 = 2:cdeg
                    rho1_cheb_sweep_c36_mg_vel_c6 = 1.0 / (2.0sig_cheb_sweep_c36_mg_vel_c6 - rho_cheb_sweep_c36_mg_vel_c6)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_242!(__inl_cheb_sweep_36_19_mg_vel_c6, a_v, m3, r3, sy)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_18_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_243!(__inl_cheb_sweep_36_18_mg_vel_c6, area3, b_v, c2v3, gx3, gy3, r3, sy)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_244!(__inl_cheb_sweep_36_19_mg_vel_c6, fy, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_17_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_245!(__inl_cheb_sweep_36_17_mg_vel_c6, lv3, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_246!(__inl_cheb_sweep_36_19_mg_vel_c6, delta_cheb_sweep_c36_mg_vel_c6, dg3, e3, r3, rho1_cheb_sweep_c36_mg_vel_c6, rho_cheb_sweep_c36_mg_vel_c6, sy)
                    rho_cheb_sweep_c36_mg_vel_c6 = rho1_cheb_sweep_c36_mg_vel_c6
                end
            end
            __inl_residual_set_37_11_mg_vel_c6 = 728
            __inl_residual_set_37_12_mg_vel_c6 = 29056
            __inl_residual_set_37_13_mg_vel_c6 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_37_13_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_247!(__inl_residual_set_37_13_mg_vel_c6, a_v, m3, r3, sy)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_37_12_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_248!(__inl_residual_set_37_12_mg_vel_c6, area3, b_v, c2v3, gx3, gy3, r3, sy)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_37_13_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_249!(__inl_residual_set_37_13_mg_vel_c6, fy, r3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_37_11_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_250!(__inl_residual_set_37_11_mg_vel_c6, lv3, r3)
            begin
                __inl_sqnorm_set_38_2_mg_vel_c6 = 14904
                @cuda threads = 1 blocks = 1 cuda_glue_root_step_10!(rnv)
            end
            if div(__inl_sqnorm_set_38_2_mg_vel_c6 - 1, 1) + 1 < 32768
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_sqnorm_set_38_2_mg_vel_c6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_251!(__inl_sqnorm_set_38_2_mg_vel_c6, r3, rnv)
            else
                @cuda threads = nthread_per_block blocks = min(max(1, Base.cld(div(__inl_sqnorm_set_38_2_mg_vel_c6 - 1, 1) + 1, nthread_per_block)), 1024) cuda_kernel_root_step_252!(__inl_sqnorm_set_38_2_mg_vel_c6, r3, rnv)
            end
            begin
                CUDA.@allowscalar begin
                        rn_mg_vel_c6 = rnv[1]
                    end
                @cuda threads = 1 blocks = 1 cuda_glue_root_step_11!(nity)
            end
        end
    end
    __inl_div_apply_7_7 = 29056
    __inl_div_apply_7_8 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_div_apply_7_8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_253!(__inl_div_apply_7_8, dv)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_div_apply_7_7 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_254!(__inl_div_apply_7_7, area3, c2v3, dv, gx3, gy3, sx, sy)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(14904 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_255!(bd0, dt, dv, fp, phi)
    __inl_mg_prs_8_1 = 0.0
    __inl_mg_prs_8_2 = 1.0
    __inl_diag_set_1_5_mg_prs_c8 = 274
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_1_5_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_256!(__inl_diag_set_1_5_mg_prs_c8, __inl_mg_prs_8_1, __inl_mg_prs_8_2, dg0, kd0, m0)
    __inl_diag_set_2_5_mg_prs_c8 = 1002
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_2_5_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_257!(__inl_diag_set_2_5_mg_prs_c8, __inl_mg_prs_8_1, __inl_mg_prs_8_2, dg1, kd1, m1)
    __inl_diag_set_3_5_mg_prs_c8 = 3820
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_3_5_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_258!(__inl_diag_set_3_5_mg_prs_c8, __inl_mg_prs_8_1, __inl_mg_prs_8_2, dg2, kd2, m2)
    __inl_diag_set_4_5_mg_prs_c8 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_4_5_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_259!(__inl_diag_set_4_5_mg_prs_c8, __inl_mg_prs_8_1, __inl_mg_prs_8_2, dg3, kd3, m3)
    __inl_zero_at_5_3_mg_prs_c8 = 24
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_5_3_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_260!(__inl_zero_at_5_3_mg_prs_c8, fp, lp3)
    begin
        __inl_sqnorm_set_6_2_mg_prs_c8 = 14904
        @cuda threads = 1 blocks = 1 cuda_glue_root_step_12!(rnv)
    end
    if div(__inl_sqnorm_set_6_2_mg_prs_c8 - 1, 1) + 1 < 32768
        @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_sqnorm_set_6_2_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_261!(__inl_sqnorm_set_6_2_mg_prs_c8, fp, rnv)
    else
        @cuda threads = nthread_per_block blocks = min(max(1, Base.cld(div(__inl_sqnorm_set_6_2_mg_prs_c8 - 1, 1) + 1, nthread_per_block)), 1024) cuda_kernel_root_step_262!(__inl_sqnorm_set_6_2_mg_prs_c8, fp, rnv)
    end
    begin
        __inl_residual_set_7_11_mg_prs_c8 = 24
        __inl_residual_set_7_12_mg_prs_c8 = 29056
        __inl_residual_set_7_13_mg_prs_c8 = 14904
        CUDA.@allowscalar begin
                tolsq_mg_prs_c8 = rtol * rtol * rnv[1] + atol * atol
            end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_7_13_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_263!(__inl_mg_prs_8_1, __inl_residual_set_7_13_mg_prs_c8, m3, phi, r3)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_7_12_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_264!(__inl_mg_prs_8_2, __inl_residual_set_7_12_mg_prs_c8, area3, c2v3, gx3, gy3, phi, r3)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_7_13_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_265!(__inl_residual_set_7_13_mg_prs_c8, fp, r3)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_7_11_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_266!(__inl_residual_set_7_11_mg_prs_c8, lp3, r3)
    begin
        __inl_sqnorm_set_8_2_mg_prs_c8 = 14904
        @cuda threads = 1 blocks = 1 cuda_glue_root_step_13!(rnv)
    end
    if div(__inl_sqnorm_set_8_2_mg_prs_c8 - 1, 1) + 1 < 32768
        @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_sqnorm_set_8_2_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_267!(__inl_sqnorm_set_8_2_mg_prs_c8, r3, rnv)
    else
        @cuda threads = nthread_per_block blocks = min(max(1, Base.cld(div(__inl_sqnorm_set_8_2_mg_prs_c8 - 1, 1) + 1, nthread_per_block)), 1024) cuda_kernel_root_step_268!(__inl_sqnorm_set_8_2_mg_prs_c8, r3, rnv)
    end
    begin
        CUDA.@allowscalar begin
                rn_mg_prs_c8 = rnv[1]
            end
        @cuda threads = 1 blocks = 1 cuda_glue_root_step_14!(nitp)
    end
    for kk_mg_prs_c8 = 1:maxit
        if rn_mg_prs_c8 > tolsq_mg_prs_c8
            for sa1_mg_prs_c8 = 1:nu1
                begin
                    __inl_cheb_sweep_9_17_mg_prs_c8 = 24
                    __inl_cheb_sweep_9_18_mg_prs_c8 = 29056
                    __inl_cheb_sweep_9_19_mg_prs_c8 = 14904
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_9_3_mg_prs_c8 = lmax[4]
                            lmin_cheb_sweep_c9_mg_prs_c8 = __inl_cheb_sweep_9_3_mg_prs_c8 / cratio
                            theta_cheb_sweep_c9_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_9_3_mg_prs_c8 + lmin_cheb_sweep_c9_mg_prs_c8)
                            delta_cheb_sweep_c9_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_9_3_mg_prs_c8 - lmin_cheb_sweep_c9_mg_prs_c8)
                            sig_cheb_sweep_c9_mg_prs_c8 = theta_cheb_sweep_c9_mg_prs_c8 / delta_cheb_sweep_c9_mg_prs_c8
                            rho_cheb_sweep_c9_mg_prs_c8 = 1.0 / sig_cheb_sweep_c9_mg_prs_c8
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_269!(__inl_cheb_sweep_9_19_mg_prs_c8, __inl_mg_prs_8_1, m3, phi, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_18_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_270!(__inl_cheb_sweep_9_18_mg_prs_c8, __inl_mg_prs_8_2, area3, c2v3, gx3, gy3, phi, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_271!(__inl_cheb_sweep_9_19_mg_prs_c8, fp, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_17_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_272!(__inl_cheb_sweep_9_17_mg_prs_c8, lp3, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_273!(__inl_cheb_sweep_9_19_mg_prs_c8, dg3, e3, phi, r3, theta_cheb_sweep_c9_mg_prs_c8)
                for j_cheb_sweep_c9_mg_prs_c8 = 2:cdeg
                    rho1_cheb_sweep_c9_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c9_mg_prs_c8 - rho_cheb_sweep_c9_mg_prs_c8)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_274!(__inl_cheb_sweep_9_19_mg_prs_c8, __inl_mg_prs_8_1, m3, phi, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_18_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_275!(__inl_cheb_sweep_9_18_mg_prs_c8, __inl_mg_prs_8_2, area3, c2v3, gx3, gy3, phi, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_276!(__inl_cheb_sweep_9_19_mg_prs_c8, fp, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_17_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_277!(__inl_cheb_sweep_9_17_mg_prs_c8, lp3, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_278!(__inl_cheb_sweep_9_19_mg_prs_c8, delta_cheb_sweep_c9_mg_prs_c8, dg3, e3, phi, r3, rho1_cheb_sweep_c9_mg_prs_c8, rho_cheb_sweep_c9_mg_prs_c8)
                    rho_cheb_sweep_c9_mg_prs_c8 = rho1_cheb_sweep_c9_mg_prs_c8
                end
            end
            __inl_residual_set_10_11_mg_prs_c8 = 24
            __inl_residual_set_10_12_mg_prs_c8 = 29056
            __inl_residual_set_10_13_mg_prs_c8 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_10_13_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_279!(__inl_mg_prs_8_1, __inl_residual_set_10_13_mg_prs_c8, m3, phi, r3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_10_12_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_280!(__inl_mg_prs_8_2, __inl_residual_set_10_12_mg_prs_c8, area3, c2v3, gx3, gy3, phi, r3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_10_13_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_281!(__inl_residual_set_10_13_mg_prs_c8, fp, r3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_10_11_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_282!(__inl_residual_set_10_11_mg_prs_c8, lp3, r3)
            __inl_restrict_to_11_3_mg_prs_c8 = 14904
            __inl_restrict_to_11_4_mg_prs_c8 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_11_4_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_283!(__inl_restrict_to_11_4_mg_prs_c8, f2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_11_3_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_284!(__inl_restrict_to_11_3_mg_prs_c8, f2, par3, r3)
            __inl_zero_at_12_3_mg_prs_c8 = 12
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_12_3_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_285!(__inl_zero_at_12_3_mg_prs_c8, f2, lp2)
            __inl_fill_zero_13_2_mg_prs_c8 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_fill_zero_13_2_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_286!(__inl_fill_zero_13_2_mg_prs_c8, u2)
            for sa2_mg_prs_c8 = 1:nu1
                begin
                    __inl_cheb_sweep_14_17_mg_prs_c8 = 12
                    __inl_cheb_sweep_14_18_mg_prs_c8 = 7264
                    __inl_cheb_sweep_14_19_mg_prs_c8 = 3820
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_14_3_mg_prs_c8 = lmax[3]
                            lmin_cheb_sweep_c14_mg_prs_c8 = __inl_cheb_sweep_14_3_mg_prs_c8 / cratio
                            theta_cheb_sweep_c14_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_14_3_mg_prs_c8 + lmin_cheb_sweep_c14_mg_prs_c8)
                            delta_cheb_sweep_c14_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_14_3_mg_prs_c8 - lmin_cheb_sweep_c14_mg_prs_c8)
                            sig_cheb_sweep_c14_mg_prs_c8 = theta_cheb_sweep_c14_mg_prs_c8 / delta_cheb_sweep_c14_mg_prs_c8
                            rho_cheb_sweep_c14_mg_prs_c8 = 1.0 / sig_cheb_sweep_c14_mg_prs_c8
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_287!(__inl_cheb_sweep_14_19_mg_prs_c8, __inl_mg_prs_8_1, m2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_18_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_288!(__inl_cheb_sweep_14_18_mg_prs_c8, __inl_mg_prs_8_2, area2, c2v2, gx2, gy2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_289!(__inl_cheb_sweep_14_19_mg_prs_c8, f2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_17_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_290!(__inl_cheb_sweep_14_17_mg_prs_c8, lp2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_291!(__inl_cheb_sweep_14_19_mg_prs_c8, dg2, e2, r2, theta_cheb_sweep_c14_mg_prs_c8, u2)
                for j_cheb_sweep_c14_mg_prs_c8 = 2:cdeg
                    rho1_cheb_sweep_c14_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c14_mg_prs_c8 - rho_cheb_sweep_c14_mg_prs_c8)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_292!(__inl_cheb_sweep_14_19_mg_prs_c8, __inl_mg_prs_8_1, m2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_18_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_293!(__inl_cheb_sweep_14_18_mg_prs_c8, __inl_mg_prs_8_2, area2, c2v2, gx2, gy2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_294!(__inl_cheb_sweep_14_19_mg_prs_c8, f2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_17_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_295!(__inl_cheb_sweep_14_17_mg_prs_c8, lp2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_296!(__inl_cheb_sweep_14_19_mg_prs_c8, delta_cheb_sweep_c14_mg_prs_c8, dg2, e2, r2, rho1_cheb_sweep_c14_mg_prs_c8, rho_cheb_sweep_c14_mg_prs_c8, u2)
                    rho_cheb_sweep_c14_mg_prs_c8 = rho1_cheb_sweep_c14_mg_prs_c8
                end
            end
            __inl_residual_set_15_11_mg_prs_c8 = 12
            __inl_residual_set_15_12_mg_prs_c8 = 7264
            __inl_residual_set_15_13_mg_prs_c8 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_15_13_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_297!(__inl_mg_prs_8_1, __inl_residual_set_15_13_mg_prs_c8, m2, r2, u2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_15_12_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_298!(__inl_mg_prs_8_2, __inl_residual_set_15_12_mg_prs_c8, area2, c2v2, gx2, gy2, r2, u2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_15_13_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_299!(__inl_residual_set_15_13_mg_prs_c8, f2, r2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_15_11_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_300!(__inl_residual_set_15_11_mg_prs_c8, lp2, r2)
            __inl_restrict_to_16_3_mg_prs_c8 = 3820
            __inl_restrict_to_16_4_mg_prs_c8 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_16_4_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_301!(__inl_restrict_to_16_4_mg_prs_c8, f1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_16_3_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_302!(__inl_restrict_to_16_3_mg_prs_c8, f1, par2, r2)
            __inl_zero_at_17_3_mg_prs_c8 = 6
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_17_3_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_303!(__inl_zero_at_17_3_mg_prs_c8, f1, lp1)
            __inl_fill_zero_18_2_mg_prs_c8 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_fill_zero_18_2_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_304!(__inl_fill_zero_18_2_mg_prs_c8, u1)
            for sa3_mg_prs_c8 = 1:nu1
                begin
                    __inl_cheb_sweep_19_17_mg_prs_c8 = 6
                    __inl_cheb_sweep_19_18_mg_prs_c8 = 1816
                    __inl_cheb_sweep_19_19_mg_prs_c8 = 1002
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_19_3_mg_prs_c8 = lmax[2]
                            lmin_cheb_sweep_c19_mg_prs_c8 = __inl_cheb_sweep_19_3_mg_prs_c8 / cratio
                            theta_cheb_sweep_c19_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_19_3_mg_prs_c8 + lmin_cheb_sweep_c19_mg_prs_c8)
                            delta_cheb_sweep_c19_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_19_3_mg_prs_c8 - lmin_cheb_sweep_c19_mg_prs_c8)
                            sig_cheb_sweep_c19_mg_prs_c8 = theta_cheb_sweep_c19_mg_prs_c8 / delta_cheb_sweep_c19_mg_prs_c8
                            rho_cheb_sweep_c19_mg_prs_c8 = 1.0 / sig_cheb_sweep_c19_mg_prs_c8
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_305!(__inl_cheb_sweep_19_19_mg_prs_c8, __inl_mg_prs_8_1, m1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_18_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_306!(__inl_cheb_sweep_19_18_mg_prs_c8, __inl_mg_prs_8_2, area1, c2v1, gx1, gy1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_307!(__inl_cheb_sweep_19_19_mg_prs_c8, f1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_17_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_308!(__inl_cheb_sweep_19_17_mg_prs_c8, lp1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_309!(__inl_cheb_sweep_19_19_mg_prs_c8, dg1, e1, r1, theta_cheb_sweep_c19_mg_prs_c8, u1)
                for j_cheb_sweep_c19_mg_prs_c8 = 2:cdeg
                    rho1_cheb_sweep_c19_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c19_mg_prs_c8 - rho_cheb_sweep_c19_mg_prs_c8)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_310!(__inl_cheb_sweep_19_19_mg_prs_c8, __inl_mg_prs_8_1, m1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_18_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_311!(__inl_cheb_sweep_19_18_mg_prs_c8, __inl_mg_prs_8_2, area1, c2v1, gx1, gy1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_312!(__inl_cheb_sweep_19_19_mg_prs_c8, f1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_17_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_313!(__inl_cheb_sweep_19_17_mg_prs_c8, lp1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_314!(__inl_cheb_sweep_19_19_mg_prs_c8, delta_cheb_sweep_c19_mg_prs_c8, dg1, e1, r1, rho1_cheb_sweep_c19_mg_prs_c8, rho_cheb_sweep_c19_mg_prs_c8, u1)
                    rho_cheb_sweep_c19_mg_prs_c8 = rho1_cheb_sweep_c19_mg_prs_c8
                end
            end
            __inl_residual_set_20_11_mg_prs_c8 = 6
            __inl_residual_set_20_12_mg_prs_c8 = 1816
            __inl_residual_set_20_13_mg_prs_c8 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_20_13_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_315!(__inl_mg_prs_8_1, __inl_residual_set_20_13_mg_prs_c8, m1, r1, u1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_20_12_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_316!(__inl_mg_prs_8_2, __inl_residual_set_20_12_mg_prs_c8, area1, c2v1, gx1, gy1, r1, u1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_20_13_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_317!(__inl_residual_set_20_13_mg_prs_c8, f1, r1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_20_11_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_318!(__inl_residual_set_20_11_mg_prs_c8, lp1, r1)
            __inl_restrict_to_21_3_mg_prs_c8 = 1002
            __inl_restrict_to_21_4_mg_prs_c8 = 274
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_21_4_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_319!(__inl_restrict_to_21_4_mg_prs_c8, f0)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_21_3_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_320!(__inl_restrict_to_21_3_mg_prs_c8, f0, par1, r1)
            __inl_zero_at_22_3_mg_prs_c8 = 3
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_22_3_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_321!(__inl_zero_at_22_3_mg_prs_c8, f0, lp0)
            __inl_fill_zero_23_2_mg_prs_c8 = 274
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_fill_zero_23_2_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_322!(__inl_fill_zero_23_2_mg_prs_c8, u0)
            for sb4_mg_prs_c8 = 1:ncs
                begin
                    __inl_cheb_sweep_24_17_mg_prs_c8 = 3
                    __inl_cheb_sweep_24_18_mg_prs_c8 = 454
                    __inl_cheb_sweep_24_19_mg_prs_c8 = 274
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_24_3_mg_prs_c8 = lmax[1]
                            lmin_cheb_sweep_c24_mg_prs_c8 = __inl_cheb_sweep_24_3_mg_prs_c8 / cratio0
                            theta_cheb_sweep_c24_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_24_3_mg_prs_c8 + lmin_cheb_sweep_c24_mg_prs_c8)
                            delta_cheb_sweep_c24_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_24_3_mg_prs_c8 - lmin_cheb_sweep_c24_mg_prs_c8)
                            sig_cheb_sweep_c24_mg_prs_c8 = theta_cheb_sweep_c24_mg_prs_c8 / delta_cheb_sweep_c24_mg_prs_c8
                            rho_cheb_sweep_c24_mg_prs_c8 = 1.0 / sig_cheb_sweep_c24_mg_prs_c8
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_323!(__inl_cheb_sweep_24_19_mg_prs_c8, __inl_mg_prs_8_1, m0, r0, u0)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_18_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_324!(__inl_cheb_sweep_24_18_mg_prs_c8, __inl_mg_prs_8_2, area0, c2v0, gx0, gy0, r0, u0)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_325!(__inl_cheb_sweep_24_19_mg_prs_c8, f0, r0)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_17_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_326!(__inl_cheb_sweep_24_17_mg_prs_c8, lp0, r0)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_327!(__inl_cheb_sweep_24_19_mg_prs_c8, dg0, e0, r0, theta_cheb_sweep_c24_mg_prs_c8, u0)
                for j_cheb_sweep_c24_mg_prs_c8 = 2:cdeg0
                    rho1_cheb_sweep_c24_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c24_mg_prs_c8 - rho_cheb_sweep_c24_mg_prs_c8)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_328!(__inl_cheb_sweep_24_19_mg_prs_c8, __inl_mg_prs_8_1, m0, r0, u0)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_18_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_329!(__inl_cheb_sweep_24_18_mg_prs_c8, __inl_mg_prs_8_2, area0, c2v0, gx0, gy0, r0, u0)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_330!(__inl_cheb_sweep_24_19_mg_prs_c8, f0, r0)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_17_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_331!(__inl_cheb_sweep_24_17_mg_prs_c8, lp0, r0)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_24_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_332!(__inl_cheb_sweep_24_19_mg_prs_c8, delta_cheb_sweep_c24_mg_prs_c8, dg0, e0, r0, rho1_cheb_sweep_c24_mg_prs_c8, rho_cheb_sweep_c24_mg_prs_c8, u0)
                    rho_cheb_sweep_c24_mg_prs_c8 = rho1_cheb_sweep_c24_mg_prs_c8
                end
            end
            __inl_prolong_set_25_3_mg_prs_c8 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_prolong_set_25_3_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_333!(__inl_prolong_set_25_3_mg_prs_c8, e1, par1, u0)
            __inl_zero_at_26_3_mg_prs_c8 = 6
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_26_3_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_334!(__inl_zero_at_26_3_mg_prs_c8, e1, lp1)
            __inl_add_to_27_3_mg_prs_c8 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_add_to_27_3_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_335!(__inl_add_to_27_3_mg_prs_c8, e1, u1)
            for sc5_mg_prs_c8 = 1:nu2
                begin
                    __inl_cheb_sweep_28_17_mg_prs_c8 = 6
                    __inl_cheb_sweep_28_18_mg_prs_c8 = 1816
                    __inl_cheb_sweep_28_19_mg_prs_c8 = 1002
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_28_3_mg_prs_c8 = lmax[2]
                            lmin_cheb_sweep_c28_mg_prs_c8 = __inl_cheb_sweep_28_3_mg_prs_c8 / cratio
                            theta_cheb_sweep_c28_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_28_3_mg_prs_c8 + lmin_cheb_sweep_c28_mg_prs_c8)
                            delta_cheb_sweep_c28_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_28_3_mg_prs_c8 - lmin_cheb_sweep_c28_mg_prs_c8)
                            sig_cheb_sweep_c28_mg_prs_c8 = theta_cheb_sweep_c28_mg_prs_c8 / delta_cheb_sweep_c28_mg_prs_c8
                            rho_cheb_sweep_c28_mg_prs_c8 = 1.0 / sig_cheb_sweep_c28_mg_prs_c8
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_336!(__inl_cheb_sweep_28_19_mg_prs_c8, __inl_mg_prs_8_1, m1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_18_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_337!(__inl_cheb_sweep_28_18_mg_prs_c8, __inl_mg_prs_8_2, area1, c2v1, gx1, gy1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_338!(__inl_cheb_sweep_28_19_mg_prs_c8, f1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_17_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_339!(__inl_cheb_sweep_28_17_mg_prs_c8, lp1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_340!(__inl_cheb_sweep_28_19_mg_prs_c8, dg1, e1, r1, theta_cheb_sweep_c28_mg_prs_c8, u1)
                for j_cheb_sweep_c28_mg_prs_c8 = 2:cdeg
                    rho1_cheb_sweep_c28_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c28_mg_prs_c8 - rho_cheb_sweep_c28_mg_prs_c8)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_341!(__inl_cheb_sweep_28_19_mg_prs_c8, __inl_mg_prs_8_1, m1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_18_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_342!(__inl_cheb_sweep_28_18_mg_prs_c8, __inl_mg_prs_8_2, area1, c2v1, gx1, gy1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_343!(__inl_cheb_sweep_28_19_mg_prs_c8, f1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_17_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_344!(__inl_cheb_sweep_28_17_mg_prs_c8, lp1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_345!(__inl_cheb_sweep_28_19_mg_prs_c8, delta_cheb_sweep_c28_mg_prs_c8, dg1, e1, r1, rho1_cheb_sweep_c28_mg_prs_c8, rho_cheb_sweep_c28_mg_prs_c8, u1)
                    rho_cheb_sweep_c28_mg_prs_c8 = rho1_cheb_sweep_c28_mg_prs_c8
                end
            end
            __inl_prolong_set_29_3_mg_prs_c8 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_prolong_set_29_3_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_346!(__inl_prolong_set_29_3_mg_prs_c8, e2, par2, u1)
            __inl_zero_at_30_3_mg_prs_c8 = 12
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_30_3_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_347!(__inl_zero_at_30_3_mg_prs_c8, e2, lp2)
            __inl_add_to_31_3_mg_prs_c8 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_add_to_31_3_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_348!(__inl_add_to_31_3_mg_prs_c8, e2, u2)
            for sc6_mg_prs_c8 = 1:nu2
                begin
                    __inl_cheb_sweep_32_17_mg_prs_c8 = 12
                    __inl_cheb_sweep_32_18_mg_prs_c8 = 7264
                    __inl_cheb_sweep_32_19_mg_prs_c8 = 3820
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_32_3_mg_prs_c8 = lmax[3]
                            lmin_cheb_sweep_c32_mg_prs_c8 = __inl_cheb_sweep_32_3_mg_prs_c8 / cratio
                            theta_cheb_sweep_c32_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_32_3_mg_prs_c8 + lmin_cheb_sweep_c32_mg_prs_c8)
                            delta_cheb_sweep_c32_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_32_3_mg_prs_c8 - lmin_cheb_sweep_c32_mg_prs_c8)
                            sig_cheb_sweep_c32_mg_prs_c8 = theta_cheb_sweep_c32_mg_prs_c8 / delta_cheb_sweep_c32_mg_prs_c8
                            rho_cheb_sweep_c32_mg_prs_c8 = 1.0 / sig_cheb_sweep_c32_mg_prs_c8
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_349!(__inl_cheb_sweep_32_19_mg_prs_c8, __inl_mg_prs_8_1, m2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_18_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_350!(__inl_cheb_sweep_32_18_mg_prs_c8, __inl_mg_prs_8_2, area2, c2v2, gx2, gy2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_351!(__inl_cheb_sweep_32_19_mg_prs_c8, f2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_17_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_352!(__inl_cheb_sweep_32_17_mg_prs_c8, lp2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_353!(__inl_cheb_sweep_32_19_mg_prs_c8, dg2, e2, r2, theta_cheb_sweep_c32_mg_prs_c8, u2)
                for j_cheb_sweep_c32_mg_prs_c8 = 2:cdeg
                    rho1_cheb_sweep_c32_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c32_mg_prs_c8 - rho_cheb_sweep_c32_mg_prs_c8)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_354!(__inl_cheb_sweep_32_19_mg_prs_c8, __inl_mg_prs_8_1, m2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_18_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_355!(__inl_cheb_sweep_32_18_mg_prs_c8, __inl_mg_prs_8_2, area2, c2v2, gx2, gy2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_356!(__inl_cheb_sweep_32_19_mg_prs_c8, f2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_17_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_357!(__inl_cheb_sweep_32_17_mg_prs_c8, lp2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_358!(__inl_cheb_sweep_32_19_mg_prs_c8, delta_cheb_sweep_c32_mg_prs_c8, dg2, e2, r2, rho1_cheb_sweep_c32_mg_prs_c8, rho_cheb_sweep_c32_mg_prs_c8, u2)
                    rho_cheb_sweep_c32_mg_prs_c8 = rho1_cheb_sweep_c32_mg_prs_c8
                end
            end
            __inl_prolong_set_33_3_mg_prs_c8 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_prolong_set_33_3_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_359!(__inl_prolong_set_33_3_mg_prs_c8, e3, par3, u2)
            __inl_zero_at_34_3_mg_prs_c8 = 24
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_zero_at_34_3_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_360!(__inl_zero_at_34_3_mg_prs_c8, e3, lp3)
            __inl_add_to_35_3_mg_prs_c8 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_add_to_35_3_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_361!(__inl_add_to_35_3_mg_prs_c8, e3, phi)
            for sc7_mg_prs_c8 = 1:nu2
                begin
                    __inl_cheb_sweep_36_17_mg_prs_c8 = 24
                    __inl_cheb_sweep_36_18_mg_prs_c8 = 29056
                    __inl_cheb_sweep_36_19_mg_prs_c8 = 14904
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_36_3_mg_prs_c8 = lmax[4]
                            lmin_cheb_sweep_c36_mg_prs_c8 = __inl_cheb_sweep_36_3_mg_prs_c8 / cratio
                            theta_cheb_sweep_c36_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_36_3_mg_prs_c8 + lmin_cheb_sweep_c36_mg_prs_c8)
                            delta_cheb_sweep_c36_mg_prs_c8 = 0.5 * (__inl_cheb_sweep_36_3_mg_prs_c8 - lmin_cheb_sweep_c36_mg_prs_c8)
                            sig_cheb_sweep_c36_mg_prs_c8 = theta_cheb_sweep_c36_mg_prs_c8 / delta_cheb_sweep_c36_mg_prs_c8
                            rho_cheb_sweep_c36_mg_prs_c8 = 1.0 / sig_cheb_sweep_c36_mg_prs_c8
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_362!(__inl_cheb_sweep_36_19_mg_prs_c8, __inl_mg_prs_8_1, m3, phi, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_18_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_363!(__inl_cheb_sweep_36_18_mg_prs_c8, __inl_mg_prs_8_2, area3, c2v3, gx3, gy3, phi, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_364!(__inl_cheb_sweep_36_19_mg_prs_c8, fp, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_17_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_365!(__inl_cheb_sweep_36_17_mg_prs_c8, lp3, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_366!(__inl_cheb_sweep_36_19_mg_prs_c8, dg3, e3, phi, r3, theta_cheb_sweep_c36_mg_prs_c8)
                for j_cheb_sweep_c36_mg_prs_c8 = 2:cdeg
                    rho1_cheb_sweep_c36_mg_prs_c8 = 1.0 / (2.0sig_cheb_sweep_c36_mg_prs_c8 - rho_cheb_sweep_c36_mg_prs_c8)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_367!(__inl_cheb_sweep_36_19_mg_prs_c8, __inl_mg_prs_8_1, m3, phi, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_18_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_368!(__inl_cheb_sweep_36_18_mg_prs_c8, __inl_mg_prs_8_2, area3, c2v3, gx3, gy3, phi, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_369!(__inl_cheb_sweep_36_19_mg_prs_c8, fp, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_17_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_370!(__inl_cheb_sweep_36_17_mg_prs_c8, lp3, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_371!(__inl_cheb_sweep_36_19_mg_prs_c8, delta_cheb_sweep_c36_mg_prs_c8, dg3, e3, phi, r3, rho1_cheb_sweep_c36_mg_prs_c8, rho_cheb_sweep_c36_mg_prs_c8)
                    rho_cheb_sweep_c36_mg_prs_c8 = rho1_cheb_sweep_c36_mg_prs_c8
                end
            end
            __inl_residual_set_37_11_mg_prs_c8 = 24
            __inl_residual_set_37_12_mg_prs_c8 = 29056
            __inl_residual_set_37_13_mg_prs_c8 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_37_13_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_372!(__inl_mg_prs_8_1, __inl_residual_set_37_13_mg_prs_c8, m3, phi, r3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_37_12_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_373!(__inl_mg_prs_8_2, __inl_residual_set_37_12_mg_prs_c8, area3, c2v3, gx3, gy3, phi, r3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_37_13_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_374!(__inl_residual_set_37_13_mg_prs_c8, fp, r3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_37_11_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_375!(__inl_residual_set_37_11_mg_prs_c8, lp3, r3)
            begin
                __inl_sqnorm_set_38_2_mg_prs_c8 = 14904
                @cuda threads = 1 blocks = 1 cuda_glue_root_step_15!(rnv)
            end
            if div(__inl_sqnorm_set_38_2_mg_prs_c8 - 1, 1) + 1 < 32768
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_sqnorm_set_38_2_mg_prs_c8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_376!(__inl_sqnorm_set_38_2_mg_prs_c8, r3, rnv)
            else
                @cuda threads = nthread_per_block blocks = min(max(1, Base.cld(div(__inl_sqnorm_set_38_2_mg_prs_c8 - 1, 1) + 1, nthread_per_block)), 1024) cuda_kernel_root_step_377!(__inl_sqnorm_set_38_2_mg_prs_c8, r3, rnv)
            end
            begin
                CUDA.@allowscalar begin
                        rn_mg_prs_c8 = rnv[1]
                    end
                @cuda threads = 1 blocks = 1 cuda_glue_root_step_16!(nitp)
            end
        end
    end
    __inl_grad_apply_9_6 = 29056
    __inl_grad_apply_9_7 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_grad_apply_9_7 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_378!(__inl_grad_apply_9_7, qx, qy)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_grad_apply_9_6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_379!(__inl_grad_apply_9_6, area3, c2v3, gx3, gy3, phi, qx, qy)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(14904 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_380!(bd0, chi, dt, dv, m3, nu, p, phi, pn, qx, qy, sx, sy, unx, uny)
    __inl_set_at_10_5 = 728
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_set_at_10_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_381!(__inl_set_at_10_5, amp, lv3, unx, vbx)
    __inl_set_at_11_5 = 728
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_set_at_11_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_step_382!(__inl_set_at_11_5, amp, lv3, uny, vby)
    return nothing
end
