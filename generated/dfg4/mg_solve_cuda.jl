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

function cuda_kernel_mg_solve_5!(f3, lst3, nb3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb3 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c5 = 1 + (__tid - 1)
            v_zero_at_c5 = lst3[k_zero_at_c5]
            f3[v_zero_at_c5] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_6!(__inl_sqnorm_set_6_2, f3, rnv)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_sqnorm_set_6_2 - 1, 1) + 1
                return nothing
            end
            i_sqnorm_set_c6 = 1 + (__tid - 1)
            __stade_wa_add!(rnv, 1, f3[i_sqnorm_set_c6] * f3[i_sqnorm_set_c6])
            return nothing
        end
end

function cuda_kernel_mg_solve_7!(__inl_sqnorm_set_6_2, f3, rnv)
    @inbounds begin
            __rb_n = div(__inl_sqnorm_set_6_2 - 1, 1) + 1
            __rb_acc = zero(eltype(rnv))
            __rb_t = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            __rb_stride = (gridDim()).x * (blockDim()).x
            while __rb_t <= __rb_n
                i_sqnorm_set_c6 = 1 + (__rb_t - 1)
                __rb_acc = __rb_acc + oftype(__rb_acc, f3[i_sqnorm_set_c6] * f3[i_sqnorm_set_c6])
                __rb_t = __rb_t + __rb_stride
            end
            __rb_acc = __stade_rb_sum(__rb_acc)
            if (threadIdx()).x == 1
                CUDA.@atomic rnv[1] += __rb_acc
            end
            return nothing
        end
end

function cuda_kernel_mg_solve_8!(__inl_residual_set_7_13, a, m3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_7_13 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c7 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c7] = a * m3[i_helm_apply_c1_residual_set_c7] * u3[i_helm_apply_c1_residual_set_c7]
            return nothing
        end
end

function cuda_kernel_mg_solve_9!(__inl_residual_set_7_12, area3, b, c2v3, gx3, gy3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_7_12 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c7 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c7 = c2v3[c_helm_apply_c1_residual_set_c7, 1]
            n2_helm_apply_c1_residual_set_c7 = c2v3[c_helm_apply_c1_residual_set_c7, 2]
            n3_helm_apply_c1_residual_set_c7 = c2v3[c_helm_apply_c1_residual_set_c7, 3]
            ux_helm_apply_c1_residual_set_c7 = gx3[c_helm_apply_c1_residual_set_c7, 1] * u3[n1_helm_apply_c1_residual_set_c7] + gx3[c_helm_apply_c1_residual_set_c7, 2] * u3[n2_helm_apply_c1_residual_set_c7] + gx3[c_helm_apply_c1_residual_set_c7, 3] * u3[n3_helm_apply_c1_residual_set_c7]
            uy_helm_apply_c1_residual_set_c7 = gy3[c_helm_apply_c1_residual_set_c7, 1] * u3[n1_helm_apply_c1_residual_set_c7] + gy3[c_helm_apply_c1_residual_set_c7, 2] * u3[n2_helm_apply_c1_residual_set_c7] + gy3[c_helm_apply_c1_residual_set_c7, 3] * u3[n3_helm_apply_c1_residual_set_c7]
            w_helm_apply_c1_residual_set_c7 = b * area3[c_helm_apply_c1_residual_set_c7]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c7, w_helm_apply_c1_residual_set_c7 * (gx3[c_helm_apply_c1_residual_set_c7, 1] * ux_helm_apply_c1_residual_set_c7 + gy3[c_helm_apply_c1_residual_set_c7, 1] * uy_helm_apply_c1_residual_set_c7))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c7, w_helm_apply_c1_residual_set_c7 * (gx3[c_helm_apply_c1_residual_set_c7, 2] * ux_helm_apply_c1_residual_set_c7 + gy3[c_helm_apply_c1_residual_set_c7, 2] * uy_helm_apply_c1_residual_set_c7))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c7, w_helm_apply_c1_residual_set_c7 * (gx3[c_helm_apply_c1_residual_set_c7, 3] * ux_helm_apply_c1_residual_set_c7 + gy3[c_helm_apply_c1_residual_set_c7, 3] * uy_helm_apply_c1_residual_set_c7))
            return nothing
        end
end

function cuda_kernel_mg_solve_10!(__inl_residual_set_7_13, f3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_7_13 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c7 = 1 + (__tid - 1)
            r3[i_residual_set_c7] = f3[i_residual_set_c7] - r3[i_residual_set_c7]
            return nothing
        end
end

function cuda_kernel_mg_solve_11!(lst3, nb3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb3 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c7 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c7 = lst3[k_zero_at_c2_residual_set_c7]
            r3[v_zero_at_c2_residual_set_c7] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_12!(__inl_sqnorm_set_8_2, r3, rnv)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_sqnorm_set_8_2 - 1, 1) + 1
                return nothing
            end
            i_sqnorm_set_c8 = 1 + (__tid - 1)
            __stade_wa_add!(rnv, 1, r3[i_sqnorm_set_c8] * r3[i_sqnorm_set_c8])
            return nothing
        end
end

function cuda_kernel_mg_solve_13!(__inl_sqnorm_set_8_2, r3, rnv)
    @inbounds begin
            __rb_n = div(__inl_sqnorm_set_8_2 - 1, 1) + 1
            __rb_acc = zero(eltype(rnv))
            __rb_t = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            __rb_stride = (gridDim()).x * (blockDim()).x
            while __rb_t <= __rb_n
                i_sqnorm_set_c8 = 1 + (__rb_t - 1)
                __rb_acc = __rb_acc + oftype(__rb_acc, r3[i_sqnorm_set_c8] * r3[i_sqnorm_set_c8])
                __rb_t = __rb_t + __rb_stride
            end
            __rb_acc = __stade_rb_sum(__rb_acc)
            if (threadIdx()).x == 1
                CUDA.@atomic rnv[1] += __rb_acc
            end
            return nothing
        end
end

function cuda_kernel_mg_solve_14!(__inl_cheb_sweep_9_19, a, m3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c9 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9] = a * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9] * u3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c9]
            return nothing
        end
end

function cuda_kernel_mg_solve_15!(__inl_cheb_sweep_9_18, area3, b, c2v3, gx3, gy3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c9 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 1] * u3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 2] * u3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 3] * u3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 1] * u3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 2] * u3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 3] * u3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c9 = b * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c9, w_helm_apply_c1_residual_set_c1_cheb_sweep_c9 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c9, w_helm_apply_c1_residual_set_c1_cheb_sweep_c9 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c9, w_helm_apply_c1_residual_set_c1_cheb_sweep_c9 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c9 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c9, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c9))
            return nothing
        end
end

function cuda_kernel_mg_solve_16!(__inl_cheb_sweep_9_19, f3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c9 = 1 + (__tid - 1)
            r3[i_residual_set_c1_cheb_sweep_c9] = f3[i_residual_set_c1_cheb_sweep_c9] - r3[i_residual_set_c1_cheb_sweep_c9]
            return nothing
        end
end

function cuda_kernel_mg_solve_17!(lst3, nb3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb3 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c9 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c9 = lst3[k_zero_at_c2_residual_set_c1_cheb_sweep_c9]
            r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c9] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_18!(__inl_cheb_sweep_9_19, dg3, e3, r3, theta_cheb_sweep_c9, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c9 = 1 + (__tid - 1)
            e3[i_cheb_sweep_c9] = r3[i_cheb_sweep_c9] / (dg3[i_cheb_sweep_c9] * theta_cheb_sweep_c9)
            u3[i_cheb_sweep_c9] = u3[i_cheb_sweep_c9] + e3[i_cheb_sweep_c9]
            return nothing
        end
end

function cuda_kernel_mg_solve_19!(__inl_cheb_sweep_9_19, a, m3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c9 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9] = a * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9] * u3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c9]
            return nothing
        end
end

function cuda_kernel_mg_solve_20!(__inl_cheb_sweep_9_18, area3, b, c2v3, gx3, gy3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c9 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 1] * u3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 2] * u3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 3] * u3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 1] * u3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 2] * u3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 3] * u3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c9 = b * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c9, w_helm_apply_c1_residual_set_c2_cheb_sweep_c9 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c9, w_helm_apply_c1_residual_set_c2_cheb_sweep_c9 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c9, w_helm_apply_c1_residual_set_c2_cheb_sweep_c9 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c9 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c9, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c9))
            return nothing
        end
end

