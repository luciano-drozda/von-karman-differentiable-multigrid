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

function cuda_kernel_root_pre_1!(ex1, ex2, ux, uxo, uy, uyo, wx, wy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(58864 - 1, 1) + 1
                return nothing
            end
            i1 = 1 + (__tid - 1)
            wx[i1] = ex1 * ux[i1] + ex2 * uxo[i1]
            wy[i1] = ex1 * uy[i1] + ex2 * uyo[i1]
            return nothing
        end
end

function cuda_kernel_root_pre_2!(__inl_conv_apply_1_12, cvx, cvy)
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

function cuda_kernel_root_pre_3!(__inl_conv_apply_1_11, area4, c2v4, cstab, cvx, cvy, epsv, gx4, gy4, ux, uy, wx, wy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_conv_apply_1_11 - 1, 1) + 1
                return nothing
            end
            c_conv_apply_c1 = 1 + (__tid - 1)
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
            __stade_wa_add!(cvx, n1_conv_apply_c1, tx_conv_apply_c1 + sx_conv_apply_c1 * (wcx_conv_apply_c1 * gx4[c_conv_apply_c1, 1] + wcy_conv_apply_c1 * gy4[c_conv_apply_c1, 1]))
            __stade_wa_add!(cvx, n2_conv_apply_c1, tx_conv_apply_c1 + sx_conv_apply_c1 * (wcx_conv_apply_c1 * gx4[c_conv_apply_c1, 2] + wcy_conv_apply_c1 * gy4[c_conv_apply_c1, 2]))
            __stade_wa_add!(cvx, n3_conv_apply_c1, tx_conv_apply_c1 + sx_conv_apply_c1 * (wcx_conv_apply_c1 * gx4[c_conv_apply_c1, 3] + wcy_conv_apply_c1 * gy4[c_conv_apply_c1, 3]))
            __stade_wa_add!(cvy, n1_conv_apply_c1, ty_conv_apply_c1 + sy_conv_apply_c1 * (wcx_conv_apply_c1 * gx4[c_conv_apply_c1, 1] + wcy_conv_apply_c1 * gy4[c_conv_apply_c1, 1]))
            __stade_wa_add!(cvy, n2_conv_apply_c1, ty_conv_apply_c1 + sy_conv_apply_c1 * (wcx_conv_apply_c1 * gx4[c_conv_apply_c1, 2] + wcy_conv_apply_c1 * gy4[c_conv_apply_c1, 2]))
            __stade_wa_add!(cvy, n3_conv_apply_c1, ty_conv_apply_c1 + sy_conv_apply_c1 * (wcx_conv_apply_c1 * gx4[c_conv_apply_c1, 3] + wcy_conv_apply_c1 * gy4[c_conv_apply_c1, 3]))
            return nothing
        end
end

function cuda_kernel_root_pre_4!(__inl_grad_apply_2_7, gpx, gpy)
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

function cuda_kernel_root_pre_5!(__inl_grad_apply_2_6, area4, c2v4, gpx, gpy, gx4, gy4, p)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_grad_apply_2_6 - 1, 1) + 1
                return nothing
            end
            c_grad_apply_c2 = 1 + (__tid - 1)
            n1_grad_apply_c2 = c2v4[c_grad_apply_c2, 1]
            n2_grad_apply_c2 = c2v4[c_grad_apply_c2, 2]
            n3_grad_apply_c2 = c2v4[c_grad_apply_c2, 3]
            w_grad_apply_c2 = area4[c_grad_apply_c2] / 3.0
            px_grad_apply_c2 = gx4[c_grad_apply_c2, 1] * p[n1_grad_apply_c2] + gx4[c_grad_apply_c2, 2] * p[n2_grad_apply_c2] + gx4[c_grad_apply_c2, 3] * p[n3_grad_apply_c2]
            py_grad_apply_c2 = gy4[c_grad_apply_c2, 1] * p[n1_grad_apply_c2] + gy4[c_grad_apply_c2, 2] * p[n2_grad_apply_c2] + gy4[c_grad_apply_c2, 3] * p[n3_grad_apply_c2]
            __stade_wa_add!(gpx, n1_grad_apply_c2, w_grad_apply_c2 * px_grad_apply_c2)
            __stade_wa_add!(gpx, n2_grad_apply_c2, w_grad_apply_c2 * px_grad_apply_c2)
            __stade_wa_add!(gpx, n3_grad_apply_c2, w_grad_apply_c2 * px_grad_apply_c2)
            __stade_wa_add!(gpy, n1_grad_apply_c2, w_grad_apply_c2 * py_grad_apply_c2)
            __stade_wa_add!(gpy, n2_grad_apply_c2, w_grad_apply_c2 * py_grad_apply_c2)
            __stade_wa_add!(gpy, n3_grad_apply_c2, w_grad_apply_c2 * py_grad_apply_c2)
            return nothing
        end
