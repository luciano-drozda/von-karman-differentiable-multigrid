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

function cuda_kernel_mg_solve_1!(__inl_diag_set_1_5, a, b, dg0, kd0, m0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_diag_set_1_5 - 1, 1) + 1
                return nothing
            end
            i_diag_set_c1 = 1 + (__tid - 1)
            dg0[i_diag_set_c1] = a * m0[i_diag_set_c1] + b * kd0[i_diag_set_c1]
            return nothing
        end
end

function cuda_kernel_mg_solve_2!(__inl_diag_set_2_5, a, b, dg1, kd1, m1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_diag_set_2_5 - 1, 1) + 1
                return nothing
            end
            i_diag_set_c2 = 1 + (__tid - 1)
            dg1[i_diag_set_c2] = a * m1[i_diag_set_c2] + b * kd1[i_diag_set_c2]
            return nothing
        end
end

function cuda_kernel_mg_solve_3!(__inl_diag_set_3_5, a, b, dg2, kd2, m2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_diag_set_3_5 - 1, 1) + 1
                return nothing
            end
            i_diag_set_c3 = 1 + (__tid - 1)
            dg2[i_diag_set_c3] = a * m2[i_diag_set_c3] + b * kd2[i_diag_set_c3]
            return nothing
        end
end

function cuda_kernel_mg_solve_4!(__inl_diag_set_4_5, a, b, dg3, kd3, m3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_diag_set_4_5 - 1, 1) + 1
                return nothing
            end
            i_diag_set_c4 = 1 + (__tid - 1)
            dg3[i_diag_set_c4] = a * m3[i_diag_set_c4] + b * kd3[i_diag_set_c4]
            return nothing
        end
end

function cuda_kernel_mg_solve_5!(__inl_diag_set_5_5, a, b, dg4, kd4, m4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_diag_set_5_5 - 1, 1) + 1
                return nothing
            end
            i_diag_set_c5 = 1 + (__tid - 1)
            dg4[i_diag_set_c5] = a * m4[i_diag_set_c5] + b * kd4[i_diag_set_c5]
            return nothing
        end
end

function cuda_kernel_mg_solve_6!(f4, lst4, nb4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb4 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c6 = 1 + (__tid - 1)
            v_zero_at_c6 = lst4[k_zero_at_c6]
            f4[v_zero_at_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_7!(__inl_sqnorm_set_7_2, f4, rnv)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_sqnorm_set_7_2 - 1, 1) + 1
                return nothing
            end
            i_sqnorm_set_c7 = 1 + (__tid - 1)
            __stade_wa_add!(rnv, 1, f4[i_sqnorm_set_c7] * f4[i_sqnorm_set_c7])
            return nothing
        end
end

function cuda_kernel_mg_solve_8!(__inl_sqnorm_set_7_2, f4, rnv)
    @inbounds begin
            __rb_n = div(__inl_sqnorm_set_7_2 - 1, 1) + 1
            __rb_acc = zero(eltype(rnv))
            __rb_t = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            __rb_stride = (gridDim()).x * (blockDim()).x
            while __rb_t <= __rb_n
                i_sqnorm_set_c7 = 1 + (__rb_t - 1)
                __rb_acc = __rb_acc + oftype(__rb_acc, f4[i_sqnorm_set_c7] * f4[i_sqnorm_set_c7])
                __rb_t = __rb_t + __rb_stride
            end
            __rb_acc = __stade_rb_sum(__rb_acc)
            if (threadIdx()).x == 1
                CUDA.@atomic rnv[1] += __rb_acc
            end
            return nothing
        end
end

function cuda_kernel_mg_solve_9!(__inl_residual_set_8_13, a, m4, r4, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_8_13 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c8 = 1 + (__tid - 1)
            r4[i_helm_apply_c1_residual_set_c8] = a * m4[i_helm_apply_c1_residual_set_c8] * u4[i_helm_apply_c1_residual_set_c8]
            return nothing
        end
end

function cuda_kernel_mg_solve_10!(__inl_residual_set_8_12, area4, b, c2v4, gx4, gy4, r4, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_8_12 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c8 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c8 = c2v4[c_helm_apply_c1_residual_set_c8, 1]
            n2_helm_apply_c1_residual_set_c8 = c2v4[c_helm_apply_c1_residual_set_c8, 2]
            n3_helm_apply_c1_residual_set_c8 = c2v4[c_helm_apply_c1_residual_set_c8, 3]
            ux_helm_apply_c1_residual_set_c8 = gx4[c_helm_apply_c1_residual_set_c8, 1] * u4[n1_helm_apply_c1_residual_set_c8] + gx4[c_helm_apply_c1_residual_set_c8, 2] * u4[n2_helm_apply_c1_residual_set_c8] + gx4[c_helm_apply_c1_residual_set_c8, 3] * u4[n3_helm_apply_c1_residual_set_c8]
            uy_helm_apply_c1_residual_set_c8 = gy4[c_helm_apply_c1_residual_set_c8, 1] * u4[n1_helm_apply_c1_residual_set_c8] + gy4[c_helm_apply_c1_residual_set_c8, 2] * u4[n2_helm_apply_c1_residual_set_c8] + gy4[c_helm_apply_c1_residual_set_c8, 3] * u4[n3_helm_apply_c1_residual_set_c8]
            w_helm_apply_c1_residual_set_c8 = b * area4[c_helm_apply_c1_residual_set_c8]
            __stade_wa_add!(r4, n1_helm_apply_c1_residual_set_c8, w_helm_apply_c1_residual_set_c8 * (gx4[c_helm_apply_c1_residual_set_c8, 1] * ux_helm_apply_c1_residual_set_c8 + gy4[c_helm_apply_c1_residual_set_c8, 1] * uy_helm_apply_c1_residual_set_c8))
            __stade_wa_add!(r4, n2_helm_apply_c1_residual_set_c8, w_helm_apply_c1_residual_set_c8 * (gx4[c_helm_apply_c1_residual_set_c8, 2] * ux_helm_apply_c1_residual_set_c8 + gy4[c_helm_apply_c1_residual_set_c8, 2] * uy_helm_apply_c1_residual_set_c8))
            __stade_wa_add!(r4, n3_helm_apply_c1_residual_set_c8, w_helm_apply_c1_residual_set_c8 * (gx4[c_helm_apply_c1_residual_set_c8, 3] * ux_helm_apply_c1_residual_set_c8 + gy4[c_helm_apply_c1_residual_set_c8, 3] * uy_helm_apply_c1_residual_set_c8))
            return nothing
        end
end

function cuda_kernel_mg_solve_11!(__inl_residual_set_8_13, f4, r4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_8_13 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c8 = 1 + (__tid - 1)
            r4[i_residual_set_c8] = f4[i_residual_set_c8] - r4[i_residual_set_c8]
            return nothing
        end
end

function cuda_kernel_mg_solve_12!(lst4, nb4, r4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb4 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c8 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c8 = lst4[k_zero_at_c2_residual_set_c8]
            r4[v_zero_at_c2_residual_set_c8] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_13!(__inl_sqnorm_set_9_2, r4, rnv)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_sqnorm_set_9_2 - 1, 1) + 1
                return nothing
            end
            i_sqnorm_set_c9 = 1 + (__tid - 1)
            __stade_wa_add!(rnv, 1, r4[i_sqnorm_set_c9] * r4[i_sqnorm_set_c9])
            return nothing
        end
end

function cuda_kernel_mg_solve_14!(__inl_sqnorm_set_9_2, r4, rnv)
    @inbounds begin
            __rb_n = div(__inl_sqnorm_set_9_2 - 1, 1) + 1
            __rb_acc = zero(eltype(rnv))
            __rb_t = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            __rb_stride = (gridDim()).x * (blockDim()).x
            while __rb_t <= __rb_n
                i_sqnorm_set_c9 = 1 + (__rb_t - 1)
                __rb_acc = __rb_acc + oftype(__rb_acc, r4[i_sqnorm_set_c9] * r4[i_sqnorm_set_c9])
                __rb_t = __rb_t + __rb_stride
            end
            __rb_acc = __stade_rb_sum(__rb_acc)
            if (threadIdx()).x == 1
                CUDA.@atomic rnv[1] += __rb_acc
            end
            return nothing
        end
end

function cuda_kernel_mg_solve_15!(__inl_cheb_sweep_10_19, a, m4, r4, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_10_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c10 = 1 + (__tid - 1)
            r4[i_helm_apply_c1_residual_set_c1_cheb_sweep_c10] = a * m4[i_helm_apply_c1_residual_set_c1_cheb_sweep_c10] * u4[i_helm_apply_c1_residual_set_c1_cheb_sweep_c10]
            return nothing
        end
end

function cuda_kernel_mg_solve_16!(__inl_cheb_sweep_10_18, area4, b, c2v4, gx4, gy4, r4, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_10_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c10 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c10 = c2v4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c10 = c2v4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c10 = c2v4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c10 = gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 1] * u4[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c10] + gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 2] * u4[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c10] + gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 3] * u4[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c10]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c10 = gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 1] * u4[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c10] + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 2] * u4[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c10] + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 3] * u4[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c10]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c10 = b * area4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10]
            __stade_wa_add!(r4, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c10, w_helm_apply_c1_residual_set_c1_cheb_sweep_c10 * (gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c10 + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c10))
            __stade_wa_add!(r4, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c10, w_helm_apply_c1_residual_set_c1_cheb_sweep_c10 * (gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c10 + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c10))
            __stade_wa_add!(r4, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c10, w_helm_apply_c1_residual_set_c1_cheb_sweep_c10 * (gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c10 + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c10, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c10))
            return nothing
        end
end

function cuda_kernel_mg_solve_17!(__inl_cheb_sweep_10_19, f4, r4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_10_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c10 = 1 + (__tid - 1)
            r4[i_residual_set_c1_cheb_sweep_c10] = f4[i_residual_set_c1_cheb_sweep_c10] - r4[i_residual_set_c1_cheb_sweep_c10]
            return nothing
        end
end

function cuda_kernel_mg_solve_18!(lst4, nb4, r4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb4 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c10 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c10 = lst4[k_zero_at_c2_residual_set_c1_cheb_sweep_c10]
            r4[v_zero_at_c2_residual_set_c1_cheb_sweep_c10] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_19!(__inl_cheb_sweep_10_19, dg4, e4, r4, theta_cheb_sweep_c10, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_10_19 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c10 = 1 + (__tid - 1)
            e4[i_cheb_sweep_c10] = r4[i_cheb_sweep_c10] / (dg4[i_cheb_sweep_c10] * theta_cheb_sweep_c10)
            u4[i_cheb_sweep_c10] = u4[i_cheb_sweep_c10] + e4[i_cheb_sweep_c10]
            return nothing
        end
end

function cuda_kernel_mg_solve_20!(__inl_cheb_sweep_10_19, a, m4, r4, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_10_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c10 = 1 + (__tid - 1)
            r4[i_helm_apply_c1_residual_set_c2_cheb_sweep_c10] = a * m4[i_helm_apply_c1_residual_set_c2_cheb_sweep_c10] * u4[i_helm_apply_c1_residual_set_c2_cheb_sweep_c10]
            return nothing
        end
end

function cuda_kernel_mg_solve_21!(__inl_cheb_sweep_10_18, area4, b, c2v4, gx4, gy4, r4, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_10_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c10 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c10 = c2v4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c10 = c2v4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c10 = c2v4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c10 = gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 1] * u4[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c10] + gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 2] * u4[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c10] + gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 3] * u4[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c10]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c10 = gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 1] * u4[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c10] + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 2] * u4[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c10] + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 3] * u4[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c10]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c10 = b * area4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10]
            __stade_wa_add!(r4, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c10, w_helm_apply_c1_residual_set_c2_cheb_sweep_c10 * (gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c10 + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c10))
            __stade_wa_add!(r4, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c10, w_helm_apply_c1_residual_set_c2_cheb_sweep_c10 * (gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c10 + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c10))
            __stade_wa_add!(r4, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c10, w_helm_apply_c1_residual_set_c2_cheb_sweep_c10 * (gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c10 + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c10, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c10))
            return nothing
        end
end