function cuda_kernel_mg_solve_21!(__inl_cheb_sweep_9_19, f3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c9 = 1 + (__tid - 1)
            r3[i_residual_set_c2_cheb_sweep_c9] = f3[i_residual_set_c2_cheb_sweep_c9] - r3[i_residual_set_c2_cheb_sweep_c9]
            return nothing
        end
end

function cuda_kernel_mg_solve_22!(lst3, nb3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb3 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c9 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c9 = lst3[k_zero_at_c2_residual_set_c2_cheb_sweep_c9]
            r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c9] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_23!(__inl_cheb_sweep_9_19, delta_cheb_sweep_c9, dg3, e3, r3, rho1_cheb_sweep_c9, rho_cheb_sweep_c9, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_9_19 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c9 = 1 + (__tid - 1)
            e3[i2_cheb_sweep_c9] = rho1_cheb_sweep_c9 * rho_cheb_sweep_c9 * e3[i2_cheb_sweep_c9] + (((2.0rho1_cheb_sweep_c9) / delta_cheb_sweep_c9) * r3[i2_cheb_sweep_c9]) / dg3[i2_cheb_sweep_c9]
            u3[i2_cheb_sweep_c9] = u3[i2_cheb_sweep_c9] + e3[i2_cheb_sweep_c9]
            return nothing
        end
end

function cuda_kernel_mg_solve_24!(__inl_residual_set_10_13, a, m3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_10_13 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c10 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c10] = a * m3[i_helm_apply_c1_residual_set_c10] * u3[i_helm_apply_c1_residual_set_c10]
            return nothing
        end
end

function cuda_kernel_mg_solve_25!(__inl_residual_set_10_12, area3, b, c2v3, gx3, gy3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_10_12 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c10 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c10 = c2v3[c_helm_apply_c1_residual_set_c10, 1]
            n2_helm_apply_c1_residual_set_c10 = c2v3[c_helm_apply_c1_residual_set_c10, 2]
            n3_helm_apply_c1_residual_set_c10 = c2v3[c_helm_apply_c1_residual_set_c10, 3]
            ux_helm_apply_c1_residual_set_c10 = gx3[c_helm_apply_c1_residual_set_c10, 1] * u3[n1_helm_apply_c1_residual_set_c10] + gx3[c_helm_apply_c1_residual_set_c10, 2] * u3[n2_helm_apply_c1_residual_set_c10] + gx3[c_helm_apply_c1_residual_set_c10, 3] * u3[n3_helm_apply_c1_residual_set_c10]
            uy_helm_apply_c1_residual_set_c10 = gy3[c_helm_apply_c1_residual_set_c10, 1] * u3[n1_helm_apply_c1_residual_set_c10] + gy3[c_helm_apply_c1_residual_set_c10, 2] * u3[n2_helm_apply_c1_residual_set_c10] + gy3[c_helm_apply_c1_residual_set_c10, 3] * u3[n3_helm_apply_c1_residual_set_c10]
            w_helm_apply_c1_residual_set_c10 = b * area3[c_helm_apply_c1_residual_set_c10]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c10, w_helm_apply_c1_residual_set_c10 * (gx3[c_helm_apply_c1_residual_set_c10, 1] * ux_helm_apply_c1_residual_set_c10 + gy3[c_helm_apply_c1_residual_set_c10, 1] * uy_helm_apply_c1_residual_set_c10))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c10, w_helm_apply_c1_residual_set_c10 * (gx3[c_helm_apply_c1_residual_set_c10, 2] * ux_helm_apply_c1_residual_set_c10 + gy3[c_helm_apply_c1_residual_set_c10, 2] * uy_helm_apply_c1_residual_set_c10))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c10, w_helm_apply_c1_residual_set_c10 * (gx3[c_helm_apply_c1_residual_set_c10, 3] * ux_helm_apply_c1_residual_set_c10 + gy3[c_helm_apply_c1_residual_set_c10, 3] * uy_helm_apply_c1_residual_set_c10))
            return nothing
        end
end