end

function cuda_kernel_root_pre_6!(bd1, bd2, cvx, cvy, dt, fx, fy, gpx, gpy, m4, sx, sy, ux, uxo, uy, uyo)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(58864 - 1, 1) + 1
                return nothing
            end
            i2 = 1 + (__tid - 1)
            fx[i2] = ((m4[i2] / dt) * (bd1 * ux[i2] + bd2 * uxo[i2]) - cvx[i2]) - gpx[i2]
            fy[i2] = ((m4[i2] / dt) * (bd1 * uy[i2] + bd2 * uyo[i2]) - cvy[i2]) - gpy[i2]
            sx[i2] = ux[i2]
            sy[i2] = uy[i2]
            return nothing
        end
end

function cuda_kernel_root_pre_7!(__inl_set_at_3_5, amp, lv4, sx, vbx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_set_at_3_5 - 1, 1) + 1
                return nothing
            end
            k_set_at_c3 = 1 + (__tid - 1)
            v_set_at_c3 = lv4[k_set_at_c3]
            sx[v_set_at_c3] = amp * vbx[k_set_at_c3]
            return nothing
        end
end

function cuda_kernel_root_pre_8!(__inl_set_at_4_5, amp, lv4, sy, vby)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_set_at_4_5 - 1, 1) + 1
                return nothing
            end
            k_set_at_c4 = 1 + (__tid - 1)
            v_set_at_c4 = lv4[k_set_at_c4]
            sy[v_set_at_c4] = amp * vby[k_set_at_c4]
            return nothing
        end
end

function cuda_glue_root_pre_1!(prm)
    @inbounds begin
            return nothing
        end
end

function cuda_glue_root_pre_2!(prm)
    @inbounds begin
            return nothing
        end
end

function cuda_glue_root_pre_3!(prm)
    @inbounds begin
            return nothing
        end
end

function root_pre_cuda(prm, c2v4, area4, gx4, gy4, m4, lv4, vbx, vby, ux, uy, p, uxo, uyo, fx, fy, sx, sy, wx, wy, cvx, cvy, gpx, gpy)
    nthread_per_block = 256
    begin
        @cuda threads = 1 blocks = 1 cuda_glue_root_pre_1!(prm)
        CUDA.@allowscalar begin
                dt = prm[2]
            end
        @cuda threads = 1 blocks = 1 cuda_glue_root_pre_2!(prm)
        CUDA.@allowscalar begin
                bd1 = prm[4]
                bd2 = prm[5]
                ex1 = prm[6]
                ex2 = prm[7]
                amp = prm[8]
            end
        @cuda threads = 1 blocks = 1 cuda_glue_root_pre_3!(prm)
        CUDA.@allowscalar begin
                cstab = prm[10]
                epsv = prm[11]
            end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(58864 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_1!(ex1, ex2, ux, uxo, uy, uyo, wx, wy)
    __inl_conv_apply_1_11 = 116224
    __inl_conv_apply_1_12 = 58864
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_conv_apply_1_12 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_2!(__inl_conv_apply_1_12, cvx, cvy)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_conv_apply_1_11 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_3!(__inl_conv_apply_1_11, area4, c2v4, cstab, cvx, cvy, epsv, gx4, gy4, ux, uy, wx, wy)
    __inl_grad_apply_2_6 = 116224
    __inl_grad_apply_2_7 = 58864
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_grad_apply_2_7 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_4!(__inl_grad_apply_2_7, gpx, gpy)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_grad_apply_2_6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_5!(__inl_grad_apply_2_6, area4, c2v4, gpx, gpy, gx4, gy4, p)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(58864 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_6!(bd1, bd2, cvx, cvy, dt, fx, fy, gpx, gpy, m4, sx, sy, ux, uxo, uy, uyo)
    __inl_set_at_3_5 = 1456
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_set_at_3_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_7!(__inl_set_at_3_5, amp, lv4, sx, vbx)
    __inl_set_at_4_5 = 1456
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_set_at_4_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_8!(__inl_set_at_4_5, amp, lv4, sy, vby)
    return nothing
end