function cuda_kernel_mg_solve_22!(__inl_cheb_sweep_10_19, f4, r4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_10_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c10 = 1 + (__tid - 1)
            r4[i_residual_set_c2_cheb_sweep_c10] = f4[i_residual_set_c2_cheb_sweep_c10] - r4[i_residual_set_c2_cheb_sweep_c10]
            return nothing
        end
end

function cuda_kernel_mg_solve_23!(lst4, nb4, r4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb4 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c10 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c10 = lst4[k_zero_at_c2_residual_set_c2_cheb_sweep_c10]
            r4[v_zero_at_c2_residual_set_c2_cheb_sweep_c10] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_24!(__inl_cheb_sweep_10_19, delta_cheb_sweep_c10, dg4, e4, r4, rho1_cheb_sweep_c10, rho_cheb_sweep_c10, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_10_19 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c10 = 1 + (__tid - 1)
            e4[i2_cheb_sweep_c10] = rho1_cheb_sweep_c10 * rho_cheb_sweep_c10 * e4[i2_cheb_sweep_c10] + (((2.0rho1_cheb_sweep_c10) / delta_cheb_sweep_c10) * r4[i2_cheb_sweep_c10]) / dg4[i2_cheb_sweep_c10]
            u4[i2_cheb_sweep_c10] = u4[i2_cheb_sweep_c10] + e4[i2_cheb_sweep_c10]
            return nothing
        end
end

function cuda_kernel_mg_solve_25!(__inl_residual_set_11_13, a, m4, r4, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_11_13 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c11 = 1 + (__tid - 1)
            r4[i_helm_apply_c1_residual_set_c11] = a * m4[i_helm_apply_c1_residual_set_c11] * u4[i_helm_apply_c1_residual_set_c11]
            return nothing
        end
end

function cuda_kernel_mg_solve_26!(__inl_residual_set_11_12, area4, b, c2v4, gx4, gy4, r4, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_11_12 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c11 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c11 = c2v4[c_helm_apply_c1_residual_set_c11, 1]
            n2_helm_apply_c1_residual_set_c11 = c2v4[c_helm_apply_c1_residual_set_c11, 2]
            n3_helm_apply_c1_residual_set_c11 = c2v4[c_helm_apply_c1_residual_set_c11, 3]
            ux_helm_apply_c1_residual_set_c11 = gx4[c_helm_apply_c1_residual_set_c11, 1] * u4[n1_helm_apply_c1_residual_set_c11] + gx4[c_helm_apply_c1_residual_set_c11, 2] * u4[n2_helm_apply_c1_residual_set_c11] + gx4[c_helm_apply_c1_residual_set_c11, 3] * u4[n3_helm_apply_c1_residual_set_c11]
            uy_helm_apply_c1_residual_set_c11 = gy4[c_helm_apply_c1_residual_set_c11, 1] * u4[n1_helm_apply_c1_residual_set_c11] + gy4[c_helm_apply_c1_residual_set_c11, 2] * u4[n2_helm_apply_c1_residual_set_c11] + gy4[c_helm_apply_c1_residual_set_c11, 3] * u4[n3_helm_apply_c1_residual_set_c11]
            w_helm_apply_c1_residual_set_c11 = b * area4[c_helm_apply_c1_residual_set_c11]
            __stade_wa_add!(r4, n1_helm_apply_c1_residual_set_c11, w_helm_apply_c1_residual_set_c11 * (gx4[c_helm_apply_c1_residual_set_c11, 1] * ux_helm_apply_c1_residual_set_c11 + gy4[c_helm_apply_c1_residual_set_c11, 1] * uy_helm_apply_c1_residual_set_c11))
            __stade_wa_add!(r4, n2_helm_apply_c1_residual_set_c11, w_helm_apply_c1_residual_set_c11 * (gx4[c_helm_apply_c1_residual_set_c11, 2] * ux_helm_apply_c1_residual_set_c11 + gy4[c_helm_apply_c1_residual_set_c11, 2] * uy_helm_apply_c1_residual_set_c11))
            __stade_wa_add!(r4, n3_helm_apply_c1_residual_set_c11, w_helm_apply_c1_residual_set_c11 * (gx4[c_helm_apply_c1_residual_set_c11, 3] * ux_helm_apply_c1_residual_set_c11 + gy4[c_helm_apply_c1_residual_set_c11, 3] * uy_helm_apply_c1_residual_set_c11))
            return nothing
        end
end

function cuda_kernel_mg_solve_27!(__inl_residual_set_11_13, f4, r4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_11_13 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c11 = 1 + (__tid - 1)
            r4[i_residual_set_c11] = f4[i_residual_set_c11] - r4[i_residual_set_c11]
            return nothing
        end
end

function cuda_kernel_mg_solve_28!(lst4, nb4, r4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb4 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c11 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c11 = lst4[k_zero_at_c2_residual_set_c11]
            r4[v_zero_at_c2_residual_set_c11] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_29!(__inl_restrict_to_12_4, f3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_12_4 - 1, 1) + 1
                return nothing
            end
            j_restrict_to_c12 = 1 + (__tid - 1)
            f3[j_restrict_to_c12] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_30!(__inl_restrict_to_12_3, f3, par4, r4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_12_3 - 1, 1) + 1
                return nothing
            end
            i_restrict_to_c12 = 1 + (__tid - 1)
            p1_restrict_to_c12 = par4[i_restrict_to_c12, 1]
            p2_restrict_to_c12 = par4[i_restrict_to_c12, 2]
            h_restrict_to_c12 = 0.5 * r4[i_restrict_to_c12]
            __stade_wa_add!(f3, p1_restrict_to_c12, h_restrict_to_c12)
            __stade_wa_add!(f3, p2_restrict_to_c12, h_restrict_to_c12)
            return nothing
        end
end

function cuda_kernel_mg_solve_31!(f3, lst3, nb3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb3 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c13 = 1 + (__tid - 1)
            v_zero_at_c13 = lst3[k_zero_at_c13]
            f3[v_zero_at_c13] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_32!(__inl_fill_zero_14_2, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_fill_zero_14_2 - 1, 1) + 1
                return nothing
            end
            i_fill_zero_c14 = 1 + (__tid - 1)
            u3[i_fill_zero_c14] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_33!(__inl_cheb_sweep_15_19, a, m3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_15_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c15 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c15] = a * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c15] * u3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c15]
            return nothing
        end
end

function cuda_kernel_mg_solve_34!(__inl_cheb_sweep_15_18, area3, b, c2v3, gx3, gy3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_15_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c15 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c15 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c15 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c15 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c15 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 1] * u3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c15] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 2] * u3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c15] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 3] * u3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c15]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c15 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 1] * u3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c15] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 2] * u3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c15] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 3] * u3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c15]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c15 = b * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c15, w_helm_apply_c1_residual_set_c1_cheb_sweep_c15 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c15 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c15))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c15, w_helm_apply_c1_residual_set_c1_cheb_sweep_c15 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c15 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c15))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c15, w_helm_apply_c1_residual_set_c1_cheb_sweep_c15 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c15 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c15, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c15))
            return nothing
        end
end

function cuda_kernel_mg_solve_35!(__inl_cheb_sweep_15_19, f3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_15_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c15 = 1 + (__tid - 1)
            r3[i_residual_set_c1_cheb_sweep_c15] = f3[i_residual_set_c1_cheb_sweep_c15] - r3[i_residual_set_c1_cheb_sweep_c15]
            return nothing
        end
end

function cuda_kernel_mg_solve_36!(lst3, nb3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb3 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c15 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c15 = lst3[k_zero_at_c2_residual_set_c1_cheb_sweep_c15]
            r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c15] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_37!(__inl_cheb_sweep_15_19, dg3, e3, r3, theta_cheb_sweep_c15, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_15_19 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c15 = 1 + (__tid - 1)
            e3[i_cheb_sweep_c15] = r3[i_cheb_sweep_c15] / (dg3[i_cheb_sweep_c15] * theta_cheb_sweep_c15)
            u3[i_cheb_sweep_c15] = u3[i_cheb_sweep_c15] + e3[i_cheb_sweep_c15]
            return nothing
        end
end

function cuda_kernel_mg_solve_38!(__inl_cheb_sweep_15_19, a, m3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_15_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c15 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c15] = a * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c15] * u3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c15]
            return nothing
        end
end

function cuda_kernel_mg_solve_39!(__inl_cheb_sweep_15_18, area3, b, c2v3, gx3, gy3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_15_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c15 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c15 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c15 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c15 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c15 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 1] * u3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c15] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 2] * u3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c15] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 3] * u3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c15]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c15 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 1] * u3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c15] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 2] * u3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c15] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 3] * u3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c15]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c15 = b * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c15, w_helm_apply_c1_residual_set_c2_cheb_sweep_c15 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c15 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c15))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c15, w_helm_apply_c1_residual_set_c2_cheb_sweep_c15 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c15 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c15))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c15, w_helm_apply_c1_residual_set_c2_cheb_sweep_c15 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c15 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c15, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c15))
            return nothing
        end
end

function cuda_kernel_mg_solve_40!(__inl_cheb_sweep_15_19, f3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_15_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c15 = 1 + (__tid - 1)
            r3[i_residual_set_c2_cheb_sweep_c15] = f3[i_residual_set_c2_cheb_sweep_c15] - r3[i_residual_set_c2_cheb_sweep_c15]
            return nothing
        end
end

function cuda_kernel_mg_solve_41!(lst3, nb3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb3 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c15 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c15 = lst3[k_zero_at_c2_residual_set_c2_cheb_sweep_c15]
            r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c15] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_42!(__inl_cheb_sweep_15_19, delta_cheb_sweep_c15, dg3, e3, r3, rho1_cheb_sweep_c15, rho_cheb_sweep_c15, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_15_19 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c15 = 1 + (__tid - 1)
            e3[i2_cheb_sweep_c15] = rho1_cheb_sweep_c15 * rho_cheb_sweep_c15 * e3[i2_cheb_sweep_c15] + (((2.0rho1_cheb_sweep_c15) / delta_cheb_sweep_c15) * r3[i2_cheb_sweep_c15]) / dg3[i2_cheb_sweep_c15]
            u3[i2_cheb_sweep_c15] = u3[i2_cheb_sweep_c15] + e3[i2_cheb_sweep_c15]
            return nothing
        end
end

function cuda_kernel_mg_solve_43!(__inl_residual_set_16_13, a, m3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_16_13 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c16 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c16] = a * m3[i_helm_apply_c1_residual_set_c16] * u3[i_helm_apply_c1_residual_set_c16]
            return nothing
        end
end

function cuda_kernel_mg_solve_44!(__inl_residual_set_16_12, area3, b, c2v3, gx3, gy3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_16_12 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c16 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c16 = c2v3[c_helm_apply_c1_residual_set_c16, 1]
            n2_helm_apply_c1_residual_set_c16 = c2v3[c_helm_apply_c1_residual_set_c16, 2]
            n3_helm_apply_c1_residual_set_c16 = c2v3[c_helm_apply_c1_residual_set_c16, 3]
            ux_helm_apply_c1_residual_set_c16 = gx3[c_helm_apply_c1_residual_set_c16, 1] * u3[n1_helm_apply_c1_residual_set_c16] + gx3[c_helm_apply_c1_residual_set_c16, 2] * u3[n2_helm_apply_c1_residual_set_c16] + gx3[c_helm_apply_c1_residual_set_c16, 3] * u3[n3_helm_apply_c1_residual_set_c16]
            uy_helm_apply_c1_residual_set_c16 = gy3[c_helm_apply_c1_residual_set_c16, 1] * u3[n1_helm_apply_c1_residual_set_c16] + gy3[c_helm_apply_c1_residual_set_c16, 2] * u3[n2_helm_apply_c1_residual_set_c16] + gy3[c_helm_apply_c1_residual_set_c16, 3] * u3[n3_helm_apply_c1_residual_set_c16]
            w_helm_apply_c1_residual_set_c16 = b * area3[c_helm_apply_c1_residual_set_c16]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c16, w_helm_apply_c1_residual_set_c16 * (gx3[c_helm_apply_c1_residual_set_c16, 1] * ux_helm_apply_c1_residual_set_c16 + gy3[c_helm_apply_c1_residual_set_c16, 1] * uy_helm_apply_c1_residual_set_c16))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c16, w_helm_apply_c1_residual_set_c16 * (gx3[c_helm_apply_c1_residual_set_c16, 2] * ux_helm_apply_c1_residual_set_c16 + gy3[c_helm_apply_c1_residual_set_c16, 2] * uy_helm_apply_c1_residual_set_c16))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c16, w_helm_apply_c1_residual_set_c16 * (gx3[c_helm_apply_c1_residual_set_c16, 3] * ux_helm_apply_c1_residual_set_c16 + gy3[c_helm_apply_c1_residual_set_c16, 3] * uy_helm_apply_c1_residual_set_c16))
            return nothing
        end
end

