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

function cuda_kernel_root_mid_1!(__inl_div_apply_1_8, dv)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_div_apply_1_8 - 1, 1) + 1
                return nothing
            end
            i_div_apply_c1 = 1 + (__tid - 1)
            dv[i_div_apply_c1] = 0.0
            return nothing
        end
end

function cuda_kernel_root_mid_2!(__inl_div_apply_1_7, area4, c2v4, dv, gx4, gy4, sx, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_div_apply_1_7 - 1, 1) + 1
                return nothing
            end
            c_div_apply_c1 = 1 + (__tid - 1)
            n1_div_apply_c1 = c2v4[c_div_apply_c1, 1]
            n2_div_apply_c1 = c2v4[c_div_apply_c1, 2]
            n3_div_apply_c1 = c2v4[c_div_apply_c1, 3]
            w_div_apply_c1 = area4[c_div_apply_c1] / 3.0
            d_div_apply_c1 = gx4[c_div_apply_c1, 1] * sx[n1_div_apply_c1] + gx4[c_div_apply_c1, 2] * sx[n2_div_apply_c1] + gx4[c_div_apply_c1, 3] * sx[n3_div_apply_c1] + gy4[c_div_apply_c1, 1] * sy[n1_div_apply_c1] + gy4[c_div_apply_c1, 2] * sy[n2_div_apply_c1] + gy4[c_div_apply_c1, 3] * sy[n3_div_apply_c1]
            __stade_wa_add!(dv, n1_div_apply_c1, w_div_apply_c1 * d_div_apply_c1)
            __stade_wa_add!(dv, n2_div_apply_c1, w_div_apply_c1 * d_div_apply_c1)
            __stade_wa_add!(dv, n3_div_apply_c1, w_div_apply_c1 * d_div_apply_c1)
            return nothing
        end
end

function cuda_kernel_root_mid_3!(bd0, dt, dv, fp, phi)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(58864 - 1, 1) + 1
                return nothing
            end
            i3 = 1 + (__tid - 1)
            fp[i3] = (-bd0 / dt) * dv[i3]
            phi[i3] = 0.0
            return nothing
        end
end

function cuda_glue_root_mid_1!(prm)
    @inbounds begin
            return nothing
        end
end

function cuda_glue_root_mid_2!(prm)
    @inbounds begin
            return nothing
        end
end

function root_mid_cuda(prm, c2v4, area4, gx4, gy4, sx, sy, dv, fp, phi)
    nthread_per_block = 256
    begin
        __inl_div_apply_1_7 = 116224
        __inl_div_apply_1_8 = 58864
        @cuda threads = 1 blocks = 1 cuda_glue_root_mid_1!(prm)
        CUDA.@allowscalar begin
                dt = prm[2]
                bd0 = prm[3]
            end
        @cuda threads = 1 blocks = 1 cuda_glue_root_mid_2!(prm)
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_div_apply_1_8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_mid_1!(__inl_div_apply_1_8, dv)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_div_apply_1_7 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_mid_2!(__inl_div_apply_1_7, area4, c2v4, dv, gx4, gy4, sx, sy)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(58864 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_mid_3!(bd0, dt, dv, fp, phi)
    return nothing
end