function cuda_kernel_mg_solve_26!(__inl_residual_set_10_13, f3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_10_13 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c10 = 1 + (__tid - 1)
            r3[i_residual_set_c10] = f3[i_residual_set_c10] - r3[i_residual_set_c10]
            return nothing
        end
end

function cuda_kernel_mg_solve_27!(lst3, nb3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb3 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c10 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c10 = lst3[k_zero_at_c2_residual_set_c10]
            r3[v_zero_at_c2_residual_set_c10] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_28!(__inl_restrict_to_11_4, f2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_11_4 - 1, 1) + 1
                return nothing
            end
            j_restrict_to_c11 = 1 + (__tid - 1)
            f2[j_restrict_to_c11] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_29!(__inl_restrict_to_11_3, f2, par3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_11_3 - 1, 1) + 1
                return nothing
            end
            i_restrict_to_c11 = 1 + (__tid - 1)
            p1_restrict_to_c11 = par3[i_restrict_to_c11, 1]
            p2_restrict_to_c11 = par3[i_restrict_to_c11, 2]
            h_restrict_to_c11 = 0.5 * r3[i_restrict_to_c11]
            __stade_wa_add!(f2, p1_restrict_to_c11, h_restrict_to_c11)
            __stade_wa_add!(f2, p2_restrict_to_c11, h_restrict_to_c11)
            return nothing
        end
end

function cuda_kernel_mg_solve_30!(f2, lst2, nb2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb2 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c12 = 1 + (__tid - 1)
            v_zero_at_c12 = lst2[k_zero_at_c12]
            f2[v_zero_at_c12] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_31!(__inl_fill_zero_13_2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_fill_zero_13_2 - 1, 1) + 1
                return nothing
            end
            i_fill_zero_c13 = 1 + (__tid - 1)
            u2[i_fill_zero_c13] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_32!(__inl_cheb_sweep_14_19, a, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c14 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14] = a * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c14]
            return nothing
        end
end

function cuda_kernel_mg_solve_33!(__inl_cheb_sweep_14_18, area2, b, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c14 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c14 = b * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c14, w_helm_apply_c1_residual_set_c1_cheb_sweep_c14 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c14, w_helm_apply_c1_residual_set_c1_cheb_sweep_c14 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c14, w_helm_apply_c1_residual_set_c1_cheb_sweep_c14 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c14 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c14, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c14))
            return nothing
        end
end

function cuda_kernel_mg_solve_34!(__inl_cheb_sweep_14_19, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c14 = 1 + (__tid - 1)
            r2[i_residual_set_c1_cheb_sweep_c14] = f2[i_residual_set_c1_cheb_sweep_c14] - r2[i_residual_set_c1_cheb_sweep_c14]
            return nothing
        end
end

function cuda_kernel_mg_solve_35!(lst2, nb2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb2 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c14 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c14 = lst2[k_zero_at_c2_residual_set_c1_cheb_sweep_c14]
            r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c14] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_36!(__inl_cheb_sweep_14_19, dg2, e2, r2, theta_cheb_sweep_c14, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c14 = 1 + (__tid - 1)
            e2[i_cheb_sweep_c14] = r2[i_cheb_sweep_c14] / (dg2[i_cheb_sweep_c14] * theta_cheb_sweep_c14)
            u2[i_cheb_sweep_c14] = u2[i_cheb_sweep_c14] + e2[i_cheb_sweep_c14]
            return nothing
        end
end

function cuda_kernel_mg_solve_37!(__inl_cheb_sweep_14_19, a, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c14 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14] = a * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c14]
            return nothing
        end
end

function cuda_kernel_mg_solve_38!(__inl_cheb_sweep_14_18, area2, b, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c14 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c14 = b * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c14, w_helm_apply_c1_residual_set_c2_cheb_sweep_c14 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c14, w_helm_apply_c1_residual_set_c2_cheb_sweep_c14 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c14, w_helm_apply_c1_residual_set_c2_cheb_sweep_c14 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c14 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c14, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c14))
            return nothing
        end
end

function cuda_kernel_mg_solve_39!(__inl_cheb_sweep_14_19, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c14 = 1 + (__tid - 1)
            r2[i_residual_set_c2_cheb_sweep_c14] = f2[i_residual_set_c2_cheb_sweep_c14] - r2[i_residual_set_c2_cheb_sweep_c14]
            return nothing
        end
end

function cuda_kernel_mg_solve_40!(lst2, nb2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb2 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c14 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c14 = lst2[k_zero_at_c2_residual_set_c2_cheb_sweep_c14]
            r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c14] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_41!(__inl_cheb_sweep_14_19, delta_cheb_sweep_c14, dg2, e2, r2, rho1_cheb_sweep_c14, rho_cheb_sweep_c14, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_14_19 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c14 = 1 + (__tid - 1)
            e2[i2_cheb_sweep_c14] = rho1_cheb_sweep_c14 * rho_cheb_sweep_c14 * e2[i2_cheb_sweep_c14] + (((2.0rho1_cheb_sweep_c14) / delta_cheb_sweep_c14) * r2[i2_cheb_sweep_c14]) / dg2[i2_cheb_sweep_c14]
            u2[i2_cheb_sweep_c14] = u2[i2_cheb_sweep_c14] + e2[i2_cheb_sweep_c14]
            return nothing
        end
end

function cuda_kernel_mg_solve_42!(__inl_residual_set_15_13, a, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_15_13 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c15 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c15] = a * m2[i_helm_apply_c1_residual_set_c15] * u2[i_helm_apply_c1_residual_set_c15]
            return nothing
        end
end

function cuda_kernel_mg_solve_43!(__inl_residual_set_15_12, area2, b, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_15_12 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c15 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c15 = c2v2[c_helm_apply_c1_residual_set_c15, 1]
            n2_helm_apply_c1_residual_set_c15 = c2v2[c_helm_apply_c1_residual_set_c15, 2]
            n3_helm_apply_c1_residual_set_c15 = c2v2[c_helm_apply_c1_residual_set_c15, 3]
            ux_helm_apply_c1_residual_set_c15 = gx2[c_helm_apply_c1_residual_set_c15, 1] * u2[n1_helm_apply_c1_residual_set_c15] + gx2[c_helm_apply_c1_residual_set_c15, 2] * u2[n2_helm_apply_c1_residual_set_c15] + gx2[c_helm_apply_c1_residual_set_c15, 3] * u2[n3_helm_apply_c1_residual_set_c15]
            uy_helm_apply_c1_residual_set_c15 = gy2[c_helm_apply_c1_residual_set_c15, 1] * u2[n1_helm_apply_c1_residual_set_c15] + gy2[c_helm_apply_c1_residual_set_c15, 2] * u2[n2_helm_apply_c1_residual_set_c15] + gy2[c_helm_apply_c1_residual_set_c15, 3] * u2[n3_helm_apply_c1_residual_set_c15]
            w_helm_apply_c1_residual_set_c15 = b * area2[c_helm_apply_c1_residual_set_c15]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c15, w_helm_apply_c1_residual_set_c15 * (gx2[c_helm_apply_c1_residual_set_c15, 1] * ux_helm_apply_c1_residual_set_c15 + gy2[c_helm_apply_c1_residual_set_c15, 1] * uy_helm_apply_c1_residual_set_c15))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c15, w_helm_apply_c1_residual_set_c15 * (gx2[c_helm_apply_c1_residual_set_c15, 2] * ux_helm_apply_c1_residual_set_c15 + gy2[c_helm_apply_c1_residual_set_c15, 2] * uy_helm_apply_c1_residual_set_c15))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c15, w_helm_apply_c1_residual_set_c15 * (gx2[c_helm_apply_c1_residual_set_c15, 3] * ux_helm_apply_c1_residual_set_c15 + gy2[c_helm_apply_c1_residual_set_c15, 3] * uy_helm_apply_c1_residual_set_c15))
            return nothing
        end
end

function cuda_kernel_mg_solve_44!(__inl_residual_set_15_13, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_15_13 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c15 = 1 + (__tid - 1)
            r2[i_residual_set_c15] = f2[i_residual_set_c15] - r2[i_residual_set_c15]
            return nothing
        end
end

function cuda_kernel_mg_solve_45!(lst2, nb2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb2 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c15 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c15 = lst2[k_zero_at_c2_residual_set_c15]
            r2[v_zero_at_c2_residual_set_c15] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_46!(__inl_restrict_to_16_4, f1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_16_4 - 1, 1) + 1
                return nothing
            end
            j_restrict_to_c16 = 1 + (__tid - 1)
            f1[j_restrict_to_c16] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_47!(__inl_restrict_to_16_3, f1, par2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_16_3 - 1, 1) + 1
                return nothing
            end
            i_restrict_to_c16 = 1 + (__tid - 1)
            p1_restrict_to_c16 = par2[i_restrict_to_c16, 1]
            p2_restrict_to_c16 = par2[i_restrict_to_c16, 2]
            h_restrict_to_c16 = 0.5 * r2[i_restrict_to_c16]
            __stade_wa_add!(f1, p1_restrict_to_c16, h_restrict_to_c16)
            __stade_wa_add!(f1, p2_restrict_to_c16, h_restrict_to_c16)
            return nothing
        end
end

function cuda_kernel_mg_solve_48!(f1, lst1, nb1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb1 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c17 = 1 + (__tid - 1)
            v_zero_at_c17 = lst1[k_zero_at_c17]
            f1[v_zero_at_c17] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_49!(__inl_fill_zero_18_2, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_fill_zero_18_2 - 1, 1) + 1
                return nothing
            end
            i_fill_zero_c18 = 1 + (__tid - 1)
            u1[i_fill_zero_c18] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_50!(__inl_cheb_sweep_19_19, a, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c19 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19] = a * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c19]
            return nothing
        end
end

function cuda_kernel_mg_solve_51!(__inl_cheb_sweep_19_18, area1, b, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c19 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c19 = b * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c19, w_helm_apply_c1_residual_set_c1_cheb_sweep_c19 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c19, w_helm_apply_c1_residual_set_c1_cheb_sweep_c19 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c19, w_helm_apply_c1_residual_set_c1_cheb_sweep_c19 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c19 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c19, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c19))
            return nothing
        end
end

function cuda_kernel_mg_solve_52!(__inl_cheb_sweep_19_19, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c19 = 1 + (__tid - 1)
            r1[i_residual_set_c1_cheb_sweep_c19] = f1[i_residual_set_c1_cheb_sweep_c19] - r1[i_residual_set_c1_cheb_sweep_c19]
            return nothing
        end
end

function cuda_kernel_mg_solve_53!(lst1, nb1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb1 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c19 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c19 = lst1[k_zero_at_c2_residual_set_c1_cheb_sweep_c19]
            r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c19] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_54!(__inl_cheb_sweep_19_19, dg1, e1, r1, theta_cheb_sweep_c19, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c19 = 1 + (__tid - 1)
            e1[i_cheb_sweep_c19] = r1[i_cheb_sweep_c19] / (dg1[i_cheb_sweep_c19] * theta_cheb_sweep_c19)
            u1[i_cheb_sweep_c19] = u1[i_cheb_sweep_c19] + e1[i_cheb_sweep_c19]
            return nothing
        end
end

function cuda_kernel_mg_solve_55!(__inl_cheb_sweep_19_19, a, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c19 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19] = a * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c19]
            return nothing
        end
end

function cuda_kernel_mg_solve_56!(__inl_cheb_sweep_19_18, area1, b, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c19 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c19 = b * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c19, w_helm_apply_c1_residual_set_c2_cheb_sweep_c19 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c19, w_helm_apply_c1_residual_set_c2_cheb_sweep_c19 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c19, w_helm_apply_c1_residual_set_c2_cheb_sweep_c19 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c19 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c19, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c19))
            return nothing
        end
end

function cuda_kernel_mg_solve_57!(__inl_cheb_sweep_19_19, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c19 = 1 + (__tid - 1)
            r1[i_residual_set_c2_cheb_sweep_c19] = f1[i_residual_set_c2_cheb_sweep_c19] - r1[i_residual_set_c2_cheb_sweep_c19]
            return nothing
        end
end

function cuda_kernel_mg_solve_58!(lst1, nb1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb1 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c19 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c19 = lst1[k_zero_at_c2_residual_set_c2_cheb_sweep_c19]
            r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c19] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_59!(__inl_cheb_sweep_19_19, delta_cheb_sweep_c19, dg1, e1, r1, rho1_cheb_sweep_c19, rho_cheb_sweep_c19, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_19_19 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c19 = 1 + (__tid - 1)
            e1[i2_cheb_sweep_c19] = rho1_cheb_sweep_c19 * rho_cheb_sweep_c19 * e1[i2_cheb_sweep_c19] + (((2.0rho1_cheb_sweep_c19) / delta_cheb_sweep_c19) * r1[i2_cheb_sweep_c19]) / dg1[i2_cheb_sweep_c19]
            u1[i2_cheb_sweep_c19] = u1[i2_cheb_sweep_c19] + e1[i2_cheb_sweep_c19]
            return nothing
        end
end

function cuda_kernel_mg_solve_60!(__inl_residual_set_20_13, a, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_20_13 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c20 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c20] = a * m1[i_helm_apply_c1_residual_set_c20] * u1[i_helm_apply_c1_residual_set_c20]
            return nothing
        end
end

function cuda_kernel_mg_solve_61!(__inl_residual_set_20_12, area1, b, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_20_12 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c20 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c20 = c2v1[c_helm_apply_c1_residual_set_c20, 1]
            n2_helm_apply_c1_residual_set_c20 = c2v1[c_helm_apply_c1_residual_set_c20, 2]
            n3_helm_apply_c1_residual_set_c20 = c2v1[c_helm_apply_c1_residual_set_c20, 3]
            ux_helm_apply_c1_residual_set_c20 = gx1[c_helm_apply_c1_residual_set_c20, 1] * u1[n1_helm_apply_c1_residual_set_c20] + gx1[c_helm_apply_c1_residual_set_c20, 2] * u1[n2_helm_apply_c1_residual_set_c20] + gx1[c_helm_apply_c1_residual_set_c20, 3] * u1[n3_helm_apply_c1_residual_set_c20]
            uy_helm_apply_c1_residual_set_c20 = gy1[c_helm_apply_c1_residual_set_c20, 1] * u1[n1_helm_apply_c1_residual_set_c20] + gy1[c_helm_apply_c1_residual_set_c20, 2] * u1[n2_helm_apply_c1_residual_set_c20] + gy1[c_helm_apply_c1_residual_set_c20, 3] * u1[n3_helm_apply_c1_residual_set_c20]
            w_helm_apply_c1_residual_set_c20 = b * area1[c_helm_apply_c1_residual_set_c20]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c20, w_helm_apply_c1_residual_set_c20 * (gx1[c_helm_apply_c1_residual_set_c20, 1] * ux_helm_apply_c1_residual_set_c20 + gy1[c_helm_apply_c1_residual_set_c20, 1] * uy_helm_apply_c1_residual_set_c20))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c20, w_helm_apply_c1_residual_set_c20 * (gx1[c_helm_apply_c1_residual_set_c20, 2] * ux_helm_apply_c1_residual_set_c20 + gy1[c_helm_apply_c1_residual_set_c20, 2] * uy_helm_apply_c1_residual_set_c20))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c20, w_helm_apply_c1_residual_set_c20 * (gx1[c_helm_apply_c1_residual_set_c20, 3] * ux_helm_apply_c1_residual_set_c20 + gy1[c_helm_apply_c1_residual_set_c20, 3] * uy_helm_apply_c1_residual_set_c20))
            return nothing
        end
end

function cuda_kernel_mg_solve_62!(__inl_residual_set_20_13, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_20_13 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c20 = 1 + (__tid - 1)
            r1[i_residual_set_c20] = f1[i_residual_set_c20] - r1[i_residual_set_c20]
            return nothing
        end
end

function cuda_kernel_mg_solve_63!(lst1, nb1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb1 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c20 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c20 = lst1[k_zero_at_c2_residual_set_c20]
            r1[v_zero_at_c2_residual_set_c20] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_64!(__inl_restrict_to_21_4, f0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_21_4 - 1, 1) + 1
                return nothing
            end
            j_restrict_to_c21 = 1 + (__tid - 1)
            f0[j_restrict_to_c21] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_65!(__inl_restrict_to_21_3, f0, par1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_restrict_to_21_3 - 1, 1) + 1
                return nothing
            end
            i_restrict_to_c21 = 1 + (__tid - 1)
            p1_restrict_to_c21 = par1[i_restrict_to_c21, 1]
            p2_restrict_to_c21 = par1[i_restrict_to_c21, 2]
            h_restrict_to_c21 = 0.5 * r1[i_restrict_to_c21]
            __stade_wa_add!(f0, p1_restrict_to_c21, h_restrict_to_c21)
            __stade_wa_add!(f0, p2_restrict_to_c21, h_restrict_to_c21)
            return nothing
        end
end

function cuda_kernel_mg_solve_66!(f0, lst0, nb0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb0 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c22 = 1 + (__tid - 1)
            v_zero_at_c22 = lst0[k_zero_at_c22]
            f0[v_zero_at_c22] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_67!(__inl_fill_zero_23_2, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_fill_zero_23_2 - 1, 1) + 1
                return nothing
            end
            i_fill_zero_c23 = 1 + (__tid - 1)
            u0[i_fill_zero_c23] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_68!(__inl_dense_solve_24_4, ainv0, f0, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_dense_solve_24_4 - 1, 1) + 1
                return nothing
            end
            i_dense_solve_c24 = 1 + (__tid - 1)
            s_dense_solve_c24 = 0.0
            for j_dense_solve_c24 = 1:__inl_dense_solve_24_4
                s_dense_solve_c24 = s_dense_solve_c24 + ainv0[i_dense_solve_c24, j_dense_solve_c24] * f0[j_dense_solve_c24]
            end
            u0[i_dense_solve_c24] = s_dense_solve_c24
            return nothing
        end
end

function cuda_kernel_mg_solve_69!(__inl_prolong_set_25_3, e1, par1, u0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_prolong_set_25_3 - 1, 1) + 1
                return nothing
            end
            i_prolong_set_c25 = 1 + (__tid - 1)
            p1_prolong_set_c25 = par1[i_prolong_set_c25, 1]
            p2_prolong_set_c25 = par1[i_prolong_set_c25, 2]
            e1[i_prolong_set_c25] = 0.5 * (u0[p1_prolong_set_c25] + u0[p2_prolong_set_c25])
            return nothing
        end
end

function cuda_kernel_mg_solve_70!(e1, lst1, nb1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb1 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c26 = 1 + (__tid - 1)
            v_zero_at_c26 = lst1[k_zero_at_c26]
            e1[v_zero_at_c26] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_71!(__inl_add_to_27_3, e1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_add_to_27_3 - 1, 1) + 1
                return nothing
            end
            i_add_to_c27 = 1 + (__tid - 1)
            u1[i_add_to_c27] = u1[i_add_to_c27] + e1[i_add_to_c27]
            return nothing
        end
end

function cuda_kernel_mg_solve_72!(__inl_cheb_sweep_28_19, a, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c28 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28] = a * m1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28] * u1[i_helm_apply_c1_residual_set_c1_cheb_sweep_c28]
            return nothing
        end
end

function cuda_kernel_mg_solve_73!(__inl_cheb_sweep_28_18, area1, b, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c28 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28 = c2v1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28 = gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28] + gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28 = gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 1] * u1[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 2] * u1[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28] + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 3] * u1[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c28 = b * area1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c28, w_helm_apply_c1_residual_set_c1_cheb_sweep_c28 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c28, w_helm_apply_c1_residual_set_c1_cheb_sweep_c28 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c28, w_helm_apply_c1_residual_set_c1_cheb_sweep_c28 * (gx1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c28 + gy1[c_helm_apply_c1_residual_set_c1_cheb_sweep_c28, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c28))
            return nothing
        end
end

function cuda_kernel_mg_solve_74!(__inl_cheb_sweep_28_19, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c28 = 1 + (__tid - 1)
            r1[i_residual_set_c1_cheb_sweep_c28] = f1[i_residual_set_c1_cheb_sweep_c28] - r1[i_residual_set_c1_cheb_sweep_c28]
            return nothing
        end
end

function cuda_kernel_mg_solve_75!(lst1, nb1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb1 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c28 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c28 = lst1[k_zero_at_c2_residual_set_c1_cheb_sweep_c28]
            r1[v_zero_at_c2_residual_set_c1_cheb_sweep_c28] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_76!(__inl_cheb_sweep_28_19, dg1, e1, r1, theta_cheb_sweep_c28, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c28 = 1 + (__tid - 1)
            e1[i_cheb_sweep_c28] = r1[i_cheb_sweep_c28] / (dg1[i_cheb_sweep_c28] * theta_cheb_sweep_c28)
            u1[i_cheb_sweep_c28] = u1[i_cheb_sweep_c28] + e1[i_cheb_sweep_c28]
            return nothing
        end
end

function cuda_kernel_mg_solve_77!(__inl_cheb_sweep_28_19, a, m1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c28 = 1 + (__tid - 1)
            r1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28] = a * m1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28] * u1[i_helm_apply_c1_residual_set_c2_cheb_sweep_c28]
            return nothing
        end
end

function cuda_kernel_mg_solve_78!(__inl_cheb_sweep_28_18, area1, b, c2v1, gx1, gy1, r1, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c28 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28 = c2v1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28 = gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28] + gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28 = gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 1] * u1[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 2] * u1[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28] + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 3] * u1[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c28 = b * area1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28]
            __stade_wa_add!(r1, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c28, w_helm_apply_c1_residual_set_c2_cheb_sweep_c28 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28))
            __stade_wa_add!(r1, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c28, w_helm_apply_c1_residual_set_c2_cheb_sweep_c28 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28))
            __stade_wa_add!(r1, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c28, w_helm_apply_c1_residual_set_c2_cheb_sweep_c28 * (gx1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c28 + gy1[c_helm_apply_c1_residual_set_c2_cheb_sweep_c28, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c28))
            return nothing
        end
end

function cuda_kernel_mg_solve_79!(__inl_cheb_sweep_28_19, f1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c28 = 1 + (__tid - 1)
            r1[i_residual_set_c2_cheb_sweep_c28] = f1[i_residual_set_c2_cheb_sweep_c28] - r1[i_residual_set_c2_cheb_sweep_c28]
            return nothing
        end
end

function cuda_kernel_mg_solve_80!(lst1, nb1, r1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb1 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c28 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c28 = lst1[k_zero_at_c2_residual_set_c2_cheb_sweep_c28]
            r1[v_zero_at_c2_residual_set_c2_cheb_sweep_c28] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_81!(__inl_cheb_sweep_28_19, delta_cheb_sweep_c28, dg1, e1, r1, rho1_cheb_sweep_c28, rho_cheb_sweep_c28, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_28_19 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c28 = 1 + (__tid - 1)
            e1[i2_cheb_sweep_c28] = rho1_cheb_sweep_c28 * rho_cheb_sweep_c28 * e1[i2_cheb_sweep_c28] + (((2.0rho1_cheb_sweep_c28) / delta_cheb_sweep_c28) * r1[i2_cheb_sweep_c28]) / dg1[i2_cheb_sweep_c28]
            u1[i2_cheb_sweep_c28] = u1[i2_cheb_sweep_c28] + e1[i2_cheb_sweep_c28]
            return nothing
        end
end

function cuda_kernel_mg_solve_82!(__inl_prolong_set_29_3, e2, par2, u1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_prolong_set_29_3 - 1, 1) + 1
                return nothing
            end
            i_prolong_set_c29 = 1 + (__tid - 1)
            p1_prolong_set_c29 = par2[i_prolong_set_c29, 1]
            p2_prolong_set_c29 = par2[i_prolong_set_c29, 2]
            e2[i_prolong_set_c29] = 0.5 * (u1[p1_prolong_set_c29] + u1[p2_prolong_set_c29])
            return nothing
        end
end

function cuda_kernel_mg_solve_83!(e2, lst2, nb2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb2 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c30 = 1 + (__tid - 1)
            v_zero_at_c30 = lst2[k_zero_at_c30]
            e2[v_zero_at_c30] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_84!(__inl_add_to_31_3, e2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_add_to_31_3 - 1, 1) + 1
                return nothing
            end
            i_add_to_c31 = 1 + (__tid - 1)
            u2[i_add_to_c31] = u2[i_add_to_c31] + e2[i_add_to_c31]
            return nothing
        end
end

function cuda_kernel_mg_solve_85!(__inl_cheb_sweep_32_19, a, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c32 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32] = a * m2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32] * u2[i_helm_apply_c1_residual_set_c1_cheb_sweep_c32]
            return nothing
        end
end

function cuda_kernel_mg_solve_86!(__inl_cheb_sweep_32_18, area2, b, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c32 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32 = c2v2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32 = gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32] + gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32 = gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 1] * u2[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 2] * u2[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32] + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 3] * u2[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c32 = b * area2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c32, w_helm_apply_c1_residual_set_c1_cheb_sweep_c32 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c32, w_helm_apply_c1_residual_set_c1_cheb_sweep_c32 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c32, w_helm_apply_c1_residual_set_c1_cheb_sweep_c32 * (gx2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c32 + gy2[c_helm_apply_c1_residual_set_c1_cheb_sweep_c32, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c32))
            return nothing
        end
end

function cuda_kernel_mg_solve_87!(__inl_cheb_sweep_32_19, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c32 = 1 + (__tid - 1)
            r2[i_residual_set_c1_cheb_sweep_c32] = f2[i_residual_set_c1_cheb_sweep_c32] - r2[i_residual_set_c1_cheb_sweep_c32]
            return nothing
        end
end

function cuda_kernel_mg_solve_88!(lst2, nb2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb2 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c32 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c32 = lst2[k_zero_at_c2_residual_set_c1_cheb_sweep_c32]
            r2[v_zero_at_c2_residual_set_c1_cheb_sweep_c32] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_89!(__inl_cheb_sweep_32_19, dg2, e2, r2, theta_cheb_sweep_c32, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c32 = 1 + (__tid - 1)
            e2[i_cheb_sweep_c32] = r2[i_cheb_sweep_c32] / (dg2[i_cheb_sweep_c32] * theta_cheb_sweep_c32)
            u2[i_cheb_sweep_c32] = u2[i_cheb_sweep_c32] + e2[i_cheb_sweep_c32]
            return nothing
        end
end

function cuda_kernel_mg_solve_90!(__inl_cheb_sweep_32_19, a, m2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c32 = 1 + (__tid - 1)
            r2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32] = a * m2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32] * u2[i_helm_apply_c1_residual_set_c2_cheb_sweep_c32]
            return nothing
        end
end

function cuda_kernel_mg_solve_91!(__inl_cheb_sweep_32_18, area2, b, c2v2, gx2, gy2, r2, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c32 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32 = c2v2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32 = gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32] + gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32 = gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 1] * u2[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 2] * u2[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32] + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 3] * u2[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c32 = b * area2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32]
            __stade_wa_add!(r2, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c32, w_helm_apply_c1_residual_set_c2_cheb_sweep_c32 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32))
            __stade_wa_add!(r2, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c32, w_helm_apply_c1_residual_set_c2_cheb_sweep_c32 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32))
            __stade_wa_add!(r2, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c32, w_helm_apply_c1_residual_set_c2_cheb_sweep_c32 * (gx2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c32 + gy2[c_helm_apply_c1_residual_set_c2_cheb_sweep_c32, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c32))
            return nothing
        end
end

function cuda_kernel_mg_solve_92!(__inl_cheb_sweep_32_19, f2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c32 = 1 + (__tid - 1)
            r2[i_residual_set_c2_cheb_sweep_c32] = f2[i_residual_set_c2_cheb_sweep_c32] - r2[i_residual_set_c2_cheb_sweep_c32]
            return nothing
        end
end

function cuda_kernel_mg_solve_93!(lst2, nb2, r2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb2 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c32 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c32 = lst2[k_zero_at_c2_residual_set_c2_cheb_sweep_c32]
            r2[v_zero_at_c2_residual_set_c2_cheb_sweep_c32] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_94!(__inl_cheb_sweep_32_19, delta_cheb_sweep_c32, dg2, e2, r2, rho1_cheb_sweep_c32, rho_cheb_sweep_c32, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_32_19 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c32 = 1 + (__tid - 1)
            e2[i2_cheb_sweep_c32] = rho1_cheb_sweep_c32 * rho_cheb_sweep_c32 * e2[i2_cheb_sweep_c32] + (((2.0rho1_cheb_sweep_c32) / delta_cheb_sweep_c32) * r2[i2_cheb_sweep_c32]) / dg2[i2_cheb_sweep_c32]
            u2[i2_cheb_sweep_c32] = u2[i2_cheb_sweep_c32] + e2[i2_cheb_sweep_c32]
            return nothing
        end
end

function cuda_kernel_mg_solve_95!(__inl_prolong_set_33_3, e3, par3, u2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_prolong_set_33_3 - 1, 1) + 1
                return nothing
            end
            i_prolong_set_c33 = 1 + (__tid - 1)
            p1_prolong_set_c33 = par3[i_prolong_set_c33, 1]
            p2_prolong_set_c33 = par3[i_prolong_set_c33, 2]
            e3[i_prolong_set_c33] = 0.5 * (u2[p1_prolong_set_c33] + u2[p2_prolong_set_c33])
            return nothing
        end
end

function cuda_kernel_mg_solve_96!(e3, lst3, nb3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb3 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c34 = 1 + (__tid - 1)
            v_zero_at_c34 = lst3[k_zero_at_c34]
            e3[v_zero_at_c34] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_97!(__inl_add_to_35_3, e3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_add_to_35_3 - 1, 1) + 1
                return nothing
            end
            i_add_to_c35 = 1 + (__tid - 1)
            u3[i_add_to_c35] = u3[i_add_to_c35] + e3[i_add_to_c35]
            return nothing
        end
end

function cuda_kernel_mg_solve_98!(__inl_cheb_sweep_36_19, a, m3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c1_cheb_sweep_c36 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36] = a * m3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36] * u3[i_helm_apply_c1_residual_set_c1_cheb_sweep_c36]
            return nothing
        end
end

function cuda_kernel_mg_solve_99!(__inl_cheb_sweep_36_18, area3, b, c2v3, gx3, gy3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c1_cheb_sweep_c36 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 1]
            n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 2]
            n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36 = c2v3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 3]
            ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36 = gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 1] * u3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 2] * u3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36] + gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 3] * u3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36]
            uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36 = gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 1] * u3[n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 2] * u3[n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36] + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 3] * u3[n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36]
            w_helm_apply_c1_residual_set_c1_cheb_sweep_c36 = b * area3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c1_cheb_sweep_c36, w_helm_apply_c1_residual_set_c1_cheb_sweep_c36 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 1] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 1] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c1_cheb_sweep_c36, w_helm_apply_c1_residual_set_c1_cheb_sweep_c36 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 2] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 2] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c1_cheb_sweep_c36, w_helm_apply_c1_residual_set_c1_cheb_sweep_c36 * (gx3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 3] * ux_helm_apply_c1_residual_set_c1_cheb_sweep_c36 + gy3[c_helm_apply_c1_residual_set_c1_cheb_sweep_c36, 3] * uy_helm_apply_c1_residual_set_c1_cheb_sweep_c36))
            return nothing
        end