function cuda_kernel_mg_solve_45!(__inl_residual_set_16_13, f3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_16_13 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c16 = 1 + (__tid - 1)
            r3[i_residual_set_c16] = f3[i_residual_set_c16] - r3[i_residual_set_c16]
            return nothing
        end
end

function cuda_kernel_mg_solve_46!(lst3, nb3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb3 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c16 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c16 = lst3[k_zero_at_c2_residual_set_c16]
            r3[v_zero_at_c2_residual_set_c16] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_47!(__inl_restrict_to_17_4, f2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_17_4 - 1, 1) + 1
                return nothing
            end
            j_restrict_to_c17 = 1 + (__tid - 1)
            f2[j_restrict_to_c17] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_48!(__inl_restrict_to_17_3, f2, par3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_17_3 - 1, 1) + 1
                return nothing
            end
            i_restrict_to_c17 = 1 + (__tid - 1)
            p1_restrict_to_c17 = par3[i_restrict_to_c17, 1]
            p2_restrict_to_c17 = par3[i_restrict_to_c17, 2]
            h_restrict_to_c17 = 0.5 * r3[i_restrict_to_c17]
            __stade_wa_add!(f2, p1_restrict_to_c17, h_restrict_to_c17)
            __stade_wa_add!(f2, p2_restrict_to_c17, h_restrict_to_c17)
            return nothing
        end
end

function cuda_kernel_mg_solve_49!(f2, lst2, nb2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb2 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c18 = 1 + (__tid - 1)
            v_zero_at_c18 = lst2[k_zero_at_c18]
            f2[v_zero_at_c18] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_50!(__inl_fill_zero_19_2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_fill_zero_19_2 - 1, 1) + 1
                return nothing
            end
            i_fill_zero_c19 = 1 + (__tid - 1)
            u2[i_fill_zero_c19] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_51!(__inl_cheb_sweep_20_19, a, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_20_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c20 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c20] = a * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c20] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c20]
            return nothing
        end
end

function cuda_kernel_mg_solve_52!(__inl_cheb_sweep_20_18, area2, b, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_20_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c20 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c20 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c20 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c20 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c20 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c20] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c20] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c20]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c20 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c20] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c20] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c20]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c20 = b * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c20, w_helm_apply_c1_residual_set_c1_cheb_sweep_c20 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c20 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c20))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c20, w_helm_apply_c1_residual_set_c1_cheb_sweep_c20 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c20 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c20))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c20, w_helm_apply_c1_residual_set_c1_cheb_sweep_c20 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c20 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c20, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c20))
            return nothing
        end
end

function cuda_kernel_mg_solve_53!(__inl_cheb_sweep_20_19, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_20_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c20 = 1 + (__tid - 1)
            r2[i_residual_set_c1_cheb_sweep_c20] = f2[i_residual_set_c1_cheb_sweep_c20] - r2[i_residual_set_c1_cheb_sweep_c20]
            return nothing
        end
end

function cuda_kernel_mg_solve_54!(lst2, nb2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb2 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c20 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c20 = lst2[k_zero_at_c2_residual_set_c1_cheb_sweep_c20]
            r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c20] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_55!(__inl_cheb_sweep_20_19, dg2, e2, r2, theta_cheb_sweep_c20, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_20_19 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c20 = 1 + (__tid - 1)
            e2[i_cheb_sweep_c20] = r2[i_cheb_sweep_c20] / (dg2[i_cheb_sweep_c20] * theta_cheb_sweep_c20)
            u2[i_cheb_sweep_c20] = u2[i_cheb_sweep_c20] + e2[i_cheb_sweep_c20]
            return nothing
        end
end

function cuda_kernel_mg_solve_56!(__inl_cheb_sweep_20_19, a, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_20_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c20 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c20] = a * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c20] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c20]
            return nothing
        end
end

function cuda_kernel_mg_solve_57!(__inl_cheb_sweep_20_18, area2, b, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_20_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c20 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c20 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c20 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c20 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c20 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c20] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c20] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c20]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c20 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c20] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c20] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c20]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c20 = b * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c20, w_helm_apply_c1_residual_set_c2_cheb_sweep_c20 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c20 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c20))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c20, w_helm_apply_c1_residual_set_c2_cheb_sweep_c20 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c20 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c20))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c20, w_helm_apply_c1_residual_set_c2_cheb_sweep_c20 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c20 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c20, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c20))
            return nothing
        end
end

function cuda_kernel_mg_solve_58!(__inl_cheb_sweep_20_19, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_20_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c20 = 1 + (__tid - 1)
            r2[i_residual_set_c2_cheb_sweep_c20] = f2[i_residual_set_c2_cheb_sweep_c20] - r2[i_residual_set_c2_cheb_sweep_c20]
            return nothing
        end
end

function cuda_kernel_mg_solve_59!(lst2, nb2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb2 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c20 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c20 = lst2[k_zero_at_c2_residual_set_c2_cheb_sweep_c20]
            r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c20] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_60!(__inl_cheb_sweep_20_19, delta_cheb_sweep_c20, dg2, e2, r2, rho1_cheb_sweep_c20, rho_cheb_sweep_c20, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_20_19 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c20 = 1 + (__tid - 1)
            e2[i2_cheb_sweep_c20] = rho1_cheb_sweep_c20 * rho_cheb_sweep_c20 * e2[i2_cheb_sweep_c20] + (((2.0rho1_cheb_sweep_c20) / delta_cheb_sweep_c20) * r2[i2_cheb_sweep_c20]) / dg2[i2_cheb_sweep_c20]
            u2[i2_cheb_sweep_c20] = u2[i2_cheb_sweep_c20] + e2[i2_cheb_sweep_c20]
            return nothing
        end
end

function cuda_kernel_mg_solve_61!(__inl_residual_set_21_13, a, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_21_13 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c21 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c21] = a * m2[i_helm_apply_c1_residual_set_c21] * u2[i_helm_apply_c1_residual_set_c21]
            return nothing
        end
end

function cuda_kernel_mg_solve_62!(__inl_residual_set_21_12, area2, b, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_21_12 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c21 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c21 = c2v2[c_helm_apply_c1_residual_set_c21, 1]
            n2_helm_apply_c1_residual_set_c21 = c2v2[c_helm_apply_c1_residual_set_c21, 2]
            n3_helm_apply_c1_residual_set_c21 = c2v2[c_helm_apply_c1_residual_set_c21, 3]
            ux_helm_apply_c1_residual_set_c21 = gx2[c_helm_apply_c1_residual_set_c21, 1] * u2[n1_helm_apply_c1_residual_set_c21] + gx2[c_helm_apply_c1_residual_set_c21, 2] * u2[n2_helm_apply_c1_residual_set_c21] + gx2[c_helm_apply_c1_residual_set_c21, 3] * u2[n3_helm_apply_c1_residual_set_c21]
            uy_helm_apply_c1_residual_set_c21 = gy2[c_helm_apply_c1_residual_set_c21, 1] * u2[n1_helm_apply_c1_residual_set_c21] + gy2[c_helm_apply_c1_residual_set_c21, 2] * u2[n2_helm_apply_c1_residual_set_c21] + gy2[c_helm_apply_c1_residual_set_c21, 3] * u2[n3_helm_apply_c1_residual_set_c21]
            w_helm_apply_c1_residual_set_c21 = b * area2[c_helm_apply_c1_residual_set_c21]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c21, w_helm_apply_c1_residual_set_c21 * (gx2[c_helm_apply_c1_residual_set_c21, 1] * ux_helm_apply_c1_residual_set_c21 + gy2[c_helm_apply_c1_residual_set_c21, 1] * uy_helm_apply_c1_residual_set_c21))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c21, w_helm_apply_c1_residual_set_c21 * (gx2[c_helm_apply_c1_residual_set_c21, 2] * ux_helm_apply_c1_residual_set_c21 + gy2[c_helm_apply_c1_residual_set_c21, 2] * uy_helm_apply_c1_residual_set_c21))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c21, w_helm_apply_c1_residual_set_c21 * (gx2[c_helm_apply_c1_residual_set_c21, 3] * ux_helm_apply_c1_residual_set_c21 + gy2[c_helm_apply_c1_residual_set_c21, 3] * uy_helm_apply_c1_residual_set_c21))
            return nothing
        end
end

function cuda_kernel_mg_solve_63!(__inl_residual_set_21_13, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_21_13 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c21 = 1 + (__tid - 1)
            r2[i_residual_set_c21] = f2[i_residual_set_c21] - r2[i_residual_set_c21]
            return nothing
        end
end

function cuda_kernel_mg_solve_64!(lst2, nb2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb2 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c21 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c21 = lst2[k_zero_at_c2_residual_set_c21]
            r2[v_zero_at_c2_residual_set_c21] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_65!(__inl_restrict_to_22_4, f1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_22_4 - 1, 1) + 1
                return nothing
            end
            j_restrict_to_c22 = 1 + (__tid - 1)
            f1[j_restrict_to_c22] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_66!(__inl_restrict_to_22_3, f1, par2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_22_3 - 1, 1) + 1
                return nothing
            end
            i_restrict_to_c22 = 1 + (__tid - 1)
            p1_restrict_to_c22 = par2[i_restrict_to_c22, 1]
            p2_restrict_to_c22 = par2[i_restrict_to_c22, 2]
            h_restrict_to_c22 = 0.5 * r2[i_restrict_to_c22]
            __stade_wa_add!(f1, p1_restrict_to_c22, h_restrict_to_c22)
            __stade_wa_add!(f1, p2_restrict_to_c22, h_restrict_to_c22)
            return nothing
        end
end

function cuda_kernel_mg_solve_67!(f1, lst1, nb1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb1 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c23 = 1 + (__tid - 1)
            v_zero_at_c23 = lst1[k_zero_at_c23]
            f1[v_zero_at_c23] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_68!(__inl_fill_zero_24_2, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_fill_zero_24_2 - 1, 1) + 1
                return nothing
            end
            i_fill_zero_c24 = 1 + (__tid - 1)
            u1[i_fill_zero_c24] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_69!(__inl_cheb_sweep_25_19, a, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_25_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c25 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c25] = a * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c25] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c25]
            return nothing
        end
end

function cuda_kernel_mg_solve_70!(__inl_cheb_sweep_25_18, area1, b, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_25_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c25 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c25 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c25 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c25 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c25 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c25] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c25] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c25]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c25 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c25] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c25] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c25]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c25 = b * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c25, w_helm_apply_c1_residual_set_c1_cheb_sweep_c25 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c25 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c25))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c25, w_helm_apply_c1_residual_set_c1_cheb_sweep_c25 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c25 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c25))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c25, w_helm_apply_c1_residual_set_c1_cheb_sweep_c25 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c25 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c25, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c25))
            return nothing
        end
end

function cuda_kernel_mg_solve_71!(__inl_cheb_sweep_25_19, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_25_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c25 = 1 + (__tid - 1)
            r1[i_residual_set_c1_cheb_sweep_c25] = f1[i_residual_set_c1_cheb_sweep_c25] - r1[i_residual_set_c1_cheb_sweep_c25]
            return nothing
        end
end

function cuda_kernel_mg_solve_72!(lst1, nb1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb1 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c25 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c25 = lst1[k_zero_at_c2_residual_set_c1_cheb_sweep_c25]
            r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c25] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_73!(__inl_cheb_sweep_25_19, dg1, e1, r1, theta_cheb_sweep_c25, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_25_19 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c25 = 1 + (__tid - 1)
            e1[i_cheb_sweep_c25] = r1[i_cheb_sweep_c25] / (dg1[i_cheb_sweep_c25] * theta_cheb_sweep_c25)
            u1[i_cheb_sweep_c25] = u1[i_cheb_sweep_c25] + e1[i_cheb_sweep_c25]
            return nothing
        end
end

function cuda_kernel_mg_solve_74!(__inl_cheb_sweep_25_19, a, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_25_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c25 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c25] = a * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c25] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c25]
            return nothing
        end
end

function cuda_kernel_mg_solve_75!(__inl_cheb_sweep_25_18, area1, b, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_25_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c25 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c25 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c25 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c25 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c25 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c25] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c25] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c25]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c25 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c25] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c25] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c25]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c25 = b * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c25, w_helm_apply_c1_residual_set_c2_cheb_sweep_c25 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c25 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c25))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c25, w_helm_apply_c1_residual_set_c2_cheb_sweep_c25 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c25 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c25))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c25, w_helm_apply_c1_residual_set_c2_cheb_sweep_c25 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c25 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c25, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c25))
            return nothing
        end
end

