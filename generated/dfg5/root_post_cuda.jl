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

function cuda_kernel_root_post_1!(__inl_grad_apply_1_7, qx, qy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_grad_apply_1_7 - 1, 1) + 1
                return nothing
            end
            i_grad_apply_c1 = 1 + (__tid - 1)
            qx[i_grad_apply_c1] = 0.0
            qy[i_grad_apply_c1] = 0.0
            return nothing
        end
end

function cuda_kernel_root_post_2!(__inl_grad_apply_1_6, area4, c2v4, gx4, gy4, phi, qx, qy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_grad_apply_1_6 - 1, 1) + 1
                return nothing
            end
            c_grad_apply_c1 = 1 + (__tid - 1)
            n1_grad_apply_c1 = c2v4[c_grad_apply_c1, 1]
            n2_grad_apply_c1 = c2v4[c_grad_apply_c1, 2]
            n3_grad_apply_c1 = c2v4[c_grad_apply_c1, 3]
            w_grad_apply_c1 = area4[c_grad_apply_c1] / 3.0
            px_grad_apply_c1 = gx4[c_grad_apply_c1, 1] * phi[n1_grad_apply_c1] + gx4[c_grad_apply_c1, 2] * phi[n2_grad_apply_c1] + gx4[c_grad_apply_c1, 3] * phi[n3_grad_apply_c1]
            py_grad_apply_c1 = gy4[c_grad_apply_c1, 1] * phi[n1_grad_apply_c1] + gy4[c_grad_apply_c1, 2] * phi[n2_grad_apply_c1] + gy4[c_grad_apply_c1, 3] * phi[n3_grad_apply_c1]
            __stade_wa_add!(qx, n1_grad_apply_c1, w_grad_apply_c1 * px_grad_apply_c1)
            __stade_wa_add!(qx, n2_grad_apply_c1, w_grad_apply_c1 * px_grad_apply_c1)
            __stade_wa_add!(qx, n3_grad_apply_c1, w_grad_apply_c1 * px_grad_apply_c1)
            __stade_wa_add!(qy, n1_grad_apply_c1, w_grad_apply_c1 * py_grad_apply_c1)
            __stade_wa_add!(qy, n2_grad_apply_c1, w_grad_apply_c1 * py_grad_apply_c1)
            __stade_wa_add!(qy, n3_grad_apply_c1, w_grad_apply_c1 * py_grad_apply_c1)
            return nothing
        end
end

function cuda_kernel_root_post_3!(bd0, chi, dt, dv, m4, nu, p, phi, pn, qx, qy, sx, sy, unx, uny)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(58864 - 1, 1) + 1
                return nothing
            end
            i4 = 1 + (__tid - 1)
            unx[i4] = sx[i4] - ((dt / bd0) * qx[i4]) / m4[i4]
            uny[i4] = sy[i4] - ((dt / bd0) * qy[i4]) / m4[i4]
            pn[i4] = (p[i4] + phi[i4]) - (chi * nu * dv[i4]) / m4[i4]
            return nothing
        end
end

function cuda_kernel_root_post_4!(__inl_set_at_2_5, amp, lv4, unx, vbx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_set_at_2_5 - 1, 1) + 1
                return nothing
            end
            k_set_at_c2 = 1 + (__tid - 1)
            v_set_at_c2 = lv4[k_set_at_c2]
            unx[v_set_at_c2] = amp * vbx[k_set_at_c2]
            return nothing
        end
end

function cuda_kernel_root_post_5!(__inl_set_at_3_5, amp, lv4, uny, vby)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_set_at_3_5 - 1, 1) + 1
                return nothing
            end
            k_set_at_c3 = 1 + (__tid - 1)
            v_set_at_c3 = lv4[k_set_at_c3]
            uny[v_set_at_c3] = amp * vby[k_set_at_c3]
            return nothing
        end
end

function cuda_glue_root_post_1!(prm)
    @inbounds begin
            return nothing
        end
end

function cuda_glue_root_post_2!(prm)
    @inbounds begin
            return nothing
        end
end

function root_post_cuda(prm, c2v4, area4, gx4, gy4, m4, lv4, vbx, vby, sx, sy, phi, dv, p, unx, uny, pn, qx, qy)
    nthread_per_block = 256
    begin
        __inl_grad_apply_1_6 = 116224
        __inl_grad_apply_1_7 = 58864
        CUDA.@allowscalar begin
                nu = prm[1]
                dt = prm[2]
                bd0 = prm[3]
            end
        @cuda threads = 1 blocks = 1 cuda_glue_root_post_1!(prm)
        CUDA.@allowscalar begin
                amp = prm[8]
                chi = prm[9]
            end
        @cuda threads = 1 blocks = 1 cuda_glue_root_post_2!(prm)
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_grad_apply_1_7 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_post_1!(__inl_grad_apply_1_7, qx, qy)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_grad_apply_1_6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_post_2!(__inl_grad_apply_1_6, area4, c2v4, gx4, gy4, phi, qx, qy)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(58864 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_post_3!(bd0, chi, dt, dv, m4, nu, p, phi, pn, qx, qy, sx, sy, unx, uny)
    __inl_set_at_2_5 = 1456
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_set_at_2_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_post_4!(__inl_set_at_2_5, amp, lv4, unx, vbx)
    __inl_set_at_3_5 = 1456
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_set_at_3_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_post_5!(__inl_set_at_3_5, amp, lv4, uny, vby)
    return nothing
end