end

function cuda_kernel_mg_solve_100!(__inl_cheb_sweep_36_19, f3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c1_cheb_sweep_c36 = 1 + (__tid - 1)
            r3[i_residual_set_c1_cheb_sweep_c36] = f3[i_residual_set_c1_cheb_sweep_c36] - r3[i_residual_set_c1_cheb_sweep_c36]
            return nothing
        end
end

function cuda_kernel_mg_solve_101!(lst3, nb3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb3 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c1_cheb_sweep_c36 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c1_cheb_sweep_c36 = lst3[k_zero_at_c2_residual_set_c1_cheb_sweep_c36]
            r3[v_zero_at_c2_residual_set_c1_cheb_sweep_c36] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_102!(__inl_cheb_sweep_36_19, dg3, e3, r3, theta_cheb_sweep_c36, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19 - 1, 1) + 1
                return nothing
            end
            i_cheb_sweep_c36 = 1 + (__tid - 1)
            e3[i_cheb_sweep_c36] = r3[i_cheb_sweep_c36] / (dg3[i_cheb_sweep_c36] * theta_cheb_sweep_c36)
            u3[i_cheb_sweep_c36] = u3[i_cheb_sweep_c36] + e3[i_cheb_sweep_c36]
            return nothing
        end
end

function cuda_kernel_mg_solve_103!(__inl_cheb_sweep_36_19, a, m3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c2_cheb_sweep_c36 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36] = a * m3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36] * u3[i_helm_apply_c1_residual_set_c2_cheb_sweep_c36]
            return nothing
        end
end

function cuda_kernel_mg_solve_104!(__inl_cheb_sweep_36_18, area3, b, c2v3, gx3, gy3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_18 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c2_cheb_sweep_c36 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 1]
            n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 2]
            n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36 = c2v3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 3]
            ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36 = gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 1] * u3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 2] * u3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36] + gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 3] * u3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36]
            uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36 = gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 1] * u3[n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 2] * u3[n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36] + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 3] * u3[n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36]
            w_helm_apply_c1_residual_set_c2_cheb_sweep_c36 = b * area3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c2_cheb_sweep_c36, w_helm_apply_c1_residual_set_c2_cheb_sweep_c36 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 1] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 1] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c2_cheb_sweep_c36, w_helm_apply_c1_residual_set_c2_cheb_sweep_c36 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 2] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 2] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c2_cheb_sweep_c36, w_helm_apply_c1_residual_set_c2_cheb_sweep_c36 * (gx3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 3] * ux_helm_apply_c1_residual_set_c2_cheb_sweep_c36 + gy3[c_helm_apply_c1_residual_set_c2_cheb_sweep_c36, 3] * uy_helm_apply_c1_residual_set_c2_cheb_sweep_c36))
            return nothing
        end