function cuda_kernel_mg_solve_76!(__inl_cheb_sweep_25_19, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_25_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c25 = 1 + (__tid - 1)
            r1[i_residual_set_c2_cheb_sweep_c25] = f1[i_residual_set_c2_cheb_sweep_c25] - r1[i_residual_set_c2_cheb_sweep_c25]
            return nothing
        end
end

function cuda_kernel_mg_solve_77!(lst1, nb1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb1 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c25 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c25 = lst1[k_zero_at_c2_residual_set_c2_cheb_sweep_c25]
            r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c25] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_78!(__inl_cheb_sweep_25_19, delta_cheb_sweep_c25, dg1, e1, r1, rho1_cheb_sweep_c25, rho_cheb_sweep_c25, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_25_19 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c25 = 1 + (__tid - 1)
            e1[i2_cheb_sweep_c25] = rho1_cheb_sweep_c25 * rho_cheb_sweep_c25 * e1[i2_cheb_sweep_c25] + (((2.0rho1_cheb_sweep_c25) / delta_cheb_sweep_c25) * r1[i2_cheb_sweep_c25]) / dg1[i2_cheb_sweep_c25]
            u1[i2_cheb_sweep_c25] = u1[i2_cheb_sweep_c25] + e1[i2_cheb_sweep_c25]
            return nothing
        end
end

function cuda_kernel_mg_solve_79!(__inl_residual_set_26_13, a, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_26_13 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c26 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c26] = a * m1[i_helm_apply_c1_residual_set_c26] * u1[i_helm_apply_c1_residual_set_c26]
            return nothing
        end
end

function cuda_kernel_mg_solve_80!(__inl_residual_set_26_12, area1, b, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_26_12 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c26 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c26 = c2v1[c_helm_apply_c1_residual_set_c26, 1]
            n2_helm_apply_c1_residual_set_c26 = c2v1[c_helm_apply_c1_residual_set_c26, 2]
            n3_helm_apply_c1_residual_set_c26 = c2v1[c_helm_apply_c1_residual_set_c26, 3]
            ux_helm_apply_c1_residual_set_c26 = gx1[c_helm_apply_c1_residual_set_c26, 1] * u1[n1_helm_apply_c1_residual_set_c26] + gx1[c_helm_apply_c1_residual_set_c26, 2] * u1[n2_helm_apply_c1_residual_set_c26] + gx1[c_helm_apply_c1_residual_set_c26, 3] * u1[n3_helm_apply_c1_residual_set_c26]
            uy_helm_apply_c1_residual_set_c26 = gy1[c_helm_apply_c1_residual_set_c26, 1] * u1[n1_helm_apply_c1_residual_set_c26] + gy1[c_helm_apply_c1_residual_set_c26, 2] * u1[n2_helm_apply_c1_residual_set_c26] + gy1[c_helm_apply_c1_residual_set_c26, 3] * u1[n3_helm_apply_c1_residual_set_c26]
            w_helm_apply_c1_residual_set_c26 = b * area1[c_helm_apply_c1_residual_set_c26]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c26, w_helm_apply_c1_residual_set_c26 * (gx1[c_helm_apply_c1_residual_set_c26, 1] * ux_helm_apply_c1_residual_set_c26 + gy1[c_helm_apply_c1_residual_set_c26, 1] * uy_helm_apply_c1_residual_set_c26))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c26, w_helm_apply_c1_residual_set_c26 * (gx1[c_helm_apply_c1_residual_set_c26, 2] * ux_helm_apply_c1_residual_set_c26 + gy1[c_helm_apply_c1_residual_set_c26, 2] * uy_helm_apply_c1_residual_set_c26))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c26, w_helm_apply_c1_residual_set_c26 * (gx1[c_helm_apply_c1_residual_set_c26, 3] * ux_helm_apply_c1_residual_set_c26 + gy1[c_helm_apply_c1_residual_set_c26, 3] * uy_helm_apply_c1_residual_set_c26))
            return nothing
        end
end

function cuda_kernel_mg_solve_81!(__inl_residual_set_26_13, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_26_13 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c26 = 1 + (__tid - 1)
            r1[i_residual_set_c26] = f1[i_residual_set_c26] - r1[i_residual_set_c26]
            return nothing
        end
end

function cuda_kernel_mg_solve_82!(lst1, nb1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb1 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c26 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c26 = lst1[k_zero_at_c2_residual_set_c26]
            r1[v_zero_at_c2_residual_set_c26] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_83!(__inl_restrict_to_27_4, f0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_27_4 - 1, 1) + 1
                return nothing
            end
            j_restrict_to_c27 = 1 + (__tid - 1)
            f0[j_restrict_to_c27] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_84!(__inl_restrict_to_27_3, f0, par1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_27_3 - 1, 1) + 1
                return nothing
            end
            i_restrict_to_c27 = 1 + (__tid - 1)
            p1_restrict_to_c27 = par1[i_restrict_to_c27, 1]
            p2_restrict_to_c27 = par1[i_restrict_to_c27, 2]
            h_restrict_to_c27 = 0.5 * r1[i_restrict_to_c27]
            __stade_wa_add!(f0, p1_restrict_to_c27, h_restrict_to_c27)
            __stade_wa_add!(f0, p2_restrict_to_c27, h_restrict_to_c27)
            return nothing
        end
end

function cuda_kernel_mg_solve_85!(f0, lst0, nb0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb0 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c28 = 1 + (__tid - 1)
            v_zero_at_c28 = lst0[k_zero_at_c28]
            f0[v_zero_at_c28] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_86!(__inl_fill_zero_29_2, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_fill_zero_29_2 - 1, 1) + 1
                return nothing
            end
            i_fill_zero_c29 = 1 + (__tid - 1)
            u0[i_fill_zero_c29] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_87!(__inl_dense_solve_30_4, ainv0, f0, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_dense_solve_30_4 - 1, 1) + 1
                return nothing
            end
            i_dense_solve_c30 = 1 + (__tid - 1)
            s_dense_solve_c30 = 0.0
            for j_dense_solve_c30 = 1:__inl_dense_solve_30_4
                s_dense_solve_c30 = s_dense_solve_c30 + ainv0[i_dense_solve_c30, j_dense_solve_c30] * f0[j_dense_solve_c30]
            end
            u0[i_dense_solve_c30] = s_dense_solve_c30
            return nothing
        end
end

function cuda_kernel_mg_solve_88!(__inl_prolong_set_31_3, e1, par1, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_prolong_set_31_3 - 1, 1) + 1
                return nothing
            end
            i_prolong_set_c31 = 1 + (__tid - 1)
            p1_prolong_set_c31 = par1[i_prolong_set_c31, 1]
            p2_prolong_set_c31 = par1[i_prolong_set_c31, 2]
            e1[i_prolong_set_c31] = 0.5 * (u0[p1_prolong_set_c31] + u0[p2_prolong_set_c31])
            return nothing
        end
end

function cuda_kernel_mg_solve_89!(e1, lst1, nb1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb1 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c32 = 1 + (__tid - 1)
            v_zero_at_c32 = lst1[k_zero_at_c32]
            e1[v_zero_at_c32] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_90!(__inl_add_to_33_3, e1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_add_to_33_3 - 1, 1) + 1
                return nothing
            end
            i_add_to_c33 = 1 + (__tid - 1)
            u1[i_add_to_c33] = u1[i_add_to_c33] + e1[i_add_to_c33]
            return nothing
        end
end

function cuda_kernel_mg_solve_91!(__inl_cheb_sweep_34_19, a, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_34_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c34 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c34] = a * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c34] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c34]
            return nothing
        end
end

function cuda_kernel_mg_solve_92!(__inl_cheb_sweep_34_18, area1, b, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_34_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c34 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c34 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c34 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c34 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c34 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c34] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c34] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c34]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c34 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c34] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c34] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c34]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c34 = b * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c34, w_helm_apply_c1_residual_set_c1_cheb_sweep_c34 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c34 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c34))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c34, w_helm_apply_c1_residual_set_c1_cheb_sweep_c34 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c34 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c34))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c34, w_helm_apply_c1_residual_set_c1_cheb_sweep_c34 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c34 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c34, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c34))
            return nothing
        end
end

function cuda_kernel_mg_solve_93!(__inl_cheb_sweep_34_19, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_34_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c34 = 1 + (__tid - 1)
            r1[i_residual_set_c1_cheb_sweep_c34] = f1[i_residual_set_c1_cheb_sweep_c34] - r1[i_residual_set_c1_cheb_sweep_c34]
            return nothing
        end
end

function cuda_kernel_mg_solve_94!(lst1, nb1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb1 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c34 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c34 = lst1[k_zero_at_c2_residual_set_c1_cheb_sweep_c34]
            r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c34] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_95!(__inl_cheb_sweep_34_19, dg1, e1, r1, theta_cheb_sweep_c34, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_34_19 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c34 = 1 + (__tid - 1)
            e1[i_cheb_sweep_c34] = r1[i_cheb_sweep_c34] / (dg1[i_cheb_sweep_c34] * theta_cheb_sweep_c34)
            u1[i_cheb_sweep_c34] = u1[i_cheb_sweep_c34] + e1[i_cheb_sweep_c34]
            return nothing
        end
end

function cuda_kernel_mg_solve_96!(__inl_cheb_sweep_34_19, a, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_34_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c34 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c34] = a * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c34] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c34]
            return nothing
        end
end

function cuda_kernel_mg_solve_97!(__inl_cheb_sweep_34_18, area1, b, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_34_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c34 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c34 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c34 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c34 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c34 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c34] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c34] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c34]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c34 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c34] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c34] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c34]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c34 = b * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c34, w_helm_apply_c1_residual_set_c2_cheb_sweep_c34 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c34 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c34))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c34, w_helm_apply_c1_residual_set_c2_cheb_sweep_c34 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c34 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c34))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c34, w_helm_apply_c1_residual_set_c2_cheb_sweep_c34 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c34 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c34, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c34))
            return nothing
        end
end

function cuda_kernel_mg_solve_98!(__inl_cheb_sweep_34_19, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_34_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c34 = 1 + (__tid - 1)
            r1[i_residual_set_c2_cheb_sweep_c34] = f1[i_residual_set_c2_cheb_sweep_c34] - r1[i_residual_set_c2_cheb_sweep_c34]
            return nothing
        end
end

function cuda_kernel_mg_solve_99!(lst1, nb1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb1 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c34 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c34 = lst1[k_zero_at_c2_residual_set_c2_cheb_sweep_c34]
            r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c34] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_100!(__inl_cheb_sweep_34_19, delta_cheb_sweep_c34, dg1, e1, r1, rho1_cheb_sweep_c34, rho_cheb_sweep_c34, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_34_19 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c34 = 1 + (__tid - 1)
            e1[i2_cheb_sweep_c34] = rho1_cheb_sweep_c34 * rho_cheb_sweep_c34 * e1[i2_cheb_sweep_c34] + (((2.0rho1_cheb_sweep_c34) / delta_cheb_sweep_c34) * r1[i2_cheb_sweep_c34]) / dg1[i2_cheb_sweep_c34]
            u1[i2_cheb_sweep_c34] = u1[i2_cheb_sweep_c34] + e1[i2_cheb_sweep_c34]
            return nothing
        end
end

function cuda_kernel_mg_solve_101!(__inl_prolong_set_35_3, e2, par2, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_prolong_set_35_3 - 1, 1) + 1
                return nothing
            end
            i_prolong_set_c35 = 1 + (__tid - 1)
            p1_prolong_set_c35 = par2[i_prolong_set_c35, 1]
            p2_prolong_set_c35 = par2[i_prolong_set_c35, 2]
            e2[i_prolong_set_c35] = 0.5 * (u1[p1_prolong_set_c35] + u1[p2_prolong_set_c35])
            return nothing
        end
end

function cuda_kernel_mg_solve_102!(e2, lst2, nb2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb2 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c36 = 1 + (__tid - 1)
            v_zero_at_c36 = lst2[k_zero_at_c36]
            e2[v_zero_at_c36] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_103!(__inl_add_to_37_3, e2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_add_to_37_3 - 1, 1) + 1
                return nothing
            end
            i_add_to_c37 = 1 + (__tid - 1)
            u2[i_add_to_c37] = u2[i_add_to_c37] + e2[i_add_to_c37]
            return nothing
        end
end

function cuda_kernel_mg_solve_104!(__inl_cheb_sweep_38_19, a, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_38_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c38 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c38] = a * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c38] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c38]
            return nothing
        end
end

function cuda_kernel_mg_solve_105!(__inl_cheb_sweep_38_18, area2, b, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_38_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c38 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c38 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c38 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c38 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c38 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c38] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c38] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c38]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c38 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c38] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c38] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c38]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c38 = b * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c38, w_helm_apply_c1_residual_set_c1_cheb_sweep_c38 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c38 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c38))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c38, w_helm_apply_c1_residual_set_c1_cheb_sweep_c38 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c38 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c38))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c38, w_helm_apply_c1_residual_set_c1_cheb_sweep_c38 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c38 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c38, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c38))
            return nothing
        end
end

function cuda_kernel_mg_solve_106!(__inl_cheb_sweep_38_19, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_38_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c38 = 1 + (__tid - 1)
            r2[i_residual_set_c1_cheb_sweep_c38] = f2[i_residual_set_c1_cheb_sweep_c38] - r2[i_residual_set_c1_cheb_sweep_c38]
            return nothing
        end
end

function cuda_kernel_mg_solve_107!(lst2, nb2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb2 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c38 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c38 = lst2[k_zero_at_c2_residual_set_c1_cheb_sweep_c38]
            r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c38] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_108!(__inl_cheb_sweep_38_19, dg2, e2, r2, theta_cheb_sweep_c38, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_38_19 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c38 = 1 + (__tid - 1)
            e2[i_cheb_sweep_c38] = r2[i_cheb_sweep_c38] / (dg2[i_cheb_sweep_c38] * theta_cheb_sweep_c38)
            u2[i_cheb_sweep_c38] = u2[i_cheb_sweep_c38] + e2[i_cheb_sweep_c38]
            return nothing
        end
end

function cuda_kernel_mg_solve_109!(__inl_cheb_sweep_38_19, a, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_38_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c38 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c38] = a * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c38] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c38]
            return nothing
        end
end

function cuda_kernel_mg_solve_110!(__inl_cheb_sweep_38_18, area2, b, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_38_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c38 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c38 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c38 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c38 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c38 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c38] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c38] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c38]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c38 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c38] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c38] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c38]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c38 = b * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c38, w_helm_apply_c1_residual_set_c2_cheb_sweep_c38 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c38 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c38))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c38, w_helm_apply_c1_residual_set_c2_cheb_sweep_c38 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c38 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c38))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c38, w_helm_apply_c1_residual_set_c2_cheb_sweep_c38 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c38 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c38, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c38))
            return nothing
        end
end

function cuda_kernel_mg_solve_111!(__inl_cheb_sweep_38_19, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_38_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c38 = 1 + (__tid - 1)
            r2[i_residual_set_c2_cheb_sweep_c38] = f2[i_residual_set_c2_cheb_sweep_c38] - r2[i_residual_set_c2_cheb_sweep_c38]
            return nothing
        end
end

function cuda_kernel_mg_solve_112!(lst2, nb2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb2 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c38 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c38 = lst2[k_zero_at_c2_residual_set_c2_cheb_sweep_c38]
            r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c38] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_113!(__inl_cheb_sweep_38_19, delta_cheb_sweep_c38, dg2, e2, r2, rho1_cheb_sweep_c38, rho_cheb_sweep_c38, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_38_19 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c38 = 1 + (__tid - 1)
            e2[i2_cheb_sweep_c38] = rho1_cheb_sweep_c38 * rho_cheb_sweep_c38 * e2[i2_cheb_sweep_c38] + (((2.0rho1_cheb_sweep_c38) / delta_cheb_sweep_c38) * r2[i2_cheb_sweep_c38]) / dg2[i2_cheb_sweep_c38]
            u2[i2_cheb_sweep_c38] = u2[i2_cheb_sweep_c38] + e2[i2_cheb_sweep_c38]
            return nothing
        end
end

function cuda_kernel_mg_solve_114!(__inl_prolong_set_39_3, e3, par3, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_prolong_set_39_3 - 1, 1) + 1
                return nothing
            end
            i_prolong_set_c39 = 1 + (__tid - 1)
            p1_prolong_set_c39 = par3[i_prolong_set_c39, 1]
            p2_prolong_set_c39 = par3[i_prolong_set_c39, 2]
            e3[i_prolong_set_c39] = 0.5 * (u2[p1_prolong_set_c39] + u2[p2_prolong_set_c39])
            return nothing
        end
end

function cuda_kernel_mg_solve_115!(e3, lst3, nb3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb3 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c40 = 1 + (__tid - 1)
            v_zero_at_c40 = lst3[k_zero_at_c40]
            e3[v_zero_at_c40] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_116!(__inl_add_to_41_3, e3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_add_to_41_3 - 1, 1) + 1
                return nothing
            end
            i_add_to_c41 = 1 + (__tid - 1)
            u3[i_add_to_c41] = u3[i_add_to_c41] + e3[i_add_to_c41]
            return nothing
        end
end

function cuda_kernel_mg_solve_117!(__inl_cheb_sweep_42_19, a, m3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_42_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c42 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c42] = a * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c42] * u3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c42]
            return nothing
        end
end

function cuda_kernel_mg_solve_118!(__inl_cheb_sweep_42_18, area3, b, c2v3, gx3, gy3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_42_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c42 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c42 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c42 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c42 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c42 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 1] * u3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c42] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 2] * u3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c42] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 3] * u3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c42]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c42 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 1] * u3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c42] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 2] * u3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c42] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 3] * u3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c42]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c42 = b * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c42, w_helm_apply_c1_residual_set_c1_cheb_sweep_c42 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c42 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c42))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c42, w_helm_apply_c1_residual_set_c1_cheb_sweep_c42 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c42 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c42))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c42, w_helm_apply_c1_residual_set_c1_cheb_sweep_c42 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c42 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c42, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c42))
            return nothing
        end
end

function cuda_kernel_mg_solve_119!(__inl_cheb_sweep_42_19, f3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_42_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c42 = 1 + (__tid - 1)
            r3[i_residual_set_c1_cheb_sweep_c42] = f3[i_residual_set_c1_cheb_sweep_c42] - r3[i_residual_set_c1_cheb_sweep_c42]
            return nothing
        end
end

function cuda_kernel_mg_solve_120!(lst3, nb3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb3 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c42 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c42 = lst3[k_zero_at_c2_residual_set_c1_cheb_sweep_c42]
            r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c42] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_121!(__inl_cheb_sweep_42_19, dg3, e3, r3, theta_cheb_sweep_c42, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_42_19 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c42 = 1 + (__tid - 1)
            e3[i_cheb_sweep_c42] = r3[i_cheb_sweep_c42] / (dg3[i_cheb_sweep_c42] * theta_cheb_sweep_c42)
            u3[i_cheb_sweep_c42] = u3[i_cheb_sweep_c42] + e3[i_cheb_sweep_c42]
            return nothing
        end
end

function cuda_kernel_mg_solve_122!(__inl_cheb_sweep_42_19, a, m3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_42_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c42 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c42] = a * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c42] * u3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c42]
            return nothing
        end
end

function cuda_kernel_mg_solve_123!(__inl_cheb_sweep_42_18, area3, b, c2v3, gx3, gy3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_42_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c42 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c42 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c42 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c42 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c42 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 1] * u3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c42] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 2] * u3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c42] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 3] * u3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c42]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c42 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 1] * u3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c42] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 2] * u3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c42] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 3] * u3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c42]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c42 = b * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c42, w_helm_apply_c1_residual_set_c2_cheb_sweep_c42 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c42 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c42))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c42, w_helm_apply_c1_residual_set_c2_cheb_sweep_c42 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c42 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c42))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c42, w_helm_apply_c1_residual_set_c2_cheb_sweep_c42 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c42 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c42, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c42))
            return nothing
        end
end