end

function cuda_kernel_mg_solve_105!(__inl_cheb_sweep_36_19, f3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c2_cheb_sweep_c36 = 1 + (__tid - 1)
            r3[i_residual_set_c2_cheb_sweep_c36] = f3[i_residual_set_c2_cheb_sweep_c36] - r3[i_residual_set_c2_cheb_sweep_c36]
            return nothing
        end
end

function cuda_kernel_mg_solve_106!(lst3, nb3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb3 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c2_cheb_sweep_c36 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c2_cheb_sweep_c36 = lst3[k_zero_at_c2_residual_set_c2_cheb_sweep_c36]
            r3[v_zero_at_c2_residual_set_c2_cheb_sweep_c36] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_107!(__inl_cheb_sweep_36_19, delta_cheb_sweep_c36, dg3, e3, r3, rho1_cheb_sweep_c36, rho_cheb_sweep_c36, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_cheb_sweep_36_19 - 1, 1) + 1
                return nothing
            end
            i2_cheb_sweep_c36 = 1 + (__tid - 1)
            e3[i2_cheb_sweep_c36] = rho1_cheb_sweep_c36 * rho_cheb_sweep_c36 * e3[i2_cheb_sweep_c36] + (((2.0rho1_cheb_sweep_c36) / delta_cheb_sweep_c36) * r3[i2_cheb_sweep_c36]) / dg3[i2_cheb_sweep_c36]
            u3[i2_cheb_sweep_c36] = u3[i2_cheb_sweep_c36] + e3[i2_cheb_sweep_c36]
            return nothing
        end
end

function cuda_kernel_mg_solve_108!(__inl_residual_set_37_13, a, m3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_37_13 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1_residual_set_c37 = 1 + (__tid - 1)
            r3[i_helm_apply_c1_residual_set_c37] = a * m3[i_helm_apply_c1_residual_set_c37] * u3[i_helm_apply_c1_residual_set_c37]
            return nothing
        end
end

function cuda_kernel_mg_solve_109!(__inl_residual_set_37_12, area3, b, c2v3, gx3, gy3, r3, u3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_37_12 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1_residual_set_c37 = 1 + (__tid - 1)
            n1_helm_apply_c1_residual_set_c37 = c2v3[c_helm_apply_c1_residual_set_c37, 1]
            n2_helm_apply_c1_residual_set_c37 = c2v3[c_helm_apply_c1_residual_set_c37, 2]
            n3_helm_apply_c1_residual_set_c37 = c2v3[c_helm_apply_c1_residual_set_c37, 3]
            ux_helm_apply_c1_residual_set_c37 = gx3[c_helm_apply_c1_residual_set_c37, 1] * u3[n1_helm_apply_c1_residual_set_c37] + gx3[c_helm_apply_c1_residual_set_c37, 2] * u3[n2_helm_apply_c1_residual_set_c37] + gx3[c_helm_apply_c1_residual_set_c37, 3] * u3[n3_helm_apply_c1_residual_set_c37]
            uy_helm_apply_c1_residual_set_c37 = gy3[c_helm_apply_c1_residual_set_c37, 1] * u3[n1_helm_apply_c1_residual_set_c37] + gy3[c_helm_apply_c1_residual_set_c37, 2] * u3[n2_helm_apply_c1_residual_set_c37] + gy3[c_helm_apply_c1_residual_set_c37, 3] * u3[n3_helm_apply_c1_residual_set_c37]
            w_helm_apply_c1_residual_set_c37 = b * area3[c_helm_apply_c1_residual_set_c37]
            __stade_wa_add!(r3, n1_helm_apply_c1_residual_set_c37, w_helm_apply_c1_residual_set_c37 * (gx3[c_helm_apply_c1_residual_set_c37, 1] * ux_helm_apply_c1_residual_set_c37 + gy3[c_helm_apply_c1_residual_set_c37, 1] * uy_helm_apply_c1_residual_set_c37))
            __stade_wa_add!(r3, n2_helm_apply_c1_residual_set_c37, w_helm_apply_c1_residual_set_c37 * (gx3[c_helm_apply_c1_residual_set_c37, 2] * ux_helm_apply_c1_residual_set_c37 + gy3[c_helm_apply_c1_residual_set_c37, 2] * uy_helm_apply_c1_residual_set_c37))
            __stade_wa_add!(r3, n3_helm_apply_c1_residual_set_c37, w_helm_apply_c1_residual_set_c37 * (gx3[c_helm_apply_c1_residual_set_c37, 3] * ux_helm_apply_c1_residual_set_c37 + gy3[c_helm_apply_c1_residual_set_c37, 3] * uy_helm_apply_c1_residual_set_c37))
            return nothing
        end
end

function cuda_kernel_mg_solve_110!(__inl_residual_set_37_13, f3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_residual_set_37_13 - 1, 1) + 1
                return nothing
            end
            i_residual_set_c37 = 1 + (__tid - 1)
            r3[i_residual_set_c37] = f3[i_residual_set_c37] - r3[i_residual_set_c37]
            return nothing
        end
end

function cuda_kernel_mg_solve_111!(lst3, nb3, r3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(nb3 - 1, 1) + 1
                return nothing
            end
            k_zero_at_c2_residual_set_c37 = 1 + (__tid - 1)
            v_zero_at_c2_residual_set_c37 = lst3[k_zero_at_c2_residual_set_c37]
            r3[v_zero_at_c2_residual_set_c37] = 0.0
            return nothing
        end
end

function cuda_kernel_mg_solve_112!(__inl_sqnorm_set_38_2, r3, rnv)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_sqnorm_set_38_2 - 1, 1) + 1
                return nothing
            end
            i_sqnorm_set_c38 = 1 + (__tid - 1)
            __stade_wa_add!(rnv, 1, r3[i_sqnorm_set_c38] * r3[i_sqnorm_set_c38])
            return nothing
        end
end

function cuda_kernel_mg_solve_113!(__inl_sqnorm_set_38_2, r3, rnv)
    @inbounds begin
            __rb_n = div(__inl_sqnorm_set_38_2 - 1, 1) + 1
            __rb_acc = zero(eltype(rnv))
            __rb_t = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            __rb_stride = (gridDim()).x * (blockDim()).x
            while __rb_t <= __rb_n
                i_sqnorm_set_c38 = 1 + (__rb_t - 1)
                __rb_acc = __rb_acc + oftype(__rb_acc, r3[i_sqnorm_set_c38] * r3[i_sqnorm_set_c38])
                __rb_t = __rb_t + __rb_stride
            end
            __rb_acc = __stade_rb_sum(__rb_acc)
            if (threadIdx()).x == 1
                CUDA.@atomic rnv[1] += __rb_acc
            end
            return nothing
        end
end

function cuda_kernel_mg_solve_68_s!(__inl_dense_solve_24_4, ainv0, f0, u0)
    @inbounds begin
            __jx = (threadIdx()).y
            __ly = (threadIdx()).x
            __tidr = ((blockIdx()).x - 1) * 16 + __jx
            __act = __tidr <= div(__inl_dense_solve_24_4 - 1, 1) + 1
            __tid = min(__tidr, div(__inl_dense_solve_24_4 - 1, 1) + 1)
            __shr = CuDynamicSharedArray(Float64, 512)
            i_dense_solve_c24 = 1 + (__tid - 1)
            s_dense_solve_c24 = 0.0
            __p_s_dense_solve_c24 = zero(s_dense_solve_c24)
            for j_dense_solve_c24 = 1 + (__ly - 1):32:__inl_dense_solve_24_4
                __p_s_dense_solve_c24 = __p_s_dense_solve_c24 + ainv0[i_dense_solve_c24, j_dense_solve_c24] * f0[j_dense_solve_c24]
            end
            __shr[0 + (__jx - 1) * 32 + __ly] = __p_s_dense_solve_c24
            sync_threads()
            s_dense_solve_c24 = s_dense_solve_c24 + (((((((((((((((((((((((((((((((__shr[1 + (__jx - 1) * 32] + __shr[2 + (__jx - 1) * 32]) + __shr[3 + (__jx - 1) * 32]) + __shr[4 + (__jx - 1) * 32]) + __shr[5 + (__jx - 1) * 32]) + __shr[6 + (__jx - 1) * 32]) + __shr[7 + (__jx - 1) * 32]) + __shr[8 + (__jx - 1) * 32]) + __shr[9 + (__jx - 1) * 32]) + __shr[10 + (__jx - 1) * 32]) + __shr[11 + (__jx - 1) * 32]) + __shr[12 + (__jx - 1) * 32]) + __shr[13 + (__jx - 1) * 32]) + __shr[14 + (__jx - 1) * 32]) + __shr[15 + (__jx - 1) * 32]) + __shr[16 + (__jx - 1) * 32]) + __shr[17 + (__jx - 1) * 32]) + __shr[18 + (__jx - 1) * 32]) + __shr[19 + (__jx - 1) * 32]) + __shr[20 + (__jx - 1) * 32]) + __shr[21 + (__jx - 1) * 32]) + __shr[22 + (__jx - 1) * 32]) + __shr[23 + (__jx - 1) * 32]) + __shr[24 + (__jx - 1) * 32]) + __shr[25 + (__jx - 1) * 32]) + __shr[26 + (__jx - 1) * 32]) + __shr[27 + (__jx - 1) * 32]) + __shr[28 + (__jx - 1) * 32]) + __shr[29 + (__jx - 1) * 32]) + __shr[30 + (__jx - 1) * 32]) + __shr[31 + (__jx - 1) * 32]) + __shr[32 + (__jx - 1) * 32])
            sync_threads()
            if __act && __ly == 1
                u0[i_dense_solve_c24] = s_dense_solve_c24
            end
            return nothing
        end
end

function cuda_kernel_mg_solve_68_s8!(__inl_dense_solve_24_4, ainv0, f0, u0)
    @inbounds begin
            __jx = (threadIdx()).y
            __ly = (threadIdx()).x
            __tidr = ((blockIdx()).x - 1) * 8 + __jx
            __act = __tidr <= div(__inl_dense_solve_24_4 - 1, 1) + 1
            __tid = min(__tidr, div(__inl_dense_solve_24_4 - 1, 1) + 1)
            __shr = CuDynamicSharedArray(Float64, 256)
            i_dense_solve_c24 = 1 + (__tid - 1)
            s_dense_solve_c24 = 0.0
            __p_s_dense_solve_c24 = zero(s_dense_solve_c24)
            for j_dense_solve_c24 = 1 + (__ly - 1):32:__inl_dense_solve_24_4
                __p_s_dense_solve_c24 = __p_s_dense_solve_c24 + ainv0[i_dense_solve_c24, j_dense_solve_c24] * f0[j_dense_solve_c24]
            end
            __shr[0 + (__jx - 1) * 32 + __ly] = __p_s_dense_solve_c24
            sync_threads()
            s_dense_solve_c24 = s_dense_solve_c24 + (((((((((((((((((((((((((((((((__shr[1 + (__jx - 1) * 32] + __shr[2 + (__jx - 1) * 32]) + __shr[3 + (__jx - 1) * 32]) + __shr[4 + (__jx - 1) * 32]) + __shr[5 + (__jx - 1) * 32]) + __shr[6 + (__jx - 1) * 32]) + __shr[7 + (__jx - 1) * 32]) + __shr[8 + (__jx - 1) * 32]) + __shr[9 + (__jx - 1) * 32]) + __shr[10 + (__jx - 1) * 32]) + __shr[11 + (__jx - 1) * 32]) + __shr[12 + (__jx - 1) * 32]) + __shr[13 + (__jx - 1) * 32]) + __shr[14 + (__jx - 1) * 32]) + __shr[15 + (__jx - 1) * 32]) + __shr[16 + (__jx - 1) * 32]) + __shr[17 + (__jx - 1) * 32]) + __shr[18 + (__jx - 1) * 32]) + __shr[19 + (__jx - 1) * 32]) + __shr[20 + (__jx - 1) * 32]) + __shr[21 + (__jx - 1) * 32]) + __shr[22 + (__jx - 1) * 32]) + __shr[23 + (__jx - 1) * 32]) + __shr[24 + (__jx - 1) * 32]) + __shr[25 + (__jx - 1) * 32]) + __shr[26 + (__jx - 1) * 32]) + __shr[27 + (__jx - 1) * 32]) + __shr[28 + (__jx - 1) * 32]) + __shr[29 + (__jx - 1) * 32]) + __shr[30 + (__jx - 1) * 32]) + __shr[31 + (__jx - 1) * 32]) + __shr[32 + (__jx - 1) * 32])
            sync_threads()
            if __act && __ly == 1
                u0[i_dense_solve_c24] = s_dense_solve_c24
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

function mg_solve_cuda(a, b, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, ainv0, nb0, nb1, nb2, nb3, c2v0, area0, gx0, gy0, m0, kd0, dg0, lst0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lst1, r1, e1, u1, f1, par1, c2v2, area2, gx2, gy2, m2, kd2, dg2, lst2, r2, e2, u2, f2, par2, c2v3, area3, gx3, gy3, m3, kd3, dg3, lst3, r3, e3, u3, f3, par3, rnv, niter)
    nthread_per_block = 256
    __inl_diag_set_1_5 = 274
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_1_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_1!(__inl_diag_set_1_5, a, b, dg0, kd0, m0)
    __inl_diag_set_2_5 = 1002
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_2_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_2!(__inl_diag_set_2_5, a, b, dg1, kd1, m1)
    __inl_diag_set_3_5 = 3820
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_3_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_3!(__inl_diag_set_3_5, a, b, dg2, kd2, m2)
    __inl_diag_set_4_5 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_diag_set_4_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_4!(__inl_diag_set_4_5, a, b, dg3, kd3, m3)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_5!(f3, lst3, nb3)
    begin
        __inl_sqnorm_set_6_2 = 14904
        @cuda threads = 1 blocks = 1 cuda_glue_mg_solve_1!(rnv)
    end
    if div(__inl_sqnorm_set_6_2 - 1, 1) + 1 < 32768
        @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_sqnorm_set_6_2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_6!(__inl_sqnorm_set_6_2, f3, rnv)
    else
        @cuda threads = nthread_per_block blocks = min(max(1, Base.cld(div(__inl_sqnorm_set_6_2 - 1, 1) + 1, nthread_per_block)), 1024) cuda_kernel_mg_solve_7!(__inl_sqnorm_set_6_2, f3, rnv)
    end
    begin
        __inl_residual_set_7_12 = 29056
        __inl_residual_set_7_13 = 14904
        CUDA.@allowscalar begin
                tolsq = rtol * rtol * rnv[1] + atol * atol
            end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_7_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_8!(__inl_residual_set_7_13, a, m3, r3, u3)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_7_12 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_9!(__inl_residual_set_7_12, area3, b, c2v3, gx3, gy3, r3, u3)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_7_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_10!(__inl_residual_set_7_13, f3, r3)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_11!(lst3, nb3, r3)
    begin
        __inl_sqnorm_set_8_2 = 14904
        @cuda threads = 1 blocks = 1 cuda_glue_mg_solve_2!(rnv)
    end
    if div(__inl_sqnorm_set_8_2 - 1, 1) + 1 < 32768
        @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_sqnorm_set_8_2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_12!(__inl_sqnorm_set_8_2, r3, rnv)
    else
        @cuda threads = nthread_per_block blocks = min(max(1, Base.cld(div(__inl_sqnorm_set_8_2 - 1, 1) + 1, nthread_per_block)), 1024) cuda_kernel_mg_solve_13!(__inl_sqnorm_set_8_2, r3, rnv)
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
                    __inl_cheb_sweep_9_18 = 29056
                    __inl_cheb_sweep_9_19 = 14904
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_9_3 = lmax[4]
                            lmin_cheb_sweep_c9 = __inl_cheb_sweep_9_3 / cratio
                            theta_cheb_sweep_c9 = 0.5 * (__inl_cheb_sweep_9_3 + lmin_cheb_sweep_c9)
                            delta_cheb_sweep_c9 = 0.5 * (__inl_cheb_sweep_9_3 - lmin_cheb_sweep_c9)
                            sig_cheb_sweep_c9 = theta_cheb_sweep_c9 / delta_cheb_sweep_c9
                            rho_cheb_sweep_c9 = 1.0 / sig_cheb_sweep_c9
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_14!(__inl_cheb_sweep_9_19, a, m3, r3, u3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_15!(__inl_cheb_sweep_9_18, area3, b, c2v3, gx3, gy3, r3, u3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_16!(__inl_cheb_sweep_9_19, f3, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_17!(lst3, nb3, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_18!(__inl_cheb_sweep_9_19, dg3, e3, r3, theta_cheb_sweep_c9, u3)
                for j_cheb_sweep_c9 = 2:cdeg
                    rho1_cheb_sweep_c9 = 1.0 / (2.0sig_cheb_sweep_c9 - rho_cheb_sweep_c9)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_19!(__inl_cheb_sweep_9_19, a, m3, r3, u3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_20!(__inl_cheb_sweep_9_18, area3, b, c2v3, gx3, gy3, r3, u3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_21!(__inl_cheb_sweep_9_19, f3, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_22!(lst3, nb3, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_9_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_23!(__inl_cheb_sweep_9_19, delta_cheb_sweep_c9, dg3, e3, r3, rho1_cheb_sweep_c9, rho_cheb_sweep_c9, u3)
                    rho_cheb_sweep_c9 = rho1_cheb_sweep_c9
                end
            end
            __inl_residual_set_10_12 = 29056
            __inl_residual_set_10_13 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_10_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_24!(__inl_residual_set_10_13, a, m3, r3, u3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_10_12 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_25!(__inl_residual_set_10_12, area3, b, c2v3, gx3, gy3, r3, u3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_10_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_26!(__inl_residual_set_10_13, f3, r3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_27!(lst3, nb3, r3)
            __inl_restrict_to_11_3 = 14904
            __inl_restrict_to_11_4 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_11_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_28!(__inl_restrict_to_11_4, f2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_11_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_29!(__inl_restrict_to_11_3, f2, par3, r3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_30!(f2, lst2, nb2)
            __inl_fill_zero_13_2 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_fill_zero_13_2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_31!(__inl_fill_zero_13_2, u2)
            for sa2 = 1:nu1
                begin
                    __inl_cheb_sweep_14_18 = 7264
                    __inl_cheb_sweep_14_19 = 3820
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_14_3 = lmax[3]
                            lmin_cheb_sweep_c14 = __inl_cheb_sweep_14_3 / cratio
                            theta_cheb_sweep_c14 = 0.5 * (__inl_cheb_sweep_14_3 + lmin_cheb_sweep_c14)
                            delta_cheb_sweep_c14 = 0.5 * (__inl_cheb_sweep_14_3 - lmin_cheb_sweep_c14)
                            sig_cheb_sweep_c14 = theta_cheb_sweep_c14 / delta_cheb_sweep_c14
                            rho_cheb_sweep_c14 = 1.0 / sig_cheb_sweep_c14
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_32!(__inl_cheb_sweep_14_19, a, m2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_33!(__inl_cheb_sweep_14_18, area2, b, c2v2, gx2, gy2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_34!(__inl_cheb_sweep_14_19, f2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_35!(lst2, nb2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_36!(__inl_cheb_sweep_14_19, dg2, e2, r2, theta_cheb_sweep_c14, u2)
                for j_cheb_sweep_c14 = 2:cdeg
                    rho1_cheb_sweep_c14 = 1.0 / (2.0sig_cheb_sweep_c14 - rho_cheb_sweep_c14)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_37!(__inl_cheb_sweep_14_19, a, m2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_38!(__inl_cheb_sweep_14_18, area2, b, c2v2, gx2, gy2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_39!(__inl_cheb_sweep_14_19, f2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_40!(lst2, nb2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_14_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_41!(__inl_cheb_sweep_14_19, delta_cheb_sweep_c14, dg2, e2, r2, rho1_cheb_sweep_c14, rho_cheb_sweep_c14, u2)
                    rho_cheb_sweep_c14 = rho1_cheb_sweep_c14
                end
            end
            __inl_residual_set_15_12 = 7264
            __inl_residual_set_15_13 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_15_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_42!(__inl_residual_set_15_13, a, m2, r2, u2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_15_12 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_43!(__inl_residual_set_15_12, area2, b, c2v2, gx2, gy2, r2, u2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_15_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_44!(__inl_residual_set_15_13, f2, r2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_45!(lst2, nb2, r2)
            __inl_restrict_to_16_3 = 3820
            __inl_restrict_to_16_4 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_16_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_46!(__inl_restrict_to_16_4, f1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_16_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_47!(__inl_restrict_to_16_3, f1, par2, r2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb1 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_48!(f1, lst1, nb1)
            __inl_fill_zero_18_2 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_fill_zero_18_2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_49!(__inl_fill_zero_18_2, u1)
            for sa3 = 1:nu1
                begin
                    __inl_cheb_sweep_19_18 = 1816
                    __inl_cheb_sweep_19_19 = 1002
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_19_3 = lmax[2]
                            lmin_cheb_sweep_c19 = __inl_cheb_sweep_19_3 / cratio
                            theta_cheb_sweep_c19 = 0.5 * (__inl_cheb_sweep_19_3 + lmin_cheb_sweep_c19)
                            delta_cheb_sweep_c19 = 0.5 * (__inl_cheb_sweep_19_3 - lmin_cheb_sweep_c19)
                            sig_cheb_sweep_c19 = theta_cheb_sweep_c19 / delta_cheb_sweep_c19
                            rho_cheb_sweep_c19 = 1.0 / sig_cheb_sweep_c19
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_50!(__inl_cheb_sweep_19_19, a, m1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_51!(__inl_cheb_sweep_19_18, area1, b, c2v1, gx1, gy1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_52!(__inl_cheb_sweep_19_19, f1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb1 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_53!(lst1, nb1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_54!(__inl_cheb_sweep_19_19, dg1, e1, r1, theta_cheb_sweep_c19, u1)
                for j_cheb_sweep_c19 = 2:cdeg
                    rho1_cheb_sweep_c19 = 1.0 / (2.0sig_cheb_sweep_c19 - rho_cheb_sweep_c19)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_55!(__inl_cheb_sweep_19_19, a, m1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_56!(__inl_cheb_sweep_19_18, area1, b, c2v1, gx1, gy1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_57!(__inl_cheb_sweep_19_19, f1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb1 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_58!(lst1, nb1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_19_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_59!(__inl_cheb_sweep_19_19, delta_cheb_sweep_c19, dg1, e1, r1, rho1_cheb_sweep_c19, rho_cheb_sweep_c19, u1)
                    rho_cheb_sweep_c19 = rho1_cheb_sweep_c19
                end
            end
            __inl_residual_set_20_12 = 1816
            __inl_residual_set_20_13 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_20_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_60!(__inl_residual_set_20_13, a, m1, r1, u1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_20_12 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_61!(__inl_residual_set_20_12, area1, b, c2v1, gx1, gy1, r1, u1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_20_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_62!(__inl_residual_set_20_13, f1, r1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb1 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_63!(lst1, nb1, r1)
            __inl_restrict_to_21_3 = 1002
            __inl_restrict_to_21_4 = 274
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_21_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_64!(__inl_restrict_to_21_4, f0)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_restrict_to_21_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_65!(__inl_restrict_to_21_3, f0, par1, r1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb0 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_66!(f0, lst0, nb0)
            __inl_fill_zero_23_2 = 274
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_fill_zero_23_2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_67!(__inl_fill_zero_23_2, u0)
            __inl_dense_solve_24_4 = 274
            if ((div(__inl_dense_solve_24_4 - 1, 1) + 1 >= 1 && div(__inl_dense_solve_24_4 - 1, 1) + 1 <= 32768) && div(__inl_dense_solve_24_4 - 1, 1) + 1 >= 256) && CUDA.maxthreads(@cuda(launch = false, cuda_kernel_mg_solve_68_s!(__inl_dense_solve_24_4, ainv0, f0, u0))) >= 512
                @cuda threads = (32, 16) blocks = max(1, Base.cld(div(__inl_dense_solve_24_4 - 1, 1) + 1, 16)) shmem = 4096 cuda_kernel_mg_solve_68_s!(__inl_dense_solve_24_4, ainv0, f0, u0)
            else
                if ((div(__inl_dense_solve_24_4 - 1, 1) + 1 >= 1 && div(__inl_dense_solve_24_4 - 1, 1) + 1 <= 32768) && div(__inl_dense_solve_24_4 - 1, 1) + 1 >= 256) && CUDA.maxthreads(@cuda(launch = false, cuda_kernel_mg_solve_68_s8!(__inl_dense_solve_24_4, ainv0, f0, u0))) >= 256
                    @cuda threads = (32, 8) blocks = max(1, Base.cld(div(__inl_dense_solve_24_4 - 1, 1) + 1, 8)) shmem = 2048 cuda_kernel_mg_solve_68_s8!(__inl_dense_solve_24_4, ainv0, f0, u0)
                else
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_dense_solve_24_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_68!(__inl_dense_solve_24_4, ainv0, f0, u0)
                end
            end
            __inl_prolong_set_25_3 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_prolong_set_25_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_69!(__inl_prolong_set_25_3, e1, par1, u0)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb1 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_70!(e1, lst1, nb1)
            __inl_add_to_27_3 = 1002
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_add_to_27_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_71!(__inl_add_to_27_3, e1, u1)
            for sc4 = 1:nu2
                begin
                    __inl_cheb_sweep_28_18 = 1816
                    __inl_cheb_sweep_28_19 = 1002
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_28_3 = lmax[2]
                            lmin_cheb_sweep_c28 = __inl_cheb_sweep_28_3 / cratio
                            theta_cheb_sweep_c28 = 0.5 * (__inl_cheb_sweep_28_3 + lmin_cheb_sweep_c28)
                            delta_cheb_sweep_c28 = 0.5 * (__inl_cheb_sweep_28_3 - lmin_cheb_sweep_c28)
                            sig_cheb_sweep_c28 = theta_cheb_sweep_c28 / delta_cheb_sweep_c28
                            rho_cheb_sweep_c28 = 1.0 / sig_cheb_sweep_c28
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_72!(__inl_cheb_sweep_28_19, a, m1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_73!(__inl_cheb_sweep_28_18, area1, b, c2v1, gx1, gy1, r1, u1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_74!(__inl_cheb_sweep_28_19, f1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb1 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_75!(lst1, nb1, r1)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_76!(__inl_cheb_sweep_28_19, dg1, e1, r1, theta_cheb_sweep_c28, u1)
                for j_cheb_sweep_c28 = 2:cdeg
                    rho1_cheb_sweep_c28 = 1.0 / (2.0sig_cheb_sweep_c28 - rho_cheb_sweep_c28)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_77!(__inl_cheb_sweep_28_19, a, m1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_78!(__inl_cheb_sweep_28_18, area1, b, c2v1, gx1, gy1, r1, u1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_79!(__inl_cheb_sweep_28_19, f1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb1 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_80!(lst1, nb1, r1)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_28_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_81!(__inl_cheb_sweep_28_19, delta_cheb_sweep_c28, dg1, e1, r1, rho1_cheb_sweep_c28, rho_cheb_sweep_c28, u1)
                    rho_cheb_sweep_c28 = rho1_cheb_sweep_c28
                end
            end
            __inl_prolong_set_29_3 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_prolong_set_29_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_82!(__inl_prolong_set_29_3, e2, par2, u1)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_83!(e2, lst2, nb2)
            __inl_add_to_31_3 = 3820
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_add_to_31_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_84!(__inl_add_to_31_3, e2, u2)
            for sc5 = 1:nu2
                begin
                    __inl_cheb_sweep_32_18 = 7264
                    __inl_cheb_sweep_32_19 = 3820
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_32_3 = lmax[3]
                            lmin_cheb_sweep_c32 = __inl_cheb_sweep_32_3 / cratio
                            theta_cheb_sweep_c32 = 0.5 * (__inl_cheb_sweep_32_3 + lmin_cheb_sweep_c32)
                            delta_cheb_sweep_c32 = 0.5 * (__inl_cheb_sweep_32_3 - lmin_cheb_sweep_c32)
                            sig_cheb_sweep_c32 = theta_cheb_sweep_c32 / delta_cheb_sweep_c32
                            rho_cheb_sweep_c32 = 1.0 / sig_cheb_sweep_c32
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_85!(__inl_cheb_sweep_32_19, a, m2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_86!(__inl_cheb_sweep_32_18, area2, b, c2v2, gx2, gy2, r2, u2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_87!(__inl_cheb_sweep_32_19, f2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_88!(lst2, nb2, r2)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_89!(__inl_cheb_sweep_32_19, dg2, e2, r2, theta_cheb_sweep_c32, u2)
                for j_cheb_sweep_c32 = 2:cdeg
                    rho1_cheb_sweep_c32 = 1.0 / (2.0sig_cheb_sweep_c32 - rho_cheb_sweep_c32)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_90!(__inl_cheb_sweep_32_19, a, m2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_91!(__inl_cheb_sweep_32_18, area2, b, c2v2, gx2, gy2, r2, u2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_92!(__inl_cheb_sweep_32_19, f2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_93!(lst2, nb2, r2)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_32_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_94!(__inl_cheb_sweep_32_19, delta_cheb_sweep_c32, dg2, e2, r2, rho1_cheb_sweep_c32, rho_cheb_sweep_c32, u2)
                    rho_cheb_sweep_c32 = rho1_cheb_sweep_c32
                end
            end
            __inl_prolong_set_33_3 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_prolong_set_33_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_95!(__inl_prolong_set_33_3, e3, par3, u2)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_96!(e3, lst3, nb3)
            __inl_add_to_35_3 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_add_to_35_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_97!(__inl_add_to_35_3, e3, u3)
            for sc6 = 1:nu2
                begin
                    __inl_cheb_sweep_36_18 = 29056
                    __inl_cheb_sweep_36_19 = 14904
                    CUDA.@allowscalar begin
                            __inl_cheb_sweep_36_3 = lmax[4]
                            lmin_cheb_sweep_c36 = __inl_cheb_sweep_36_3 / cratio
                            theta_cheb_sweep_c36 = 0.5 * (__inl_cheb_sweep_36_3 + lmin_cheb_sweep_c36)
                            delta_cheb_sweep_c36 = 0.5 * (__inl_cheb_sweep_36_3 - lmin_cheb_sweep_c36)
                            sig_cheb_sweep_c36 = theta_cheb_sweep_c36 / delta_cheb_sweep_c36
                            rho_cheb_sweep_c36 = 1.0 / sig_cheb_sweep_c36
                        end
                end
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_98!(__inl_cheb_sweep_36_19, a, m3, r3, u3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_99!(__inl_cheb_sweep_36_18, area3, b, c2v3, gx3, gy3, r3, u3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_100!(__inl_cheb_sweep_36_19, f3, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_101!(lst3, nb3, r3)
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_102!(__inl_cheb_sweep_36_19, dg3, e3, r3, theta_cheb_sweep_c36, u3)
                for j_cheb_sweep_c36 = 2:cdeg
                    rho1_cheb_sweep_c36 = 1.0 / (2.0sig_cheb_sweep_c36 - rho_cheb_sweep_c36)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_103!(__inl_cheb_sweep_36_19, a, m3, r3, u3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_18 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_104!(__inl_cheb_sweep_36_18, area3, b, c2v3, gx3, gy3, r3, u3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_105!(__inl_cheb_sweep_36_19, f3, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_106!(lst3, nb3, r3)
                    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_cheb_sweep_36_19 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_107!(__inl_cheb_sweep_36_19, delta_cheb_sweep_c36, dg3, e3, r3, rho1_cheb_sweep_c36, rho_cheb_sweep_c36, u3)
                    rho_cheb_sweep_c36 = rho1_cheb_sweep_c36
                end
            end
            __inl_residual_set_37_12 = 29056
            __inl_residual_set_37_13 = 14904
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_37_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_108!(__inl_residual_set_37_13, a, m3, r3, u3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_37_12 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_109!(__inl_residual_set_37_12, area3, b, c2v3, gx3, gy3, r3, u3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_residual_set_37_13 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_110!(__inl_residual_set_37_13, f3, r3)
            @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(nb3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_111!(lst3, nb3, r3)
            begin
                __inl_sqnorm_set_38_2 = 14904
                @cuda threads = 1 blocks = 1 cuda_glue_mg_solve_4!(rnv)
            end
            if div(__inl_sqnorm_set_38_2 - 1, 1) + 1 < 32768
                @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_sqnorm_set_38_2 - 1, 1) + 1, nthread_per_block)) cuda_kernel_mg_solve_112!(__inl_sqnorm_set_38_2, r3, rnv)
            else
                @cuda threads = nthread_per_block blocks = min(max(1, Base.cld(div(__inl_sqnorm_set_38_2 - 1, 1) + 1, nthread_per_block)), 1024) cuda_kernel_mg_solve_113!(__inl_sqnorm_set_38_2, r3, rnv)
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