function cuda_kernel_mg_solve_124!(__inl_cheb_sweep_42_19, f3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_42_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c42 = 1 + (__tid - 1)
            r3[i_residual_set_c2_cheb_sweep_c42] = f3[i_residual_set_c2_cheb_sweep_c42] - r3[i_residual_set_c2_cheb_sweep_c42]
            return nothing
        end
end

function cuda_kernel_mg_solve_125!(lst3, nb3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb3 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c42 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c42 = lst3[k_zero_at_c2_residual_set_c2_cheb_sweep_c42]
            r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c42] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_126!(__inl_cheb_sweep_42_19, delta_cheb_sweep_c42, dg3, e3, r3, rho1_cheb_sweep_c42, rho_cheb_sweep_c42, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_42_19 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c42 = 1 + (__tid - 1)
            e3[i2_cheb_sweep_c42] = rho1_cheb_sweep_c42 * rho_cheb_sweep_c42 * e3[i2_cheb_sweep_c42] + (((2.0rho1_cheb_sweep_c42) / delta_cheb_sweep_c42) * r3[i2_cheb_sweep_c42]) / dg3[i2_cheb_sweep_c42]
            u3[i2_cheb_sweep_c42] = u3[i2_cheb_sweep_c42] + e3[i2_cheb_sweep_c42]
            return nothing
        end
end

function cuda_kernel_mg_solve_127!(__inl_prolong_set_43_3, e4, par4, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_prolong_set_43_3 - 1, 1) + 1
                return nothing
            end
            i_prolong_set_c43 = 1 + (__tid - 1)
            p1_prolong_set_c43 = par4[i_prolong_set_c43, 1]
            p2_prolong_set_c43 = par4[i_prolong_set_c43, 2]
            e4[i_prolong_set_c43] = 0.5 * (u3[p1_prolong_set_c43] + u3[p2_prolong_set_c43])
            return nothing
        end
end

function cuda_kernel_mg_solve_128!(e4, lst4, nb4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb4 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c44 = 1 + (__tid - 1)
            v_zero_at_c44 = lst4[k_zero_at_c44]
            e4[v_zero_at_c44] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_129!(__inl_add_to_45_3, e4, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_add_to_45_3 - 1, 1) + 1
                return nothing
            end
            i_add_to_c45 = 1 + (__tid - 1)
            u4[i_add_to_c45] = u4[i_add_to_c45] + e4[i_add_to_c45]
            return nothing
        end
end

function cuda_kernel_mg_solve_130!(__inl_cheb_sweep_46_19, a, m4, r4, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_46_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c46 = 1 + (__tid - 1)
            r4[i_helm_apply_c1_residual_set_c1_cheb_sweep_c46] = a * m4[i_helm_apply_c1_residual_set_c1_cheb_sweep_c46] * u4[i_helm_apply_c1_residual_set_c1_cheb_sweep_c46]
            return nothing
        end
end

function cuda_kernel_mg_solve_131!(__inl_cheb_sweep_46_18, area4, b, c2v4, gx4, gy4, r4, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_46_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c46 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c46 = c2v4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c46 = c2v4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c46 = c2v4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c46 = gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 1] * u4[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c46] + gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 2] * u4[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c46] + gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 3] * u4[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c46]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c46 = gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 1] * u4[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c46] + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 2] * u4[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c46] + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 3] * u4[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c46]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c46 = b * area4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46]
            __stade_wa_add!(r4, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c46, w_helm_apply_c1_residual_set_c1_cheb_sweep_c46 * (gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c46 + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c46))
            __stade_wa_add!(r4, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c46, w_helm_apply_c1_residual_set_c1_cheb_sweep_c46 * (gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c46 + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c46))
            __stade_wa_add!(r4, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c46, w_helm_apply_c1_residual_set_c1_cheb_sweep_c46 * (gx4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c46 + gy4[c_helm_apply_c1_residual_set_c1_cheb_sweep_c46, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c46))
            return nothing
        end
end

function cuda_kernel_mg_solve_132!(__inl_cheb_sweep_46_19, f4, r4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_46_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c46 = 1 + (__tid - 1)
            r4[i_residual_set_c1_cheb_sweep_c46] = f4[i_residual_set_c1_cheb_sweep_c46] - r4[i_residual_set_c1_cheb_sweep_c46]
            return nothing
        end
end

function cuda_kernel_mg_solve_133!(lst4, nb4, r4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb4 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c46 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c46 = lst4[k_zero_at_c2_residual_set_c1_cheb_sweep_c46]
            r4[v_zero_at_c2_residual_set_c1_cheb_sweep_c46] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_134!(__inl_cheb_sweep_46_19, dg4, e4, r4, theta_cheb_sweep_c46, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_46_19 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c46 = 1 + (__tid - 1)
            e4[i_cheb_sweep_c46] = r4[i_cheb_sweep_c46] / (dg4[i_cheb_sweep_c46] * theta_cheb_sweep_c46)
            u4[i_cheb_sweep_c46] = u4[i_cheb_sweep_c46] + e4[i_cheb_sweep_c46]
            return nothing
        end
end

function cuda_kernel_mg_solve_135!(__inl_cheb_sweep_46_19, a, m4, r4, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_46_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c46 = 1 + (__tid - 1)
            r4[i_helm_apply_c1_residual_set_c2_cheb_sweep_c46] = a * m4[i_helm_apply_c1_residual_set_c2_cheb_sweep_c46] * u4[i_helm_apply_c1_residual_set_c2_cheb_sweep_c46]
            return nothing
        end
end

function cuda_kernel_mg_solve_136!(__inl_cheb_sweep_46_18, area4, b, c2v4, gx4, gy4, r4, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_46_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c46 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c46 = c2v4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c46 = c2v4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c46 = c2v4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c46 = gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 1] * u4[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c46] + gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 2] * u4[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c46] + gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 3] * u4[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c46]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c46 = gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 1] * u4[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c46] + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 2] * u4[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c46] + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 3] * u4[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c46]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c46 = b * area4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46]
            __stade_wa_add!(r4, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c46, w_helm_apply_c1_residual_set_c2_cheb_sweep_c46 * (gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c46 + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c46))
            __stade_wa_add!(r4, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c46, w_helm_apply_c1_residual_set_c2_cheb_sweep_c46 * (gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c46 + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c46))
            __stade_wa_add!(r4, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c46, w_helm_apply_c1_residual_set_c2_cheb_sweep_c46 * (gx4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c46 + gy4[c_helm_apply_c1_residual_set_c2_cheb_sweep_c46, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c46))
            return nothing
        end
end

function cuda_kernel_mg_solve_137!(__inl_cheb_sweep_46_19, f4, r4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_46_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c46 = 1 + (__tid - 1)
            r4[i_residual_set_c2_cheb_sweep_c46] = f4[i_residual_set_c2_cheb_sweep_c46] - r4[i_residual_set_c2_cheb_sweep_c46]
            return nothing
        end
end

function cuda_kernel_mg_solve_138!(lst4, nb4, r4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb4 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c46 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c46 = lst4[k_zero_at_c2_residual_set_c2_cheb_sweep_c46]
            r4[v_zero_at_c2_residual_set_c2_cheb_sweep_c46] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_139!(__inl_cheb_sweep_46_19, delta_cheb_sweep_c46, dg4, e4, r4, rho1_cheb_sweep_c46, rho_cheb_sweep_c46, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_46_19 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c46 = 1 + (__tid - 1)
            e4[i2_cheb_sweep_c46] = rho1_cheb_sweep_c46 * rho_cheb_sweep_c46 * e4[i2_cheb_sweep_c46] + (((2.0rho1_cheb_sweep_c46) / delta_cheb_sweep_c46) * r4[i2_cheb_sweep_c46]) / dg4[i2_cheb_sweep_c46]
            u4[i2_cheb_sweep_c46] = u4[i2_cheb_sweep_c46] + e4[i2_cheb_sweep_c46]
            return nothing
        end
end

function cuda_kernel_mg_solve_140!(__inl_residual_set_47_13, a, m4, r4, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_47_13 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c47 = 1 + (__tid - 1)
            r4[i_helm_apply_c1_residual_set_c47] = a * m4[i_helm_apply_c1_residual_set_c47] * u4[i_helm_apply_c1_residual_set_c47]
            return nothing
        end
end

function cuda_kernel_mg_solve_141!(__inl_residual_set_47_12, area4, b, c2v4, gx4, gy4, r4, u4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_47_12 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c47 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c47 = c2v4[c_helm_apply_c1_residual_set_c47, 1]
            n2_helm_apply_c1_residual_set_c47 = c2v4[c_helm_apply_c1_residual_set_c47, 2]
            n3_helm_apply_c1_residual_set_c47 = c2v4[c_helm_apply_c1_residual_set_c47, 3]
            ux_helm_apply_c1_residual_set_c47 = gx4[c_helm_apply_c1_residual_set_c47, 1] * u4[n1_helm_apply_c1_residual_set_c47] + gx4[c_helm_apply_c1_residual_set_c47, 2] * u4[n2_helm_apply_c1_residual_set_c47] + gx4[c_helm_apply_c1_residual_set_c47, 3] * u4[n3_helm_apply_c1_residual_set_c47]
            uy_helm_apply_c1_residual_set_c47 = gy4[c_helm_apply_c1_residual_set_c47, 1] * u4[n1_helm_apply_c1_residual_set_c47] + gy4[c_helm_apply_c1_residual_set_c47, 2] * u4[n2_helm_apply_c1_residual_set_c47] + gy4[c_helm_apply_c1_residual_set_c47, 3] * u4[n3_helm_apply_c1_residual_set_c47]
            w_helm_apply_c1_residual_set_c47 = b * area4[c_helm_apply_c1_residual_set_c47]
            __stade_wa_add!(r4, n1_helm_apply_c1_residual_set_c47, w_helm_apply_c1_residual_set_c47 * (gx4[c_helm_apply_c1_residual_set_c47, 1] * ux_helm_apply_c1_residual_set_c47 + gy4[c_helm_apply_c1_residual_set_c47, 1] * uy_helm_apply_c1_residual_set_c47))
            __stade_wa_add!(r4, n2_helm_apply_c1_residual_set_c47, w_helm_apply_c1_residual_set_c47 * (gx4[c_helm_apply_c1_residual_set_c47, 2] * ux_helm_apply_c1_residual_set_c47 + gy4[c_helm_apply_c1_residual_set_c47, 2] * uy_helm_apply_c1_residual_set_c47))
            __stade_wa_add!(r4, n3_helm_apply_c1_residual_set_c47, w_helm_apply_c1_residual_set_c47 * (gx4[c_helm_apply_c1_residual_set_c47, 3] * ux_helm_apply_c1_residual_set_c47 + gy4[c_helm_apply_c1_residual_set_c47, 3] * uy_helm_apply_c1_residual_set_c47))
            return nothing
        end
end

function cuda_kernel_mg_solve_142!(__inl_residual_set_47_13, f4, r4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_47_13 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c47 = 1 + (__tid - 1)
            r4[i_residual_set_c47] = f4[i_residual_set_c47] - r4[i_residual_set_c47]
            return nothing
        end
end

function cuda_kernel_mg_solve_143!(lst4, nb4, r4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb4 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c47 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c47 = lst4[k_zero_at_c2_residual_set_c47]
            r4[v_zero_at_c2_residual_set_c47] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_144!(__inl_sqnorm_set_48_2, r4, rnv)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_sqnorm_set_48_2 - 1, 1) + 1
                return nothing
            end
            i_sqnorm_set_c48 = 1 + (__tid - 1)
            __stade_wa_add!(rnv, 1, r4[i_sqnorm_set_c48] * r4[i_sqnorm_set_c48])
            return nothing
        end
end

function cuda_kernel_mg_solve_145!(__inl_sqnorm_set_48_2, r4, rnv)
    @inbounds begin
            __rb_n = div(__inl_sqnorm_set_48_2 - 1, 1) + 1
            __rb_acc = zero(eltype(rnv))
            __rb_t = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            __rb_stride = (gridDim()).x * (blockDim()).x
            while __rb_t <= __rb_n
                i_sqnorm_set_c48 = 1 + (__rb_t - 1)
                __rb_acc = __rb_acc + oftype(__rb_acc, r4[i_sqnorm_set_c48] * r4[i_sqnorm_set_c48])
                __rb_t = __rb_t + __rb_stride
            end
            __rb_acc = __stade_rb_sum(__rb_acc)
            if (threadIdx()).x == 1
                CUDA.@atomic rnv[1] += __rb_acc
            end
            return nothing
        end
end

function cuda_kernel_mg_solve_87_s!(__inl_dense_solve_30_4, ainv0, f0, u0)
    @inbounds begin
            __jx = (threadIdx()).y
            __ly = (threadIdx()).x
            __tidr = ((blockIdx()).x - 1) * 16 + __jx
            __act = __tidr <= div(__inl_dense_solve_30_4 - 1, 1) + 1
            __tid = min(__tidr, div(__inl_dense_solve_30_4 - 1, 1) + 1)
            __shr = CuDynamicSharedArray(Float64, 512)
            i_dense_solve_c30 = 1 + (__tid - 1)
            s_dense_solve_c30 = 0.0
            __p_s_dense_solve_c30 = zero(s_dense_solve_c30)
            for j_dense_solve_c30 = 1 + (__ly - 1):32:__inl_dense_solve_30_4
                __p_s_dense_solve_c30 = __p_s_dense_solve_c30 + ainv0[i_dense_solve_c30, j_dense_solve_c30] * f0[j_dense_solve_c30]
            end
            __shr[0 + (__jx - 1) * 32 + __ly] = __p_s_dense_solve_c30
            sync_threads()
            s_dense_solve_c30 = s_dense_solve_c30 + (((((((((((((((((((((((((((((((__shr[1 + (__jx - 1) * 32] + __shr[2 + (__jx - 1) * 32]) + __shr[3 + (__jx - 1) * 32]) + __shr[4 + (__jx - 1) * 32]) + __shr[5 + (__jx - 1) * 32]) + __shr[6 + (__jx - 1) * 32]) + __shr[7 + (__jx - 1) * 32]) + __shr[8 + (__jx - 1) * 32]) + __shr[9 + (__jx - 1) * 32]) + __shr[10 + (__jx - 1) * 32]) + __shr[11 + (__jx - 1) * 32]) + __shr[12 + (__jx - 1) * 32]) + __shr[13 + (__jx - 1) * 32]) + __shr[14 + (__jx - 1) * 32]) + __shr[15 + (__jx - 1) * 32]) + __shr[16 + (__jx - 1) * 32]) + __shr[17 + (__jx - 1) * 32]) + __shr[18 + (__jx - 1) * 32]) + __shr[19 + (__jx - 1) * 32]) + __shr[20 + (__jx - 1) * 32]) + __shr[21 + (__jx - 1) * 32]) + __shr[22 + (__jx - 1) * 32]) + __shr[23 + (__jx - 1) * 32]) + __shr[24 + (__jx - 1) * 32]) + __shr[25 + (__jx - 1) * 32]) + __shr[26 + (__jx - 1) * 32]) + __shr[27 + (__jx - 1) * 32]) + __shr[28 + (__jx - 1) * 32]) + __shr[29 + (__jx - 1) * 32]) + __shr[30 + (__jx - 1) * 32]) + __shr[31 + (__jx - 1) * 32]) + __shr[32 + (__jx - 1) * 32])
            sync_threads()
            if __act && __ly == 1
                u0[i_dense_solve_c30] = s_dense_solve_c30
            end
            return nothing
        end
end

function cuda_kernel_mg_solve_87_s8!(__inl_dense_solve_30_4, ainv0, f0, u0)
    @inbounds begin
            __jx = (threadIdx()).y
            __ly = (threadIdx()).x
            __tidr = ((blockIdx()).x - 1) * 8 + __jx
            __act = __tidr <= div(__inl_dense_solve_30_4 - 1, 1) + 1
            __tid = min(__tidr, div(__inl_dense_solve_30_4 - 1, 1) + 1)
            __shr = CuDynamicSharedArray(Float64, 256)
            i_dense_solve_c30 = 1 + (__tid - 1)
            s_dense_solve_c30 = 0.0
            __p_s_dense_solve_c30 = zero(s_dense_solve_c30)
            for j_dense_solve_c30 = 1 + (__ly - 1):32:__inl_dense_solve_30_4
                __p_s_dense_solve_c30 = __p_s_dense_solve_c30 + ainv0[i_dense_solve_c30, j_dense_solve_c30] * f0[j_dense_solve_c30]
            end
            __shr[0 + (__jx - 1) * 32 + __ly] = __p_s_dense_solve_c30
            sync_threads()
            s_dense_solve_c30 = s_dense_solve_c30 + (((((((((((((((((((((((((((((((__shr[1 + (__jx - 1) * 32] + __shr[2 + (__jx - 1) * 32]) + __shr[3 + (__jx - 1) * 32]) + __shr[4 + (__jx - 1) * 32]) + __shr[5 + (__jx - 1) * 32]) + __shr[6 + (__jx - 1) * 32]) + __shr[7 + (__jx - 1) * 32]) + __shr[8 + (__jx - 1) * 32]) + __shr[9 + (__jx - 1) * 32]) + __shr[10 + (__jx - 1) * 32]) + __shr[11 + (__jx - 1) * 32]) + __shr[12 + (__jx - 1) * 32]) + __shr[13 + (__jx - 1) * 32]) + __shr[14 + (__jx - 1) * 32]) + __shr[15 + (__jx - 1) * 32]) + __shr[16 + (__jx - 1) * 32]) + __shr[17 + (__jx - 1) * 32]) + __shr[18 + (__jx - 1) * 32]) + __shr[19 + (__jx - 1) * 32]) + __shr[20 + (__jx - 1) * 32]) + __shr[21 + (__jx - 1) * 32]) + __shr[22 + (__jx - 1) * 32]) + __shr[23 + (__jx - 1) * 32]) + __shr[24 + (__jx - 1) * 32]) + __shr[25 + (__jx - 1) * 32]) + __shr[26 + (__jx - 1) * 32]) + __shr[27 + (__jx - 1) * 32]) + __shr[28 + (__jx - 1) * 32]) + __shr[29 + (__jx - 1) * 32]) + __shr[30 + (__jx - 1) * 32]) + __shr[31 + (__jx - 1) * 32]) + __shr[32 + (__jx - 1) * 32])
            sync_threads()
            if __act && __ly == 1
                u0[i_dense_solve_c30] = s_dense_solve_c30
            end
            return nothing
        end
end

function cuda_glue_mg_solve_1!(rnv)
    @inbounds begin
            rnv[1] = 0.0
            return nothing
        end
end

function cuda_glue_mg_solve_2!(rnv)
    @inbounds begin
            rnv[1] = 0.0
            return nothing
        end
end

function cuda_glue_mg_solve_3!(niter)
    @inbounds begin
            niter[1] = 0.0
            return nothing
        end
end

function cuda_glue_mg_solve_4!(rnv)
    @inbounds begin
            rnv[1] = 0.0
            return nothing
        end
end

function cuda_glue_mg_solve_5!(niter)
    @inbounds begin
            niter[1] = niter[1] + 1.0
            return nothing
        end
end

function mg_solve_cuda(a, b, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, ainv0, nb0, nb1, nb2, nb3, nb4, c2v0, area0, gx0, gy0, m0, kd0, dg0, lst0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lst1, r1, e1, u1, f1, par1, c2v2, area2, gx2, gy2, m2, kd2, dg2, lst2, r2, e2, u2, f2, par2, c2v3, area3, gx3, gy3, m3, kd3, dg3, lst3, r3, e3, u3, f3, par3, c2v4, area4, gx4, gy4, m4, kd4, dg4, lst4, r4, e4, u4, f4, par4, rnv, niter)
    nthread_per_block = 256
    __inl_diag_set_1_5 = 274
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_1_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_1!(__inl_diag_set_1_5, a, b, dg0, kd0, m0)
    __inl_diag_set_2_5 = 1002
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_2_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_2!(__inl_diag_set_2_5, a, b, dg1, kd1, m1)
    __inl_diag_set_3_5 = 3820
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_3_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_3!(__inl_diag_set_3_5, a, b, dg2, kd2, m2)
    __inl_diag_set_4_5 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_4_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_4!(__inl_diag_set_4_5, a, b, dg3, kd3, m3)
    __inl_diag_set_5_5 = 58864
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_5_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_5!(__inl_diag_set_5_5, a, b, dg4, kd4, m4)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_6!(f4, lst4, nb4)
    begin
        __inl_sqnorm_set_7_2 = 58864
        @cuda threads = 1 blocks = 1 cuda_glue_mg_solve_1!(rnv)
    end
    if div(__inl_sqnorm_set_7_2 - 1, 1) + 1 < 32768
        @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_sqnorm_set_7_2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_7!(__inl_sqnorm_set_7_2, f4, rnv)
    else
        @cuda threads = nthread_per_block blocks = min(max(1, Base.cld(div(__inl_sqnorm_set_7_2 - 1, 1) + 1, nthread_per_block)), 1024) cuda_kernel_mg_solve_8!(__inl_sqnorm_set_7_2, f4, rnv)
    end
    begin
        __inl_residual_set_8_12 = 116224
        __inl_residual_set_8_13 = 58864
        CUDA.@allowscalar begin
                tolsq = rtol * rtol * rnv[1] + atol * atol
            end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_8_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_9!(__inl_residual_set_8_13, a, m4, r4, u4)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_8_12 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_10!(__inl_residual_set_8_12, area4, b, c2v4, gx4, gy4, r4, u4)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_8_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_11!(__inl_residual_set_8_13, f4, r4)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_12!(lst4, nb4, r4)
    begin
        __inl_sqnorm_set_9_2 = 58864
        @cuda threads = 1 blocks = 1 cuda_glue_mg_solve_2!(rnv)
    end
    if div(__inl_sqnorm_set_9_2 - 1, 1) + 1 < 32768
        @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_sqnorm_set_9_2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_13!(__inl_sqnorm_set_9_2, r4, rnv)
    else
        @cuda threads = nthread_per_block blocks = min(max(1, Base.cld(div(__inl_sqnorm_set_9_2 - 1, 1) + 1, nthread_per_block)), 1024) cuda_kernel_mg_solve_14!(__inl_sqnorm_set_9_2, r4, rnv)
    end
    begin
        CUDA.@allowscalar begin
                rn = rnv[1]
            end
        @cuda threads = 1 blocks = 1 cuda_glue_mg_solve_3!(niter)
    end
    for kk = 1:maxit
        if rn > tolsq
            for sa1 = 1:nu1
                begin
                    __inl_cheb_sweep_10_18 = 116224
                    __inl_cheb_sweep_10_19 = 58864
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_10_3 = lmax[5]
                            lmin_cheb_sweep_c10 = __inl_cheb_sweep_10_3 / cratio
                            theta_cheb_sweep_c10 = 0.5 * (__inl_cheb_sweep_10_3 + lmin_cheb_sweep_c10)
                            delta_cheb_sweep_c10 = 0.5 * (__inl_cheb_sweep_10_3 - lmin_cheb_sweep_c10)
                            sig_cheb_sweep_c10 = theta_cheb_sweep_c10 / delta_cheb_sweep_c10
                            rho_cheb_sweep_c10 = 1.0 / sig_cheb_sweep_c10
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_10_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_15!(__inl_cheb_sweep_10_19, a, m4, r4, u4)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_10_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_16!(__inl_cheb_sweep_10_18, area4, b, c2v4, gx4, gy4, r4, u4)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_10_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_17!(__inl_cheb_sweep_10_19, f4, r4)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_18!(lst4, nb4, r4)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_10_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_19!(__inl_cheb_sweep_10_19, dg4, e4, r4, theta_cheb_sweep_c10, u4)
                for j_cheb_sweep_c10 = 2:cdeg
                    rho1_cheb_sweep_c10 = 1.0 / (2.0sig_cheb_sweep_c10 - rho_cheb_sweep_c10)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_10_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_20!(__inl_cheb_sweep_10_19, a, m4, r4, u4)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_10_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_21!(__inl_cheb_sweep_10_18, area4, b, c2v4, gx4, gy4, r4, u4)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_10_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_22!(__inl_cheb_sweep_10_19, f4, r4)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_23!(lst4, nb4, r4)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_10_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_24!(__inl_cheb_sweep_10_19, delta_cheb_sweep_c10, dg4, e4, r4, rho1_cheb_sweep_c10, rho_cheb_sweep_c10, u4)
                    rho_cheb_sweep_c10 = rho1_cheb_sweep_c10
                end
            end
            __inl_residual_set_11_12 = 116224
            __inl_residual_set_11_13 = 58864
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_11_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_25!(__inl_residual_set_11_13, a, m4, r4, u4)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_11_12 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_26!(__inl_residual_set_11_12, area4, b, c2v4, gx4, gy4, r4, u4)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_11_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_27!(__inl_residual_set_11_13, f4, r4)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_28!(lst4, nb4, r4)
            __inl_restrict_to_12_3 = 58864
            __inl_restrict_to_12_4 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_12_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_29!(__inl_restrict_to_12_4, f3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_12_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_30!(__inl_restrict_to_12_3, f3, par4, r4)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_31!(f3, lst3, nb3)
            __inl_fill_zero_14_2 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_fill_zero_14_2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_32!(__inl_fill_zero_14_2, u3)
            for sa2 = 1:nu1
                begin
                    __inl_cheb_sweep_15_18 = 29056
                    __inl_cheb_sweep_15_19 = 14904
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_15_3 = lmax[4]
                            lmin_cheb_sweep_c15 = __inl_cheb_sweep_15_3 / cratio
                            theta_cheb_sweep_c15 = 0.5 * (__inl_cheb_sweep_15_3 + lmin_cheb_sweep_c15)
                            delta_cheb_sweep_c15 = 0.5 * (__inl_cheb_sweep_15_3 - lmin_cheb_sweep_c15)
                            sig_cheb_sweep_c15 = theta_cheb_sweep_c15 / delta_cheb_sweep_c15
                            rho_cheb_sweep_c15 = 1.0 / sig_cheb_sweep_c15
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_15_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_33!(__inl_cheb_sweep_15_19, a, m3, r3, u3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_15_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_34!(__inl_cheb_sweep_15_18, area3, b, c2v3, gx3, gy3, r3, u3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_15_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_35!(__inl_cheb_sweep_15_19, f3, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_36!(lst3, nb3, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_15_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_37!(__inl_cheb_sweep_15_19, dg3, e3, r3, theta_cheb_sweep_c15, u3)
                for j_cheb_sweep_c15 = 2:cdeg
                    rho1_cheb_sweep_c15 = 1.0 / (2.0sig_cheb_sweep_c15 - rho_cheb_sweep_c15)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_15_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_38!(__inl_cheb_sweep_15_19, a, m3, r3, u3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_15_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_39!(__inl_cheb_sweep_15_18, area3, b, c2v3, gx3, gy3, r3, u3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_15_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_40!(__inl_cheb_sweep_15_19, f3, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_41!(lst3, nb3, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_15_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_42!(__inl_cheb_sweep_15_19, delta_cheb_sweep_c15, dg3, e3, r3, rho1_cheb_sweep_c15, rho_cheb_sweep_c15, u3)
                    rho_cheb_sweep_c15 = rho1_cheb_sweep_c15
                end
            end
            __inl_residual_set_16_12 = 29056
            __inl_residual_set_16_13 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_16_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_43!(__inl_residual_set_16_13, a, m3, r3, u3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_16_12 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_44!(__inl_residual_set_16_12, area3, b, c2v3, gx3, gy3, r3, u3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_16_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_45!(__inl_residual_set_16_13, f3, r3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_46!(lst3, nb3, r3)
            __inl_restrict_to_17_3 = 14904
            __inl_restrict_to_17_4 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_17_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_47!(__inl_restrict_to_17_4, f2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_17_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_48!(__inl_restrict_to_17_3, f2, par3, r3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_49!(f2, lst2, nb2)
            __inl_fill_zero_19_2 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_fill_zero_19_2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_50!(__inl_fill_zero_19_2, u2)
            for sa3 = 1:nu1
                begin
                    __inl_cheb_sweep_20_18 = 7264
                    __inl_cheb_sweep_20_19 = 3820
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_20_3 = lmax[3]
                            lmin_cheb_sweep_c20 = __inl_cheb_sweep_20_3 / cratio
                            theta_cheb_sweep_c20 = 0.5 * (__inl_cheb_sweep_20_3 + lmin_cheb_sweep_c20)
                            delta_cheb_sweep_c20 = 0.5 * (__inl_cheb_sweep_20_3 - lmin_cheb_sweep_c20)
                            sig_cheb_sweep_c20 = theta_cheb_sweep_c20 / delta_cheb_sweep_c20
                            rho_cheb_sweep_c20 = 1.0 / sig_cheb_sweep_c20
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_20_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_51!(__inl_cheb_sweep_20_19, a, m2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_20_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_52!(__inl_cheb_sweep_20_18, area2, b, c2v2, gx2, gy2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_20_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_53!(__inl_cheb_sweep_20_19, f2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_54!(lst2, nb2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_20_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_55!(__inl_cheb_sweep_20_19, dg2, e2, r2, theta_cheb_sweep_c20, u2)
                for j_cheb_sweep_c20 = 2:cdeg
                    rho1_cheb_sweep_c20 = 1.0 / (2.0sig_cheb_sweep_c20 - rho_cheb_sweep_c20)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_20_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_56!(__inl_cheb_sweep_20_19, a, m2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_20_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_57!(__inl_cheb_sweep_20_18, area2, b, c2v2, gx2, gy2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_20_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_58!(__inl_cheb_sweep_20_19, f2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_59!(lst2, nb2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_20_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_60!(__inl_cheb_sweep_20_19, delta_cheb_sweep_c20, dg2, e2, r2, rho1_cheb_sweep_c20, rho_cheb_sweep_c20, u2)
                    rho_cheb_sweep_c20 = rho1_cheb_sweep_c20
                end
            end
            __inl_residual_set_21_12 = 7264
            __inl_residual_set_21_13 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_21_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_61!(__inl_residual_set_21_13, a, m2, r2, u2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_21_12 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_62!(__inl_residual_set_21_12, area2, b, c2v2, gx2, gy2, r2, u2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_21_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_63!(__inl_residual_set_21_13, f2, r2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_64!(lst2, nb2, r2)
            __inl_restrict_to_22_3 = 3820
            __inl_restrict_to_22_4 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_22_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_65!(__inl_restrict_to_22_4, f1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_22_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_66!(__inl_restrict_to_22_3, f1, par2, r2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb1 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_67!(f1, lst1, nb1)
            __inl_fill_zero_24_2 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_fill_zero_24_2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_68!(__inl_fill_zero_24_2, u1)
            for sa4 = 1:nu1
                begin
                    __inl_cheb_sweep_25_18 = 1816
                    __inl_cheb_sweep_25_19 = 1002
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_25_3 = lmax[2]
                            lmin_cheb_sweep_c25 = __inl_cheb_sweep_25_3 / cratio
                            theta_cheb_sweep_c25 = 0.5 * (__inl_cheb_sweep_25_3 + lmin_cheb_sweep_c25)
                            delta_cheb_sweep_c25 = 0.5 * (__inl_cheb_sweep_25_3 - lmin_cheb_sweep_c25)
                            sig_cheb_sweep_c25 = theta_cheb_sweep_c25 / delta_cheb_sweep_c25
                            rho_cheb_sweep_c25 = 1.0 / sig_cheb_sweep_c25
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_25_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_69!(__inl_cheb_sweep_25_19, a, m1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_25_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_70!(__inl_cheb_sweep_25_18, area1, b, c2v1, gx1, gy1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_25_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_71!(__inl_cheb_sweep_25_19, f1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb1 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_72!(lst1, nb1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_25_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_73!(__inl_cheb_sweep_25_19, dg1, e1, r1, theta_cheb_sweep_c25, u1)
                for j_cheb_sweep_c25 = 2:cdeg
                    rho1_cheb_sweep_c25 = 1.0 / (2.0sig_cheb_sweep_c25 - rho_cheb_sweep_c25)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_25_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_74!(__inl_cheb_sweep_25_19, a, m1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_25_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_75!(__inl_cheb_sweep_25_18, area1, b, c2v1, gx1, gy1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_25_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_76!(__inl_cheb_sweep_25_19, f1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb1 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_77!(lst1, nb1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_25_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_78!(__inl_cheb_sweep_25_19, delta_cheb_sweep_c25, dg1, e1, r1, rho1_cheb_sweep_c25, rho_cheb_sweep_c25, u1)
                    rho_cheb_sweep_c25 = rho1_cheb_sweep_c25
                end
            end
            __inl_residual_set_26_12 = 1816
            __inl_residual_set_26_13 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_26_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_79!(__inl_residual_set_26_13, a, m1, r1, u1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_26_12 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_80!(__inl_residual_set_26_12, area1, b, c2v1, gx1, gy1, r1, u1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_26_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_81!(__inl_residual_set_26_13, f1, r1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb1 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_82!(lst1, nb1, r1)
            __inl_restrict_to_27_3 = 1002
            __inl_restrict_to_27_4 = 274
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_27_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_83!(__inl_restrict_to_27_4, f0)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_27_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_84!(__inl_restrict_to_27_3, f0, par1, r1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb0 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_85!(f0, lst0, nb0)
            __inl_fill_zero_29_2 = 274
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_fill_zero_29_2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_86!(__inl_fill_zero_29_2, u0)
            __inl_dense_solve_30_4 = 274
            if ((div(__inl_dense_solve_30_4 - 1, 1) + 1 >= 1 && div(__inl_dense_solve_30_4 - 1, 1) + 1 <= 32768) && div(__inl_dense_solve_30_4 - 1, 1) + 1 >= 256) && CUDA.maxthreads(@cuda(launch = false, cuda_kernel_mg_solve_87_s!(__inl_dense_solve_30_4, ainv0, f0, u0))) >= 512
                @cuda threads = (32, 16) blocks = max(1, Base.cld(div(__inl_dense_solve_30_4 - 1, 1) + 1, 16)) shmem = 4096 cuda_kernel_mg_solve_87_s!(__inl_dense_solve_30_4, ainv0, f0, u0)
            else
                if ((div(__inl_dense_solve_30_4 - 1, 1) + 1 >= 1 && div(__inl_dense_solve_30_4 - 1, 1) + 1 <= 32768) && div(__inl_dense_solve_30_4 - 1, 1) + 1 >= 256) && CUDA.maxthreads(@cuda(launch = false, cuda_kernel_mg_solve_87_s8!(__inl_dense_solve_30_4, ainv0, f0, u0))) >= 256
                    @cuda threads = (32, 8) blocks = max(1, Base.cld(div(__inl_dense_solve_30_4 - 1, 1) + 1, 8)) shmem = 2048 cuda_kernel_mg_solve_87_s8!(__inl_dense_solve_30_4, ainv0, f0, u0)
                else
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_dense_solve_30_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_87!(__inl_dense_solve_30_4, ainv0, f0, u0)
                end
            end
            __inl_prolong_set_31_3 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_prolong_set_31_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_88!(__inl_prolong_set_31_3, e1, par1, u0)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb1 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_89!(e1, lst1, nb1)
            __inl_add_to_33_3 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_add_to_33_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_90!(__inl_add_to_33_3, e1, u1)
            for sc5 = 1:nu2
                begin
                    __inl_cheb_sweep_34_18 = 1816
                    __inl_cheb_sweep_34_19 = 1002
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_34_3 = lmax[2]
                            lmin_cheb_sweep_c34 = __inl_cheb_sweep_34_3 / cratio
                            theta_cheb_sweep_c34 = 0.5 * (__inl_cheb_sweep_34_3 + lmin_cheb_sweep_c34)
                            delta_cheb_sweep_c34 = 0.5 * (__inl_cheb_sweep_34_3 - lmin_cheb_sweep_c34)
                            sig_cheb_sweep_c34 = theta_cheb_sweep_c34 / delta_cheb_sweep_c34
                            rho_cheb_sweep_c34 = 1.0 / sig_cheb_sweep_c34
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_34_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_91!(__inl_cheb_sweep_34_19, a, m1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_34_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_92!(__inl_cheb_sweep_34_18, area1, b, c2v1, gx1, gy1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_34_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_93!(__inl_cheb_sweep_34_19, f1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb1 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_94!(lst1, nb1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_34_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_95!(__inl_cheb_sweep_34_19, dg1, e1, r1, theta_cheb_sweep_c34, u1)
                for j_cheb_sweep_c34 = 2:cdeg
                    rho1_cheb_sweep_c34 = 1.0 / (2.0sig_cheb_sweep_c34 - rho_cheb_sweep_c34)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_34_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_96!(__inl_cheb_sweep_34_19, a, m1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_34_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_97!(__inl_cheb_sweep_34_18, area1, b, c2v1, gx1, gy1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_34_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_98!(__inl_cheb_sweep_34_19, f1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb1 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_99!(lst1, nb1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_34_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_100!(__inl_cheb_sweep_34_19, delta_cheb_sweep_c34, dg1, e1, r1, rho1_cheb_sweep_c34, rho_cheb_sweep_c34, u1)
                    rho_cheb_sweep_c34 = rho1_cheb_sweep_c34
                end
            end
            __inl_prolong_set_35_3 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_prolong_set_35_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_101!(__inl_prolong_set_35_3, e2, par2, u1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_102!(e2, lst2, nb2)
            __inl_add_to_37_3 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_add_to_37_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_103!(__inl_add_to_37_3, e2, u2)
            for sc6 = 1:nu2
                begin
                    __inl_cheb_sweep_38_18 = 7264
                    __inl_cheb_sweep_38_19 = 3820
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_38_3 = lmax[3]
                            lmin_cheb_sweep_c38 = __inl_cheb_sweep_38_3 / cratio
                            theta_cheb_sweep_c38 = 0.5 * (__inl_cheb_sweep_38_3 + lmin_cheb_sweep_c38)
                            delta_cheb_sweep_c38 = 0.5 * (__inl_cheb_sweep_38_3 - lmin_cheb_sweep_c38)
                            sig_cheb_sweep_c38 = theta_cheb_sweep_c38 / delta_cheb_sweep_c38
                            rho_cheb_sweep_c38 = 1.0 / sig_cheb_sweep_c38
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_38_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_104!(__inl_cheb_sweep_38_19, a, m2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_38_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_105!(__inl_cheb_sweep_38_18, area2, b, c2v2, gx2, gy2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_38_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_106!(__inl_cheb_sweep_38_19, f2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_107!(lst2, nb2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_38_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_108!(__inl_cheb_sweep_38_19, dg2, e2, r2, theta_cheb_sweep_c38, u2)
                for j_cheb_sweep_c38 = 2:cdeg
                    rho1_cheb_sweep_c38 = 1.0 / (2.0sig_cheb_sweep_c38 - rho_cheb_sweep_c38)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_38_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_109!(__inl_cheb_sweep_38_19, a, m2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_38_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_110!(__inl_cheb_sweep_38_18, area2, b, c2v2, gx2, gy2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_38_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_111!(__inl_cheb_sweep_38_19, f2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_112!(lst2, nb2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_38_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_113!(__inl_cheb_sweep_38_19, delta_cheb_sweep_c38, dg2, e2, r2, rho1_cheb_sweep_c38, rho_cheb_sweep_c38, u2)
                    rho_cheb_sweep_c38 = rho1_cheb_sweep_c38
                end
            end
            __inl_prolong_set_39_3 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_prolong_set_39_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_114!(__inl_prolong_set_39_3, e3, par3, u2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_115!(e3, lst3, nb3)
            __inl_add_to_41_3 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_add_to_41_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_116!(__inl_add_to_41_3, e3, u3)
            for sc7 = 1:nu2
                begin
                    __inl_cheb_sweep_42_18 = 29056
                    __inl_cheb_sweep_42_19 = 14904
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_42_3 = lmax[4]
                            lmin_cheb_sweep_c42 = __inl_cheb_sweep_42_3 / cratio
                            theta_cheb_sweep_c42 = 0.5 * (__inl_cheb_sweep_42_3 + lmin_cheb_sweep_c42)
                            delta_cheb_sweep_c42 = 0.5 * (__inl_cheb_sweep_42_3 - lmin_cheb_sweep_c42)
                            sig_cheb_sweep_c42 = theta_cheb_sweep_c42 / delta_cheb_sweep_c42
                            rho_cheb_sweep_c42 = 1.0 / sig_cheb_sweep_c42
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_42_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_117!(__inl_cheb_sweep_42_19, a, m3, r3, u3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_42_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_118!(__inl_cheb_sweep_42_18, area3, b, c2v3, gx3, gy3, r3, u3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_42_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_119!(__inl_cheb_sweep_42_19, f3, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_120!(lst3, nb3, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_42_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_121!(__inl_cheb_sweep_42_19, dg3, e3, r3, theta_cheb_sweep_c42, u3)
                for j_cheb_sweep_c42 = 2:cdeg
                    rho1_cheb_sweep_c42 = 1.0 / (2.0sig_cheb_sweep_c42 - rho_cheb_sweep_c42)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_42_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_122!(__inl_cheb_sweep_42_19, a, m3, r3, u3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_42_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_123!(__inl_cheb_sweep_42_18, area3, b, c2v3, gx3, gy3, r3, u3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_42_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_124!(__inl_cheb_sweep_42_19, f3, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_125!(lst3, nb3, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_42_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_126!(__inl_cheb_sweep_42_19, delta_cheb_sweep_c42, dg3, e3, r3, rho1_cheb_sweep_c42, rho_cheb_sweep_c42, u3)
                    rho_cheb_sweep_c42 = rho1_cheb_sweep_c42
                end
            end
            __inl_prolong_set_43_3 = 58864
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_prolong_set_43_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_127!(__inl_prolong_set_43_3, e4, par4, u3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_128!(e4, lst4, nb4)
            __inl_add_to_45_3 = 58864
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_add_to_45_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_129!(__inl_add_to_45_3, e4, u4)
            for sc8 = 1:nu2
                begin
                    __inl_cheb_sweep_46_18 = 116224
                    __inl_cheb_sweep_46_19 = 58864
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_46_3 = lmax[5]
                            lmin_cheb_sweep_c46 = __inl_cheb_sweep_46_3 / cratio
                            theta_cheb_sweep_c46 = 0.5 * (__inl_cheb_sweep_46_3 + lmin_cheb_sweep_c46)
                            delta_cheb_sweep_c46 = 0.5 * (__inl_cheb_sweep_46_3 - lmin_cheb_sweep_c46)
                            sig_cheb_sweep_c46 = theta_cheb_sweep_c46 / delta_cheb_sweep_c46
                            rho_cheb_sweep_c46 = 1.0 / sig_cheb_sweep_c46
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_46_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_130!(__inl_cheb_sweep_46_19, a, m4, r4, u4)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_46_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_131!(__inl_cheb_sweep_46_18, area4, b, c2v4, gx4, gy4, r4, u4)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_46_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_132!(__inl_cheb_sweep_46_19, f4, r4)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_133!(lst4, nb4, r4)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_46_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_134!(__inl_cheb_sweep_46_19, dg4, e4, r4, theta_cheb_sweep_c46, u4)
                for j_cheb_sweep_c46 = 2:cdeg
                    rho1_cheb_sweep_c46 = 1.0 / (2.0sig_cheb_sweep_c46 - rho_cheb_sweep_c46)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_46_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_135!(__inl_cheb_sweep_46_19, a, m4, r4, u4)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_46_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_136!(__inl_cheb_sweep_46_18, area4, b, c2v4, gx4, gy4, r4, u4)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_46_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_137!(__inl_cheb_sweep_46_19, f4, r4)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_138!(lst4, nb4, r4)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_46_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_139!(__inl_cheb_sweep_46_19, delta_cheb_sweep_c46, dg4, e4, r4, rho1_cheb_sweep_c46, rho_cheb_sweep_c46, u4)
                    rho_cheb_sweep_c46 = rho1_cheb_sweep_c46
                end
            end
            __inl_residual_set_47_12 = 116224
            __inl_residual_set_47_13 = 58864
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_47_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_140!(__inl_residual_set_47_13, a, m4, r4, u4)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_47_12 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_141!(__inl_residual_set_47_12, area4, b, c2v4, gx4, gy4, r4, u4)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_47_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_142!(__inl_residual_set_47_13, f4, r4)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_143!(lst4, nb4, r4)
            begin
                __inl_sqnorm_set_48_2 = 58864
                @cuda threads = 1 blocks = 1 cuda_glue_mg_solve_4!(rnv)
            end
            if div(__inl_sqnorm_set_48_2 - 1, 1) + 1 < 32768
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_sqnorm_set_48_2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_144!(__inl_sqnorm_set_48_2, r4, rnv)
            else
                @cuda threads = nthread_per_block blocks = min(max(1, Base.cld(div(__inl_sqnorm_set_48_2 - 1, 1) + 1, nthread_per_block)), 1024) cuda_kernel_mg_solve_145!(__inl_sqnorm_set_48_2, r4, rnv)
            end
            begin
                CUDA.@allowscalar begin
                        rn = rnv[1]
                    end
                @cuda threads = 1 blocks = 1 cuda_glue_mg_solve_5!(niter)
            end
        end
    end
    return nothing
end
