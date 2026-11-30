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

function cuda_kernel_root_geometry_b_1!(__inl_lumped_mass_2_4, m0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_2_4 - 1, 1) + 1
                return nothing
            end
            i_lumped_mass_c2 = 1 + (__tid - 1)
            m0[i_lumped_mass_c2] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_2!(__inl_lumped_mass_2_3, area0, c2v0, m0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_2_3 - 1, 1) + 1
                return nothing
            end
            c_lumped_mass_c2 = 1 + (__tid - 1)
            n1_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 1]
            n2_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 2]
            n3_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 3]
            w_lumped_mass_c2 = area0[c_lumped_mass_c2] / 3.0
            __stade_wa_add!(m0, n1_lumped_mass_c2, w_lumped_mass_c2)
            __stade_wa_add!(m0, n2_lumped_mass_c2, w_lumped_mass_c2)
            __stade_wa_add!(m0, n3_lumped_mass_c2, w_lumped_mass_c2)
            return nothing
        end
end

function cuda_kernel_root_geometry_b_3!(__inl_stiff_diag_3_6, kd0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_stiff_diag_3_6 - 1, 1) + 1
                return nothing
            end
            i_stiff_diag_c3 = 1 + (__tid - 1)
            kd0[i_stiff_diag_c3] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_4!(__inl_midpoints_4_4, par1, x0, x1, y0, y1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_midpoints_4_4 - 1, 1) + 1
                return nothing
            end
            i_midpoints_c4 = 1 + (__tid - 1)
            p1_midpoints_c4 = par1[i_midpoints_c4, 1]
            p2_midpoints_c4 = par1[i_midpoints_c4, 2]
            x1[i_midpoints_c4] = 0.5 * (x0[p1_midpoints_c4] + x0[p2_midpoints_c4])
            y1[i_midpoints_c4] = 0.5 * (y0[p1_midpoints_c4] + y0[p2_midpoints_c4])
            return nothing
        end
end

function cuda_kernel_root_geometry_b_5!(__inl_lumped_mass_6_4, m1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_6_4 - 1, 1) + 1
                return nothing
            end
            i_lumped_mass_c6 = 1 + (__tid - 1)
            m1[i_lumped_mass_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_6!(__inl_lumped_mass_6_3, area1, c2v1, m1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_6_3 - 1, 1) + 1
                return nothing
            end
            c_lumped_mass_c6 = 1 + (__tid - 1)
            n1_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 1]
            n2_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 2]
            n3_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 3]
            w_lumped_mass_c6 = area1[c_lumped_mass_c6] / 3.0
            __stade_wa_add!(m1, n1_lumped_mass_c6, w_lumped_mass_c6)
            __stade_wa_add!(m1, n2_lumped_mass_c6, w_lumped_mass_c6)
            __stade_wa_add!(m1, n3_lumped_mass_c6, w_lumped_mass_c6)
            return nothing
        end
end

function cuda_kernel_root_geometry_b_7!(__inl_stiff_diag_7_6, kd1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_stiff_diag_7_6 - 1, 1) + 1
                return nothing
            end
            i_stiff_diag_c7 = 1 + (__tid - 1)
            kd1[i_stiff_diag_c7] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_8!(__inl_midpoints_8_4, par2, x1, x2, y1, y2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_midpoints_8_4 - 1, 1) + 1
                return nothing
            end
            i_midpoints_c8 = 1 + (__tid - 1)
            p1_midpoints_c8 = par2[i_midpoints_c8, 1]
            p2_midpoints_c8 = par2[i_midpoints_c8, 2]
            x2[i_midpoints_c8] = 0.5 * (x1[p1_midpoints_c8] + x1[p2_midpoints_c8])
            y2[i_midpoints_c8] = 0.5 * (y1[p1_midpoints_c8] + y1[p2_midpoints_c8])
            return nothing
        end
end

function cuda_kernel_root_geometry_b_9!(__inl_lumped_mass_10_4, m2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_10_4 - 1, 1) + 1
                return nothing
            end
            i_lumped_mass_c10 = 1 + (__tid - 1)
            m2[i_lumped_mass_c10] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_10!(__inl_lumped_mass_10_3, area2, c2v2, m2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_10_3 - 1, 1) + 1
                return nothing
            end
            c_lumped_mass_c10 = 1 + (__tid - 1)
            n1_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 1]
            n2_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 2]
            n3_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 3]
            w_lumped_mass_c10 = area2[c_lumped_mass_c10] / 3.0
            __stade_wa_add!(m2, n1_lumped_mass_c10, w_lumped_mass_c10)
            __stade_wa_add!(m2, n2_lumped_mass_c10, w_lumped_mass_c10)
            __stade_wa_add!(m2, n3_lumped_mass_c10, w_lumped_mass_c10)
            return nothing
        end
end

function cuda_kernel_root_geometry_b_11!(__inl_stiff_diag_11_6, kd2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_stiff_diag_11_6 - 1, 1) + 1
                return nothing
            end
            i_stiff_diag_c11 = 1 + (__tid - 1)
            kd2[i_stiff_diag_c11] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_12!(__inl_midpoints_12_4, par3, x2, x3, y2, y3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_midpoints_12_4 - 1, 1) + 1
                return nothing
            end
            i_midpoints_c12 = 1 + (__tid - 1)
            p1_midpoints_c12 = par3[i_midpoints_c12, 1]
            p2_midpoints_c12 = par3[i_midpoints_c12, 2]
            x3[i_midpoints_c12] = 0.5 * (x2[p1_midpoints_c12] + x2[p2_midpoints_c12])
            y3[i_midpoints_c12] = 0.5 * (y2[p1_midpoints_c12] + y2[p2_midpoints_c12])
            return nothing
        end
end

function cuda_kernel_root_geometry_b_13!(__inl_lumped_mass_14_4, m3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_14_4 - 1, 1) + 1
                return nothing
            end
            i_lumped_mass_c14 = 1 + (__tid - 1)
            m3[i_lumped_mass_c14] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_14!(__inl_lumped_mass_14_3, area3, c2v3, m3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_14_3 - 1, 1) + 1
                return nothing
            end
            c_lumped_mass_c14 = 1 + (__tid - 1)
            n1_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 1]
            n2_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 2]
            n3_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 3]
            w_lumped_mass_c14 = area3[c_lumped_mass_c14] / 3.0
            __stade_wa_add!(m3, n1_lumped_mass_c14, w_lumped_mass_c14)
            __stade_wa_add!(m3, n2_lumped_mass_c14, w_lumped_mass_c14)
            __stade_wa_add!(m3, n3_lumped_mass_c14, w_lumped_mass_c14)
            return nothing
        end
end

function cuda_kernel_root_geometry_b_15!(__inl_stiff_diag_15_6, kd3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_stiff_diag_15_6 - 1, 1) + 1
                return nothing
            end
            i_stiff_diag_c15 = 1 + (__tid - 1)
            kd3[i_stiff_diag_c15] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_16!(__inl_stiff_diag_15_6, kd3b)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_stiff_diag_15_6, -1) + 1
                return nothing
            end
            i_stiff_diag_c15 = __inl_stiff_diag_15_6 + (__tid - 1) * -1
            kd3b[i_stiff_diag_c15] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_17!(__inl_lumped_mass_14_3, area3b, c2v3, m3b)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_lumped_mass_14_3, -1) + 1
                return nothing
            end
            c_lumped_mass_c14 = __inl_lumped_mass_14_3 + (__tid - 1) * -1
            w_lumped_mass_c14b = 0.0
            n1_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 1]
            n2_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 2]
            n3_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 3]
            w_lumped_mass_c14b = w_lumped_mass_c14b + m3b[n3_lumped_mass_c14]
            w_lumped_mass_c14b = w_lumped_mass_c14b + m3b[n2_lumped_mass_c14]
            w_lumped_mass_c14b = w_lumped_mass_c14b + m3b[n1_lumped_mass_c14]
            __oldb_0 = w_lumped_mass_c14b
            area3b[c_lumped_mass_c14] = area3b[c_lumped_mass_c14] + 0.3333333333333333__oldb_0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_18!(__inl_lumped_mass_14_4, m3b)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_lumped_mass_14_4, -1) + 1
                return nothing
            end
            i_lumped_mass_c14 = __inl_lumped_mass_14_4 + (__tid - 1) * -1
            m3b[i_lumped_mass_c14] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_19!(__inl_midpoints_12_4, par3, x2b, x3b, y2b, y3b)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_midpoints_12_4, -1) + 1
                return nothing
            end
            i_midpoints_c12 = __inl_midpoints_12_4 + (__tid - 1) * -1
            p1_midpoints_c12 = par3[i_midpoints_c12, 1]
            p2_midpoints_c12 = par3[i_midpoints_c12, 2]
            __oldb_0 = y3b[i_midpoints_c12]
            y3b[i_midpoints_c12] = 0.0
            __cse_65 = 0.5__oldb_0
            __stade_wa_add!(y2b, p1_midpoints_c12, __cse_65)
            __stade_wa_add!(y2b, p2_midpoints_c12, __cse_65)
            __oldb_0 = x3b[i_midpoints_c12]
            x3b[i_midpoints_c12] = 0.0
            __cse_66 = 0.5__oldb_0
            __stade_wa_add!(x2b, p1_midpoints_c12, __cse_66)
            __stade_wa_add!(x2b, p2_midpoints_c12, __cse_66)
            return nothing
        end
end

function cuda_kernel_root_geometry_b_20!(__inl_stiff_diag_11_6, kd2b)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_stiff_diag_11_6, -1) + 1
                return nothing
            end
            i_stiff_diag_c11 = __inl_stiff_diag_11_6 + (__tid - 1) * -1
            kd2b[i_stiff_diag_c11] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_21!(__inl_lumped_mass_10_3, area2b, c2v2, m2b)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_lumped_mass_10_3, -1) + 1
                return nothing
            end
            c_lumped_mass_c10 = __inl_lumped_mass_10_3 + (__tid - 1) * -1
            w_lumped_mass_c10b = 0.0
            n1_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 1]
            n2_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 2]
            n3_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 3]
            w_lumped_mass_c10b = w_lumped_mass_c10b + m2b[n3_lumped_mass_c10]
            w_lumped_mass_c10b = w_lumped_mass_c10b + m2b[n2_lumped_mass_c10]
            w_lumped_mass_c10b = w_lumped_mass_c10b + m2b[n1_lumped_mass_c10]
            __oldb_0 = w_lumped_mass_c10b
            area2b[c_lumped_mass_c10] = area2b[c_lumped_mass_c10] + 0.3333333333333333__oldb_0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_22!(__inl_lumped_mass_10_4, m2b)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_lumped_mass_10_4, -1) + 1
                return nothing
            end
            i_lumped_mass_c10 = __inl_lumped_mass_10_4 + (__tid - 1) * -1
            m2b[i_lumped_mass_c10] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_23!(__inl_midpoints_8_4, par2, x1b, x2b, y1b, y2b)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_midpoints_8_4, -1) + 1
                return nothing
            end
            i_midpoints_c8 = __inl_midpoints_8_4 + (__tid - 1) * -1
            p1_midpoints_c8 = par2[i_midpoints_c8, 1]
            p2_midpoints_c8 = par2[i_midpoints_c8, 2]
            __oldb_0 = y2b[i_midpoints_c8]
            y2b[i_midpoints_c8] = 0.0
            __cse_100 = 0.5__oldb_0
            __stade_wa_add!(y1b, p1_midpoints_c8, __cse_100)
            __stade_wa_add!(y1b, p2_midpoints_c8, __cse_100)
            __oldb_0 = x2b[i_midpoints_c8]
            x2b[i_midpoints_c8] = 0.0
            __cse_101 = 0.5__oldb_0
            __stade_wa_add!(x1b, p1_midpoints_c8, __cse_101)
            __stade_wa_add!(x1b, p2_midpoints_c8, __cse_101)
            return nothing
        end
end

function cuda_kernel_root_geometry_b_24!(__inl_stiff_diag_7_6, kd1b)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_stiff_diag_7_6, -1) + 1
                return nothing
            end
            i_stiff_diag_c7 = __inl_stiff_diag_7_6 + (__tid - 1) * -1
            kd1b[i_stiff_diag_c7] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_25!(__inl_lumped_mass_6_3, area1b, c2v1, m1b)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_lumped_mass_6_3, -1) + 1
                return nothing
            end
            c_lumped_mass_c6 = __inl_lumped_mass_6_3 + (__tid - 1) * -1
            w_lumped_mass_c6b = 0.0
            n1_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 1]
            n2_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 2]
            n3_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 3]
            w_lumped_mass_c6b = w_lumped_mass_c6b + m1b[n3_lumped_mass_c6]
            w_lumped_mass_c6b = w_lumped_mass_c6b + m1b[n2_lumped_mass_c6]
            w_lumped_mass_c6b = w_lumped_mass_c6b + m1b[n1_lumped_mass_c6]
            __oldb_0 = w_lumped_mass_c6b
            area1b[c_lumped_mass_c6] = area1b[c_lumped_mass_c6] + 0.3333333333333333__oldb_0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_26!(__inl_lumped_mass_6_4, m1b)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_lumped_mass_6_4, -1) + 1
                return nothing
            end
            i_lumped_mass_c6 = __inl_lumped_mass_6_4 + (__tid - 1) * -1
            m1b[i_lumped_mass_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_27!(__inl_midpoints_4_4, par1, x0b, x1b, y0b, y1b)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_midpoints_4_4, -1) + 1
                return nothing
            end
            i_midpoints_c4 = __inl_midpoints_4_4 + (__tid - 1) * -1
            p1_midpoints_c4 = par1[i_midpoints_c4, 1]
            p2_midpoints_c4 = par1[i_midpoints_c4, 2]
            __oldb_0 = y1b[i_midpoints_c4]
            y1b[i_midpoints_c4] = 0.0
            __cse_135 = 0.5__oldb_0
            __stade_wa_add!(y0b, p1_midpoints_c4, __cse_135)
            __stade_wa_add!(y0b, p2_midpoints_c4, __cse_135)
            __oldb_0 = x1b[i_midpoints_c4]
            x1b[i_midpoints_c4] = 0.0
            __cse_136 = 0.5__oldb_0
            __stade_wa_add!(x0b, p1_midpoints_c4, __cse_136)
            __stade_wa_add!(x0b, p2_midpoints_c4, __cse_136)
            return nothing
        end
end

function cuda_kernel_root_geometry_b_28!(__inl_stiff_diag_3_6, kd0b)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_stiff_diag_3_6, -1) + 1
                return nothing
            end
            i_stiff_diag_c3 = __inl_stiff_diag_3_6 + (__tid - 1) * -1
            kd0b[i_stiff_diag_c3] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_29!(__inl_lumped_mass_2_3, area0b, c2v0, m0b)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_lumped_mass_2_3, -1) + 1
                return nothing
            end
            c_lumped_mass_c2 = __inl_lumped_mass_2_3 + (__tid - 1) * -1
            w_lumped_mass_c2b = 0.0
            n1_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 1]
            n2_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 2]
            n3_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 3]
            w_lumped_mass_c2b = w_lumped_mass_c2b + m0b[n3_lumped_mass_c2]
            w_lumped_mass_c2b = w_lumped_mass_c2b + m0b[n2_lumped_mass_c2]
            w_lumped_mass_c2b = w_lumped_mass_c2b + m0b[n1_lumped_mass_c2]
            __oldb_0 = w_lumped_mass_c2b
            area0b[c_lumped_mass_c2] = area0b[c_lumped_mass_c2] + 0.3333333333333333__oldb_0
            return nothing
        end
end

function cuda_kernel_root_geometry_b_30!(__inl_lumped_mass_2_4, m0b)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_lumped_mass_2_4, -1) + 1
                return nothing
            end
            i_lumped_mass_c2 = __inl_lumped_mass_2_4 + (__tid - 1) * -1
            m0b[i_lumped_mass_c2] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_1!(det_geom_cells_c1, c_geom_cells_c1, area0, y3_geom_cells_c1, y2_geom_cells_c1, gx0, __cse_1, y1_geom_cells_c1, x3_geom_cells_c1, x2_geom_cells_c1, gy0, x1_geom_cells_c1, __cse_0)
    @inbounds begin
            area0[c_geom_cells_c1] = 0.5det_geom_cells_c1
            gx0[c_geom_cells_c1, 1] = (y2_geom_cells_c1 - y3_geom_cells_c1) / det_geom_cells_c1
            gx0[c_geom_cells_c1, 2] = __cse_1 / det_geom_cells_c1
            gx0[c_geom_cells_c1, 3] = (y1_geom_cells_c1 - y2_geom_cells_c1) / det_geom_cells_c1
            gy0[c_geom_cells_c1, 1] = (x3_geom_cells_c1 - x2_geom_cells_c1) / det_geom_cells_c1
            gy0[c_geom_cells_c1, 2] = (x1_geom_cells_c1 - x3_geom_cells_c1) / det_geom_cells_c1
            gy0[c_geom_cells_c1, 3] = __cse_0 / det_geom_cells_c1
            return nothing
        end
end

function cuda_glue_root_geometry_b_2!(gx0, c_stiff_diag_c3, gy0, kd0, n1_stiff_diag_c3, w_stiff_diag_c3, n2_stiff_diag_c3, n3_stiff_diag_c3)
    @inbounds begin
            __cse_2 = gx0[c_stiff_diag_c3, 1]
            __cse_3 = gy0[c_stiff_diag_c3, 1]
            kd0[n1_stiff_diag_c3] = kd0[n1_stiff_diag_c3] + w_stiff_diag_c3 * (__cse_2 * __cse_2 + __cse_3 * __cse_3)
            __cse_4 = gx0[c_stiff_diag_c3, 2]
            __cse_5 = gy0[c_stiff_diag_c3, 2]
            kd0[n2_stiff_diag_c3] = kd0[n2_stiff_diag_c3] + w_stiff_diag_c3 * (__cse_4 * __cse_4 + __cse_5 * __cse_5)
            __cse_6 = gx0[c_stiff_diag_c3, 3]
            __cse_7 = gy0[c_stiff_diag_c3, 3]
            kd0[n3_stiff_diag_c3] = kd0[n3_stiff_diag_c3] + w_stiff_diag_c3 * (__cse_6 * __cse_6 + __cse_7 * __cse_7)
            return nothing
        end
end

function cuda_glue_root_geometry_b_3!(det_geom_cells_c5, c_geom_cells_c5, area1, y3_geom_cells_c5, y2_geom_cells_c5, gx1, __cse_9, y1_geom_cells_c5, x2_geom_cells_c5, x3_geom_cells_c5, gy1, x1_geom_cells_c5, __cse_8)
    @inbounds begin
            area1[c_geom_cells_c5] = 0.5det_geom_cells_c5
            gx1[c_geom_cells_c5, 1] = (y2_geom_cells_c5 - y3_geom_cells_c5) / det_geom_cells_c5
            gx1[c_geom_cells_c5, 2] = __cse_9 / det_geom_cells_c5
            gx1[c_geom_cells_c5, 3] = (y1_geom_cells_c5 - y2_geom_cells_c5) / det_geom_cells_c5
            gy1[c_geom_cells_c5, 1] = (x3_geom_cells_c5 - x2_geom_cells_c5) / det_geom_cells_c5
            gy1[c_geom_cells_c5, 2] = (x1_geom_cells_c5 - x3_geom_cells_c5) / det_geom_cells_c5
            gy1[c_geom_cells_c5, 3] = __cse_8 / det_geom_cells_c5
            return nothing
        end
end

function cuda_glue_root_geometry_b_4!(gx1, c_stiff_diag_c7, gy1, kd1, n1_stiff_diag_c7, w_stiff_diag_c7, n2_stiff_diag_c7, n3_stiff_diag_c7)
    @inbounds begin
            __cse_10 = gx1[c_stiff_diag_c7, 1]
            __cse_11 = gy1[c_stiff_diag_c7, 1]
            kd1[n1_stiff_diag_c7] = kd1[n1_stiff_diag_c7] + w_stiff_diag_c7 * (__cse_10 * __cse_10 + __cse_11 * __cse_11)
            __cse_12 = gx1[c_stiff_diag_c7, 2]
            __cse_13 = gy1[c_stiff_diag_c7, 2]
            kd1[n2_stiff_diag_c7] = kd1[n2_stiff_diag_c7] + w_stiff_diag_c7 * (__cse_12 * __cse_12 + __cse_13 * __cse_13)
            __cse_14 = gx1[c_stiff_diag_c7, 3]
            __cse_15 = gy1[c_stiff_diag_c7, 3]
            kd1[n3_stiff_diag_c7] = kd1[n3_stiff_diag_c7] + w_stiff_diag_c7 * (__cse_14 * __cse_14 + __cse_15 * __cse_15)
            return nothing
        end
end

function cuda_glue_root_geometry_b_5!(det_geom_cells_c9, c_geom_cells_c9, area2, y2_geom_cells_c9, y3_geom_cells_c9, gx2, __cse_17, y1_geom_cells_c9, x2_geom_cells_c9, x3_geom_cells_c9, gy2, x1_geom_cells_c9, __cse_16)
    @inbounds begin
            area2[c_geom_cells_c9] = 0.5det_geom_cells_c9
            gx2[c_geom_cells_c9, 1] = (y2_geom_cells_c9 - y3_geom_cells_c9) / det_geom_cells_c9
            gx2[c_geom_cells_c9, 2] = __cse_17 / det_geom_cells_c9
            gx2[c_geom_cells_c9, 3] = (y1_geom_cells_c9 - y2_geom_cells_c9) / det_geom_cells_c9
            gy2[c_geom_cells_c9, 1] = (x3_geom_cells_c9 - x2_geom_cells_c9) / det_geom_cells_c9
            gy2[c_geom_cells_c9, 2] = (x1_geom_cells_c9 - x3_geom_cells_c9) / det_geom_cells_c9
            gy2[c_geom_cells_c9, 3] = __cse_16 / det_geom_cells_c9
            return nothing
        end
end

function cuda_glue_root_geometry_b_6!(gx2, c_stiff_diag_c11, gy2, w_stiff_diag_c11, n1_stiff_diag_c11, kd2, n2_stiff_diag_c11, n3_stiff_diag_c11)
    @inbounds begin
            __cse_18 = gx2[c_stiff_diag_c11, 1]
            __cse_19 = gy2[c_stiff_diag_c11, 1]
            kd2[n1_stiff_diag_c11] = kd2[n1_stiff_diag_c11] + w_stiff_diag_c11 * (__cse_18 * __cse_18 + __cse_19 * __cse_19)
            __cse_20 = gx2[c_stiff_diag_c11, 2]
            __cse_21 = gy2[c_stiff_diag_c11, 2]
            kd2[n2_stiff_diag_c11] = kd2[n2_stiff_diag_c11] + w_stiff_diag_c11 * (__cse_20 * __cse_20 + __cse_21 * __cse_21)
            __cse_22 = gx2[c_stiff_diag_c11, 3]
            __cse_23 = gy2[c_stiff_diag_c11, 3]
            kd2[n3_stiff_diag_c11] = kd2[n3_stiff_diag_c11] + w_stiff_diag_c11 * (__cse_22 * __cse_22 + __cse_23 * __cse_23)
            return nothing
        end
end

function cuda_glue_root_geometry_b_7!(det_geom_cells_c13, c_geom_cells_c13, area3, y3_geom_cells_c13, y2_geom_cells_c13, gx3, __cse_25, y1_geom_cells_c13, x3_geom_cells_c13, x2_geom_cells_c13, gy3, x1_geom_cells_c13, __cse_24)
    @inbounds begin
            area3[c_geom_cells_c13] = 0.5det_geom_cells_c13
            gx3[c_geom_cells_c13, 1] = (y2_geom_cells_c13 - y3_geom_cells_c13) / det_geom_cells_c13
            gx3[c_geom_cells_c13, 2] = __cse_25 / det_geom_cells_c13
            gx3[c_geom_cells_c13, 3] = (y1_geom_cells_c13 - y2_geom_cells_c13) / det_geom_cells_c13
            gy3[c_geom_cells_c13, 1] = (x3_geom_cells_c13 - x2_geom_cells_c13) / det_geom_cells_c13
            gy3[c_geom_cells_c13, 2] = (x1_geom_cells_c13 - x3_geom_cells_c13) / det_geom_cells_c13
            gy3[c_geom_cells_c13, 3] = __cse_24 / det_geom_cells_c13
            return nothing
        end
end

function cuda_glue_root_geometry_b_8!(gx3, c_stiff_diag_c15, gy3, w_stiff_diag_c15, n1_stiff_diag_c15, kd3, n2_stiff_diag_c15, n3_stiff_diag_c15)
    @inbounds begin
            __cse_26 = gx3[c_stiff_diag_c15, 1]
            __cse_27 = gy3[c_stiff_diag_c15, 1]
            kd3[n1_stiff_diag_c15] = kd3[n1_stiff_diag_c15] + w_stiff_diag_c15 * (__cse_26 * __cse_26 + __cse_27 * __cse_27)
            __cse_28 = gx3[c_stiff_diag_c15, 2]
            __cse_29 = gy3[c_stiff_diag_c15, 2]
            kd3[n2_stiff_diag_c15] = kd3[n2_stiff_diag_c15] + w_stiff_diag_c15 * (__cse_28 * __cse_28 + __cse_29 * __cse_29)
            __cse_30 = gx3[c_stiff_diag_c15, 3]
            __cse_31 = gy3[c_stiff_diag_c15, 3]
            kd3[n3_stiff_diag_c15] = kd3[n3_stiff_diag_c15] + w_stiff_diag_c15 * (__cse_30 * __cse_30 + __cse_31 * __cse_31)
            return nothing
        end
end

function cuda_glue_root_geometry_b_9!(w_stiff_diag_c15b, __cse_33, __cse_34, __cse_32)
    @inbounds begin
            w_stiff_diag_c15b[1] = w_stiff_diag_c15b[1] + (__cse_32 * __cse_32 + __cse_33 * __cse_33) * __cse_34
            return nothing
        end
end

function cuda_glue_root_geometry_b_10!(__cse_36, gx3b, c_stiff_diag_c15)
    @inbounds begin
            gx3b[c_stiff_diag_c15, 3] = gx3b[c_stiff_diag_c15, 3] + (__cse_36 + __cse_36)
            return nothing
        end
end

function cuda_glue_root_geometry_b_11!(__cse_37, c_stiff_diag_c15, gy3b)
    @inbounds begin
            gy3b[c_stiff_diag_c15, 3] = gy3b[c_stiff_diag_c15, 3] + (__cse_37 + __cse_37)
            return nothing
        end
end

function cuda_glue_root_geometry_b_12!(__cse_38, __cse_39, __cse_40, w_stiff_diag_c15b)
    @inbounds begin
            w_stiff_diag_c15b[1] = w_stiff_diag_c15b[1] + (__cse_38 * __cse_38 + __cse_39 * __cse_39) * __cse_40
            return nothing
        end
end

function cuda_glue_root_geometry_b_13!(__cse_42, gx3b, c_stiff_diag_c15)
    @inbounds begin
            gx3b[c_stiff_diag_c15, 2] = gx3b[c_stiff_diag_c15, 2] + (__cse_42 + __cse_42)
            return nothing
        end
end

function cuda_glue_root_geometry_b_14!(c_stiff_diag_c15, gy3b, __cse_43)
    @inbounds begin
            gy3b[c_stiff_diag_c15, 2] = gy3b[c_stiff_diag_c15, 2] + (__cse_43 + __cse_43)
            return nothing
        end
end

function cuda_glue_root_geometry_b_15!(__cse_46, __cse_45, w_stiff_diag_c15b, __cse_44)
    @inbounds begin
            w_stiff_diag_c15b[1] = w_stiff_diag_c15b[1] + (__cse_44 * __cse_44 + __cse_45 * __cse_45) * __cse_46
            return nothing
        end
end

function cuda_glue_root_geometry_b_16!(gx3b, c_stiff_diag_c15, __cse_48)
    @inbounds begin
            gx3b[c_stiff_diag_c15, 1] = gx3b[c_stiff_diag_c15, 1] + (__cse_48 + __cse_48)
            return nothing
        end
end

function cuda_glue_root_geometry_b_17!(c_stiff_diag_c15, gy3b, __cse_49)
    @inbounds begin
            gy3b[c_stiff_diag_c15, 1] = gy3b[c_stiff_diag_c15, 1] + (__cse_49 + __cse_49)
            return nothing
        end
end

function cuda_glue_root_geometry_b_18!(w_stiff_diag_c15b, area3b, c_stiff_diag_c15)
    @inbounds begin
            __oldb_1 = w_stiff_diag_c15b[1]
            w_stiff_diag_c15b[1] = 0.0
            area3b[c_stiff_diag_c15] = area3b[c_stiff_diag_c15] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_19!(c_geom_cells_c13, gy3b)
    @inbounds begin
            gy3b[c_geom_cells_c13, 3] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_20!(c_geom_cells_c13, gy3b)
    @inbounds begin
            gy3b[c_geom_cells_c13, 2] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_21!(c_geom_cells_c13, gy3b)
    @inbounds begin
            gy3b[c_geom_cells_c13, 1] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_22!(gx3b, c_geom_cells_c13)
    @inbounds begin
            gx3b[c_geom_cells_c13, 3] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_23!(gx3b, c_geom_cells_c13)
    @inbounds begin
            gx3b[c_geom_cells_c13, 2] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_24!(gx3b, c_geom_cells_c13)
    @inbounds begin
            gx3b[c_geom_cells_c13, 1] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_25!(area3b, c_geom_cells_c13)
    @inbounds begin
            area3b[c_geom_cells_c13] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_26!(n3_geom_cells_c13, y3b, __oldb_1)
    @inbounds begin
            y3b[n3_geom_cells_c13] = y3b[n3_geom_cells_c13] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_27!(n2_geom_cells_c13, y3b, __oldb_1)
    @inbounds begin
            y3b[n2_geom_cells_c13] = y3b[n2_geom_cells_c13] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_28!(n1_geom_cells_c13, y3b, __oldb_1)
    @inbounds begin
            y3b[n1_geom_cells_c13] = y3b[n1_geom_cells_c13] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_29!(x3b, n3_geom_cells_c13, __oldb_1)
    @inbounds begin
            x3b[n3_geom_cells_c13] = x3b[n3_geom_cells_c13] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_30!(n2_geom_cells_c13, x3b, __oldb_1)
    @inbounds begin
            x3b[n2_geom_cells_c13] = x3b[n2_geom_cells_c13] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_31!(n1_geom_cells_c13, x3b, __oldb_1)
    @inbounds begin
            x3b[n1_geom_cells_c13] = x3b[n1_geom_cells_c13] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_32!(w_stiff_diag_c11b, __cse_68, __cse_69, __cse_67)
    @inbounds begin
            w_stiff_diag_c11b[1] = w_stiff_diag_c11b[1] + (__cse_67 * __cse_67 + __cse_68 * __cse_68) * __cse_69
            return nothing
        end
end

function cuda_glue_root_geometry_b_33!(c_stiff_diag_c11, __cse_71, gx2b)
    @inbounds begin
            gx2b[c_stiff_diag_c11, 3] = gx2b[c_stiff_diag_c11, 3] + (__cse_71 + __cse_71)
            return nothing
        end
end

function cuda_glue_root_geometry_b_34!(gy2b, __cse_72, c_stiff_diag_c11)
    @inbounds begin
            gy2b[c_stiff_diag_c11, 3] = gy2b[c_stiff_diag_c11, 3] + (__cse_72 + __cse_72)
            return nothing
        end
end

function cuda_glue_root_geometry_b_35!(w_stiff_diag_c11b, __cse_74, __cse_75, __cse_73)
    @inbounds begin
            w_stiff_diag_c11b[1] = w_stiff_diag_c11b[1] + (__cse_73 * __cse_73 + __cse_74 * __cse_74) * __cse_75
            return nothing
        end
end

function cuda_glue_root_geometry_b_36!(__cse_77, c_stiff_diag_c11, gx2b)
    @inbounds begin
            gx2b[c_stiff_diag_c11, 2] = gx2b[c_stiff_diag_c11, 2] + (__cse_77 + __cse_77)
            return nothing
        end
end

function cuda_glue_root_geometry_b_37!(gy2b, c_stiff_diag_c11, __cse_78)
    @inbounds begin
            gy2b[c_stiff_diag_c11, 2] = gy2b[c_stiff_diag_c11, 2] + (__cse_78 + __cse_78)
            return nothing
        end
end

function cuda_glue_root_geometry_b_38!(w_stiff_diag_c11b, __cse_79, __cse_80, __cse_81)
    @inbounds begin
            w_stiff_diag_c11b[1] = w_stiff_diag_c11b[1] + (__cse_79 * __cse_79 + __cse_80 * __cse_80) * __cse_81
            return nothing
        end
end

function cuda_glue_root_geometry_b_39!(c_stiff_diag_c11, __cse_83, gx2b)
    @inbounds begin
            gx2b[c_stiff_diag_c11, 1] = gx2b[c_stiff_diag_c11, 1] + (__cse_83 + __cse_83)
            return nothing
        end
end

function cuda_glue_root_geometry_b_40!(gy2b, c_stiff_diag_c11, __cse_84)
    @inbounds begin
            gy2b[c_stiff_diag_c11, 1] = gy2b[c_stiff_diag_c11, 1] + (__cse_84 + __cse_84)
            return nothing
        end
end

function cuda_glue_root_geometry_b_41!(w_stiff_diag_c11b, area2b, c_stiff_diag_c11)
    @inbounds begin
            __oldb_1 = w_stiff_diag_c11b[1]
            w_stiff_diag_c11b[1] = 0.0
            area2b[c_stiff_diag_c11] = area2b[c_stiff_diag_c11] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_42!(gy2b, c_geom_cells_c9)
    @inbounds begin
            gy2b[c_geom_cells_c9, 3] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_43!(gy2b, c_geom_cells_c9)
    @inbounds begin
            gy2b[c_geom_cells_c9, 2] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_44!(gy2b, c_geom_cells_c9)
    @inbounds begin
            gy2b[c_geom_cells_c9, 1] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_45!(c_geom_cells_c9, gx2b)
    @inbounds begin
            gx2b[c_geom_cells_c9, 3] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_46!(c_geom_cells_c9, gx2b)
    @inbounds begin
            gx2b[c_geom_cells_c9, 2] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_47!(c_geom_cells_c9, gx2b)
    @inbounds begin
            gx2b[c_geom_cells_c9, 1] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_48!(area2b, c_geom_cells_c9)
    @inbounds begin
            area2b[c_geom_cells_c9] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_49!(y2b, __oldb_1, n3_geom_cells_c9)
    @inbounds begin
            y2b[n3_geom_cells_c9] = y2b[n3_geom_cells_c9] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_50!(y2b, __oldb_1, n2_geom_cells_c9)
    @inbounds begin
            y2b[n2_geom_cells_c9] = y2b[n2_geom_cells_c9] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_51!(n1_geom_cells_c9, y2b, __oldb_1)
    @inbounds begin
            y2b[n1_geom_cells_c9] = y2b[n1_geom_cells_c9] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_52!(x2b, __oldb_1, n3_geom_cells_c9)
    @inbounds begin
            x2b[n3_geom_cells_c9] = x2b[n3_geom_cells_c9] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_53!(x2b, __oldb_1, n2_geom_cells_c9)
    @inbounds begin
            x2b[n2_geom_cells_c9] = x2b[n2_geom_cells_c9] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_54!(n1_geom_cells_c9, x2b, __oldb_1)
    @inbounds begin
            x2b[n1_geom_cells_c9] = x2b[n1_geom_cells_c9] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_55!(w_stiff_diag_c7b, __cse_102, __cse_104, __cse_103)
    @inbounds begin
            w_stiff_diag_c7b[1] = w_stiff_diag_c7b[1] + (__cse_102 * __cse_102 + __cse_103 * __cse_103) * __cse_104
            return nothing
        end
end

function cuda_glue_root_geometry_b_56!(gx1b, c_stiff_diag_c7, __cse_106)
    @inbounds begin
            gx1b[c_stiff_diag_c7, 3] = gx1b[c_stiff_diag_c7, 3] + (__cse_106 + __cse_106)
            return nothing
        end
end

function cuda_glue_root_geometry_b_57!(gy1b, c_stiff_diag_c7, __cse_107)
    @inbounds begin
            gy1b[c_stiff_diag_c7, 3] = gy1b[c_stiff_diag_c7, 3] + (__cse_107 + __cse_107)
            return nothing
        end
end

function cuda_glue_root_geometry_b_58!(w_stiff_diag_c7b, __cse_109, __cse_110, __cse_108)
    @inbounds begin
            w_stiff_diag_c7b[1] = w_stiff_diag_c7b[1] + (__cse_108 * __cse_108 + __cse_109 * __cse_109) * __cse_110
            return nothing
        end
end

function cuda_glue_root_geometry_b_59!(gx1b, c_stiff_diag_c7, __cse_112)
    @inbounds begin
            gx1b[c_stiff_diag_c7, 2] = gx1b[c_stiff_diag_c7, 2] + (__cse_112 + __cse_112)
            return nothing
        end
end

function cuda_glue_root_geometry_b_60!(gy1b, __cse_113, c_stiff_diag_c7)
    @inbounds begin
            gy1b[c_stiff_diag_c7, 2] = gy1b[c_stiff_diag_c7, 2] + (__cse_113 + __cse_113)
            return nothing
        end
end

function cuda_glue_root_geometry_b_61!(w_stiff_diag_c7b, __cse_114, __cse_115, __cse_116)
    @inbounds begin
            w_stiff_diag_c7b[1] = w_stiff_diag_c7b[1] + (__cse_114 * __cse_114 + __cse_115 * __cse_115) * __cse_116
            return nothing
        end
end

function cuda_glue_root_geometry_b_62!(__cse_118, gx1b, c_stiff_diag_c7)
    @inbounds begin
            gx1b[c_stiff_diag_c7, 1] = gx1b[c_stiff_diag_c7, 1] + (__cse_118 + __cse_118)
            return nothing
        end
end

function cuda_glue_root_geometry_b_63!(gy1b, c_stiff_diag_c7, __cse_119)
    @inbounds begin
            gy1b[c_stiff_diag_c7, 1] = gy1b[c_stiff_diag_c7, 1] + (__cse_119 + __cse_119)
            return nothing
        end
end

function cuda_glue_root_geometry_b_64!(w_stiff_diag_c7b, area1b, c_stiff_diag_c7)
    @inbounds begin
            __oldb_1 = w_stiff_diag_c7b[1]
            w_stiff_diag_c7b[1] = 0.0
            area1b[c_stiff_diag_c7] = area1b[c_stiff_diag_c7] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_65!(gy1b, c_geom_cells_c5)
    @inbounds begin
            gy1b[c_geom_cells_c5, 3] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_66!(gy1b, c_geom_cells_c5)
    @inbounds begin
            gy1b[c_geom_cells_c5, 2] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_67!(gy1b, c_geom_cells_c5)
    @inbounds begin
            gy1b[c_geom_cells_c5, 1] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_68!(c_geom_cells_c5, gx1b)
    @inbounds begin
            gx1b[c_geom_cells_c5, 3] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_69!(c_geom_cells_c5, gx1b)
    @inbounds begin
            gx1b[c_geom_cells_c5, 2] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_70!(c_geom_cells_c5, gx1b)
    @inbounds begin
            gx1b[c_geom_cells_c5, 1] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_71!(area1b, c_geom_cells_c5)
    @inbounds begin
            area1b[c_geom_cells_c5] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_72!(y1b, __oldb_1, n3_geom_cells_c5)
    @inbounds begin
            y1b[n3_geom_cells_c5] = y1b[n3_geom_cells_c5] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_73!(n2_geom_cells_c5, y1b, __oldb_1)
    @inbounds begin
            y1b[n2_geom_cells_c5] = y1b[n2_geom_cells_c5] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_74!(n1_geom_cells_c5, y1b, __oldb_1)
    @inbounds begin
            y1b[n1_geom_cells_c5] = y1b[n1_geom_cells_c5] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_75!(x1b, __oldb_1, n3_geom_cells_c5)
    @inbounds begin
            x1b[n3_geom_cells_c5] = x1b[n3_geom_cells_c5] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_76!(n2_geom_cells_c5, x1b, __oldb_1)
    @inbounds begin
            x1b[n2_geom_cells_c5] = x1b[n2_geom_cells_c5] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_77!(n1_geom_cells_c5, x1b, __oldb_1)
    @inbounds begin
            x1b[n1_geom_cells_c5] = x1b[n1_geom_cells_c5] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_78!(w_stiff_diag_c3b, __cse_137, __cse_138, __cse_139)
    @inbounds begin
            w_stiff_diag_c3b[1] = w_stiff_diag_c3b[1] + (__cse_137 * __cse_137 + __cse_138 * __cse_138) * __cse_139
            return nothing
        end
end

function cuda_glue_root_geometry_b_79!(__cse_141, gx0b, c_stiff_diag_c3)
    @inbounds begin
            gx0b[c_stiff_diag_c3, 3] = gx0b[c_stiff_diag_c3, 3] + (__cse_141 + __cse_141)
            return nothing
        end
end

function cuda_glue_root_geometry_b_80!(gy0b, __cse_142, c_stiff_diag_c3)
    @inbounds begin
            gy0b[c_stiff_diag_c3, 3] = gy0b[c_stiff_diag_c3, 3] + (__cse_142 + __cse_142)
            return nothing
        end
end

function cuda_glue_root_geometry_b_81!(w_stiff_diag_c3b, __cse_145, __cse_143, __cse_144)
    @inbounds begin
            w_stiff_diag_c3b[1] = w_stiff_diag_c3b[1] + (__cse_143 * __cse_143 + __cse_144 * __cse_144) * __cse_145
            return nothing
        end
end

function cuda_glue_root_geometry_b_82!(gx0b, c_stiff_diag_c3, __cse_147)
    @inbounds begin
            gx0b[c_stiff_diag_c3, 2] = gx0b[c_stiff_diag_c3, 2] + (__cse_147 + __cse_147)
            return nothing
        end
end

function cuda_glue_root_geometry_b_83!(gy0b, __cse_148, c_stiff_diag_c3)
    @inbounds begin
            gy0b[c_stiff_diag_c3, 2] = gy0b[c_stiff_diag_c3, 2] + (__cse_148 + __cse_148)
            return nothing
        end
end

function cuda_glue_root_geometry_b_84!(w_stiff_diag_c3b, __cse_150, __cse_151, __cse_149)
    @inbounds begin
            w_stiff_diag_c3b[1] = w_stiff_diag_c3b[1] + (__cse_149 * __cse_149 + __cse_150 * __cse_150) * __cse_151
            return nothing
        end
end

function cuda_glue_root_geometry_b_85!(gx0b, c_stiff_diag_c3, __cse_153)
    @inbounds begin
            gx0b[c_stiff_diag_c3, 1] = gx0b[c_stiff_diag_c3, 1] + (__cse_153 + __cse_153)
            return nothing
        end
end

function cuda_glue_root_geometry_b_86!(gy0b, c_stiff_diag_c3, __cse_154)
    @inbounds begin
            gy0b[c_stiff_diag_c3, 1] = gy0b[c_stiff_diag_c3, 1] + (__cse_154 + __cse_154)
            return nothing
        end
end

function cuda_glue_root_geometry_b_87!(w_stiff_diag_c3b, area0b, c_stiff_diag_c3)
    @inbounds begin
            __oldb_1 = w_stiff_diag_c3b[1]
            w_stiff_diag_c3b[1] = 0.0
            area0b[c_stiff_diag_c3] = area0b[c_stiff_diag_c3] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_88!(gy0b, c_geom_cells_c1)
    @inbounds begin
            gy0b[c_geom_cells_c1, 3] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_89!(gy0b, c_geom_cells_c1)
    @inbounds begin
            gy0b[c_geom_cells_c1, 2] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_90!(gy0b, c_geom_cells_c1)
    @inbounds begin
            gy0b[c_geom_cells_c1, 1] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_91!(gx0b, c_geom_cells_c1)
    @inbounds begin
            gx0b[c_geom_cells_c1, 3] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_92!(gx0b, c_geom_cells_c1)
    @inbounds begin
            gx0b[c_geom_cells_c1, 2] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_93!(gx0b, c_geom_cells_c1)
    @inbounds begin
            gx0b[c_geom_cells_c1, 1] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_94!(area0b, c_geom_cells_c1)
    @inbounds begin
            area0b[c_geom_cells_c1] = 0.0
            return nothing
        end
end

function cuda_glue_root_geometry_b_95!(n3_geom_cells_c1, __oldb_1, y0b)
    @inbounds begin
            y0b[n3_geom_cells_c1] = y0b[n3_geom_cells_c1] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_96!(__oldb_1, n2_geom_cells_c1, y0b)
    @inbounds begin
            y0b[n2_geom_cells_c1] = y0b[n2_geom_cells_c1] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_97!(n1_geom_cells_c1, __oldb_1, y0b)
    @inbounds begin
            y0b[n1_geom_cells_c1] = y0b[n1_geom_cells_c1] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_98!(n3_geom_cells_c1, __oldb_1, x0b)
    @inbounds begin
            x0b[n3_geom_cells_c1] = x0b[n3_geom_cells_c1] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_99!(__oldb_1, x0b, n2_geom_cells_c1)
    @inbounds begin
            x0b[n2_geom_cells_c1] = x0b[n2_geom_cells_c1] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_geometry_b_100!(n1_geom_cells_c1, __oldb_1, x0b)
    @inbounds begin
            x0b[n1_geom_cells_c1] = x0b[n1_geom_cells_c1] + __oldb_1
            return nothing
        end
end

function cuda_kernel_root_geometry_1!(__inl_geom_cells_1_4, area0, c2v0, gx0, gy0, x0, y0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_geom_cells_1_4 - 1, 1) + 1
                return nothing
            end
            c_geom_cells_c1 = 1 + (__tid - 1)
            n1_geom_cells_c1 = c2v0[c_geom_cells_c1, 1]
            n2_geom_cells_c1 = c2v0[c_geom_cells_c1, 2]
            n3_geom_cells_c1 = c2v0[c_geom_cells_c1, 3]
            x1_geom_cells_c1 = x0[n1_geom_cells_c1]
            x2_geom_cells_c1 = x0[n2_geom_cells_c1]
            x3_geom_cells_c1 = x0[n3_geom_cells_c1]
            y1_geom_cells_c1 = y0[n1_geom_cells_c1]
            y2_geom_cells_c1 = y0[n2_geom_cells_c1]
            y3_geom_cells_c1 = y0[n3_geom_cells_c1]
            det_geom_cells_c1 = (x2_geom_cells_c1 - x1_geom_cells_c1) * (y3_geom_cells_c1 - y1_geom_cells_c1) - (x3_geom_cells_c1 - x1_geom_cells_c1) * (y2_geom_cells_c1 - y1_geom_cells_c1)
            area0[c_geom_cells_c1] = 0.5det_geom_cells_c1
            gx0[c_geom_cells_c1, 1] = (y2_geom_cells_c1 - y3_geom_cells_c1) / det_geom_cells_c1
            gx0[c_geom_cells_c1, 2] = (y3_geom_cells_c1 - y1_geom_cells_c1) / det_geom_cells_c1
            gx0[c_geom_cells_c1, 3] = (y1_geom_cells_c1 - y2_geom_cells_c1) / det_geom_cells_c1
            gy0[c_geom_cells_c1, 1] = (x3_geom_cells_c1 - x2_geom_cells_c1) / det_geom_cells_c1
            gy0[c_geom_cells_c1, 2] = (x1_geom_cells_c1 - x3_geom_cells_c1) / det_geom_cells_c1
            gy0[c_geom_cells_c1, 3] = (x2_geom_cells_c1 - x1_geom_cells_c1) / det_geom_cells_c1
            return nothing
        end
end

function cuda_kernel_root_geometry_2!(__inl_lumped_mass_2_4, m0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_2_4 - 1, 1) + 1
                return nothing
            end
            i_lumped_mass_c2 = 1 + (__tid - 1)
            m0[i_lumped_mass_c2] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_3!(__inl_lumped_mass_2_3, area0, c2v0, m0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_2_3 - 1, 1) + 1
                return nothing
            end
            c_lumped_mass_c2 = 1 + (__tid - 1)
            n1_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 1]
            n2_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 2]
            n3_lumped_mass_c2 = c2v0[c_lumped_mass_c2, 3]
            w_lumped_mass_c2 = area0[c_lumped_mass_c2] / 3.0
            __stade_wa_add!(m0, n1_lumped_mass_c2, w_lumped_mass_c2)
            __stade_wa_add!(m0, n2_lumped_mass_c2, w_lumped_mass_c2)
            __stade_wa_add!(m0, n3_lumped_mass_c2, w_lumped_mass_c2)
            return nothing
        end
end

function cuda_kernel_root_geometry_4!(__inl_stiff_diag_3_6, kd0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_stiff_diag_3_6 - 1, 1) + 1
                return nothing
            end
            i_stiff_diag_c3 = 1 + (__tid - 1)
            kd0[i_stiff_diag_c3] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_5!(__inl_stiff_diag_3_5, area0, c2v0, gx0, gy0, kd0)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_stiff_diag_3_5 - 1, 1) + 1
                return nothing
            end
            c_stiff_diag_c3 = 1 + (__tid - 1)
            n1_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 1]
            n2_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 2]
            n3_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 3]
            w_stiff_diag_c3 = area0[c_stiff_diag_c3]
            __stade_wa_add!(kd0, n1_stiff_diag_c3, w_stiff_diag_c3 * (gx0[c_stiff_diag_c3, 1] * gx0[c_stiff_diag_c3, 1] + gy0[c_stiff_diag_c3, 1] * gy0[c_stiff_diag_c3, 1]))
            __stade_wa_add!(kd0, n2_stiff_diag_c3, w_stiff_diag_c3 * (gx0[c_stiff_diag_c3, 2] * gx0[c_stiff_diag_c3, 2] + gy0[c_stiff_diag_c3, 2] * gy0[c_stiff_diag_c3, 2]))
            __stade_wa_add!(kd0, n3_stiff_diag_c3, w_stiff_diag_c3 * (gx0[c_stiff_diag_c3, 3] * gx0[c_stiff_diag_c3, 3] + gy0[c_stiff_diag_c3, 3] * gy0[c_stiff_diag_c3, 3]))
            return nothing
        end
end

function cuda_kernel_root_geometry_6!(__inl_midpoints_4_4, par1, x0, x1, y0, y1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_midpoints_4_4 - 1, 1) + 1
                return nothing
            end
            i_midpoints_c4 = 1 + (__tid - 1)
            p1_midpoints_c4 = par1[i_midpoints_c4, 1]
            p2_midpoints_c4 = par1[i_midpoints_c4, 2]
            x1[i_midpoints_c4] = 0.5 * (x0[p1_midpoints_c4] + x0[p2_midpoints_c4])
            y1[i_midpoints_c4] = 0.5 * (y0[p1_midpoints_c4] + y0[p2_midpoints_c4])
            return nothing
        end
end

function cuda_kernel_root_geometry_7!(__inl_geom_cells_5_4, area1, c2v1, gx1, gy1, x1, y1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_geom_cells_5_4 - 1, 1) + 1
                return nothing
            end
            c_geom_cells_c5 = 1 + (__tid - 1)
            n1_geom_cells_c5 = c2v1[c_geom_cells_c5, 1]
            n2_geom_cells_c5 = c2v1[c_geom_cells_c5, 2]
            n3_geom_cells_c5 = c2v1[c_geom_cells_c5, 3]
            x1_geom_cells_c5 = x1[n1_geom_cells_c5]
            x2_geom_cells_c5 = x1[n2_geom_cells_c5]
            x3_geom_cells_c5 = x1[n3_geom_cells_c5]
            y1_geom_cells_c5 = y1[n1_geom_cells_c5]
            y2_geom_cells_c5 = y1[n2_geom_cells_c5]
            y3_geom_cells_c5 = y1[n3_geom_cells_c5]
            det_geom_cells_c5 = (x2_geom_cells_c5 - x1_geom_cells_c5) * (y3_geom_cells_c5 - y1_geom_cells_c5) - (x3_geom_cells_c5 - x1_geom_cells_c5) * (y2_geom_cells_c5 - y1_geom_cells_c5)
            area1[c_geom_cells_c5] = 0.5det_geom_cells_c5
            gx1[c_geom_cells_c5, 1] = (y2_geom_cells_c5 - y3_geom_cells_c5) / det_geom_cells_c5
            gx1[c_geom_cells_c5, 2] = (y3_geom_cells_c5 - y1_geom_cells_c5) / det_geom_cells_c5
            gx1[c_geom_cells_c5, 3] = (y1_geom_cells_c5 - y2_geom_cells_c5) / det_geom_cells_c5
            gy1[c_geom_cells_c5, 1] = (x3_geom_cells_c5 - x2_geom_cells_c5) / det_geom_cells_c5
            gy1[c_geom_cells_c5, 2] = (x1_geom_cells_c5 - x3_geom_cells_c5) / det_geom_cells_c5
            gy1[c_geom_cells_c5, 3] = (x2_geom_cells_c5 - x1_geom_cells_c5) / det_geom_cells_c5
            return nothing
        end
end

function cuda_kernel_root_geometry_8!(__inl_lumped_mass_6_4, m1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_6_4 - 1, 1) + 1
                return nothing
            end
            i_lumped_mass_c6 = 1 + (__tid - 1)
            m1[i_lumped_mass_c6] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_9!(__inl_lumped_mass_6_3, area1, c2v1, m1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_6_3 - 1, 1) + 1
                return nothing
            end
            c_lumped_mass_c6 = 1 + (__tid - 1)
            n1_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 1]
            n2_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 2]
            n3_lumped_mass_c6 = c2v1[c_lumped_mass_c6, 3]
            w_lumped_mass_c6 = area1[c_lumped_mass_c6] / 3.0
            __stade_wa_add!(m1, n1_lumped_mass_c6, w_lumped_mass_c6)
            __stade_wa_add!(m1, n2_lumped_mass_c6, w_lumped_mass_c6)
            __stade_wa_add!(m1, n3_lumped_mass_c6, w_lumped_mass_c6)
            return nothing
        end
end

function cuda_kernel_root_geometry_10!(__inl_stiff_diag_7_6, kd1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_stiff_diag_7_6 - 1, 1) + 1
                return nothing
            end
            i_stiff_diag_c7 = 1 + (__tid - 1)
            kd1[i_stiff_diag_c7] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_11!(__inl_stiff_diag_7_5, area1, c2v1, gx1, gy1, kd1)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_stiff_diag_7_5 - 1, 1) + 1
                return nothing
            end
            c_stiff_diag_c7 = 1 + (__tid - 1)
            n1_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 1]
            n2_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 2]
            n3_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 3]
            w_stiff_diag_c7 = area1[c_stiff_diag_c7]
            __stade_wa_add!(kd1, n1_stiff_diag_c7, w_stiff_diag_c7 * (gx1[c_stiff_diag_c7, 1] * gx1[c_stiff_diag_c7, 1] + gy1[c_stiff_diag_c7, 1] * gy1[c_stiff_diag_c7, 1]))
            __stade_wa_add!(kd1, n2_stiff_diag_c7, w_stiff_diag_c7 * (gx1[c_stiff_diag_c7, 2] * gx1[c_stiff_diag_c7, 2] + gy1[c_stiff_diag_c7, 2] * gy1[c_stiff_diag_c7, 2]))
            __stade_wa_add!(kd1, n3_stiff_diag_c7, w_stiff_diag_c7 * (gx1[c_stiff_diag_c7, 3] * gx1[c_stiff_diag_c7, 3] + gy1[c_stiff_diag_c7, 3] * gy1[c_stiff_diag_c7, 3]))
            return nothing
        end
end

function cuda_kernel_root_geometry_12!(__inl_midpoints_8_4, par2, x1, x2, y1, y2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_midpoints_8_4 - 1, 1) + 1
                return nothing
            end
            i_midpoints_c8 = 1 + (__tid - 1)
            p1_midpoints_c8 = par2[i_midpoints_c8, 1]
            p2_midpoints_c8 = par2[i_midpoints_c8, 2]
            x2[i_midpoints_c8] = 0.5 * (x1[p1_midpoints_c8] + x1[p2_midpoints_c8])
            y2[i_midpoints_c8] = 0.5 * (y1[p1_midpoints_c8] + y1[p2_midpoints_c8])
            return nothing
        end
end

function cuda_kernel_root_geometry_13!(__inl_geom_cells_9_4, area2, c2v2, gx2, gy2, x2, y2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_geom_cells_9_4 - 1, 1) + 1
                return nothing
            end
            c_geom_cells_c9 = 1 + (__tid - 1)
            n1_geom_cells_c9 = c2v2[c_geom_cells_c9, 1]
            n2_geom_cells_c9 = c2v2[c_geom_cells_c9, 2]
            n3_geom_cells_c9 = c2v2[c_geom_cells_c9, 3]
            x1_geom_cells_c9 = x2[n1_geom_cells_c9]
            x2_geom_cells_c9 = x2[n2_geom_cells_c9]
            x3_geom_cells_c9 = x2[n3_geom_cells_c9]
            y1_geom_cells_c9 = y2[n1_geom_cells_c9]
            y2_geom_cells_c9 = y2[n2_geom_cells_c9]
            y3_geom_cells_c9 = y2[n3_geom_cells_c9]
            det_geom_cells_c9 = (x2_geom_cells_c9 - x1_geom_cells_c9) * (y3_geom_cells_c9 - y1_geom_cells_c9) - (x3_geom_cells_c9 - x1_geom_cells_c9) * (y2_geom_cells_c9 - y1_geom_cells_c9)
            area2[c_geom_cells_c9] = 0.5det_geom_cells_c9
            gx2[c_geom_cells_c9, 1] = (y2_geom_cells_c9 - y3_geom_cells_c9) / det_geom_cells_c9
            gx2[c_geom_cells_c9, 2] = (y3_geom_cells_c9 - y1_geom_cells_c9) / det_geom_cells_c9
            gx2[c_geom_cells_c9, 3] = (y1_geom_cells_c9 - y2_geom_cells_c9) / det_geom_cells_c9
            gy2[c_geom_cells_c9, 1] = (x3_geom_cells_c9 - x2_geom_cells_c9) / det_geom_cells_c9
            gy2[c_geom_cells_c9, 2] = (x1_geom_cells_c9 - x3_geom_cells_c9) / det_geom_cells_c9
            gy2[c_geom_cells_c9, 3] = (x2_geom_cells_c9 - x1_geom_cells_c9) / det_geom_cells_c9
            return nothing
        end
end

function cuda_kernel_root_geometry_14!(__inl_lumped_mass_10_4, m2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_10_4 - 1, 1) + 1
                return nothing
            end
            i_lumped_mass_c10 = 1 + (__tid - 1)
            m2[i_lumped_mass_c10] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_15!(__inl_lumped_mass_10_3, area2, c2v2, m2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_10_3 - 1, 1) + 1
                return nothing
            end
            c_lumped_mass_c10 = 1 + (__tid - 1)
            n1_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 1]
            n2_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 2]
            n3_lumped_mass_c10 = c2v2[c_lumped_mass_c10, 3]
            w_lumped_mass_c10 = area2[c_lumped_mass_c10] / 3.0
            __stade_wa_add!(m2, n1_lumped_mass_c10, w_lumped_mass_c10)
            __stade_wa_add!(m2, n2_lumped_mass_c10, w_lumped_mass_c10)
            __stade_wa_add!(m2, n3_lumped_mass_c10, w_lumped_mass_c10)
            return nothing
        end
end

function cuda_kernel_root_geometry_16!(__inl_stiff_diag_11_6, kd2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_stiff_diag_11_6 - 1, 1) + 1
                return nothing
            end
            i_stiff_diag_c11 = 1 + (__tid - 1)
            kd2[i_stiff_diag_c11] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_17!(__inl_stiff_diag_11_5, area2, c2v2, gx2, gy2, kd2)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_stiff_diag_11_5 - 1, 1) + 1
                return nothing
            end
            c_stiff_diag_c11 = 1 + (__tid - 1)
            n1_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 1]
            n2_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 2]
            n3_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 3]
            w_stiff_diag_c11 = area2[c_stiff_diag_c11]
            __stade_wa_add!(kd2, n1_stiff_diag_c11, w_stiff_diag_c11 * (gx2[c_stiff_diag_c11, 1] * gx2[c_stiff_diag_c11, 1] + gy2[c_stiff_diag_c11, 1] * gy2[c_stiff_diag_c11, 1]))
            __stade_wa_add!(kd2, n2_stiff_diag_c11, w_stiff_diag_c11 * (gx2[c_stiff_diag_c11, 2] * gx2[c_stiff_diag_c11, 2] + gy2[c_stiff_diag_c11, 2] * gy2[c_stiff_diag_c11, 2]))
            __stade_wa_add!(kd2, n3_stiff_diag_c11, w_stiff_diag_c11 * (gx2[c_stiff_diag_c11, 3] * gx2[c_stiff_diag_c11, 3] + gy2[c_stiff_diag_c11, 3] * gy2[c_stiff_diag_c11, 3]))
            return nothing
        end
end

function cuda_kernel_root_geometry_18!(__inl_midpoints_12_4, par3, x2, x3, y2, y3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_midpoints_12_4 - 1, 1) + 1
                return nothing
            end
            i_midpoints_c12 = 1 + (__tid - 1)
            p1_midpoints_c12 = par3[i_midpoints_c12, 1]
            p2_midpoints_c12 = par3[i_midpoints_c12, 2]
            x3[i_midpoints_c12] = 0.5 * (x2[p1_midpoints_c12] + x2[p2_midpoints_c12])
            y3[i_midpoints_c12] = 0.5 * (y2[p1_midpoints_c12] + y2[p2_midpoints_c12])
            return nothing
        end
end

function cuda_kernel_root_geometry_19!(__inl_geom_cells_13_4, area3, c2v3, gx3, gy3, x3, y3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_geom_cells_13_4 - 1, 1) + 1
                return nothing
            end
            c_geom_cells_c13 = 1 + (__tid - 1)
            n1_geom_cells_c13 = c2v3[c_geom_cells_c13, 1]
            n2_geom_cells_c13 = c2v3[c_geom_cells_c13, 2]
            n3_geom_cells_c13 = c2v3[c_geom_cells_c13, 3]
            x1_geom_cells_c13 = x3[n1_geom_cells_c13]
            x2_geom_cells_c13 = x3[n2_geom_cells_c13]
            x3_geom_cells_c13 = x3[n3_geom_cells_c13]
            y1_geom_cells_c13 = y3[n1_geom_cells_c13]
            y2_geom_cells_c13 = y3[n2_geom_cells_c13]
            y3_geom_cells_c13 = y3[n3_geom_cells_c13]
            det_geom_cells_c13 = (x2_geom_cells_c13 - x1_geom_cells_c13) * (y3_geom_cells_c13 - y1_geom_cells_c13) - (x3_geom_cells_c13 - x1_geom_cells_c13) * (y2_geom_cells_c13 - y1_geom_cells_c13)
            area3[c_geom_cells_c13] = 0.5det_geom_cells_c13
            gx3[c_geom_cells_c13, 1] = (y2_geom_cells_c13 - y3_geom_cells_c13) / det_geom_cells_c13
            gx3[c_geom_cells_c13, 2] = (y3_geom_cells_c13 - y1_geom_cells_c13) / det_geom_cells_c13
            gx3[c_geom_cells_c13, 3] = (y1_geom_cells_c13 - y2_geom_cells_c13) / det_geom_cells_c13
            gy3[c_geom_cells_c13, 1] = (x3_geom_cells_c13 - x2_geom_cells_c13) / det_geom_cells_c13
            gy3[c_geom_cells_c13, 2] = (x1_geom_cells_c13 - x3_geom_cells_c13) / det_geom_cells_c13
            gy3[c_geom_cells_c13, 3] = (x2_geom_cells_c13 - x1_geom_cells_c13) / det_geom_cells_c13
            return nothing
        end
end

function cuda_kernel_root_geometry_20!(__inl_lumped_mass_14_4, m3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_14_4 - 1, 1) + 1
                return nothing
            end
            i_lumped_mass_c14 = 1 + (__tid - 1)
            m3[i_lumped_mass_c14] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_21!(__inl_lumped_mass_14_3, area3, c2v3, m3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_14_3 - 1, 1) + 1
                return nothing
            end
            c_lumped_mass_c14 = 1 + (__tid - 1)
            n1_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 1]
            n2_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 2]
            n3_lumped_mass_c14 = c2v3[c_lumped_mass_c14, 3]
            w_lumped_mass_c14 = area3[c_lumped_mass_c14] / 3.0
            __stade_wa_add!(m3, n1_lumped_mass_c14, w_lumped_mass_c14)
            __stade_wa_add!(m3, n2_lumped_mass_c14, w_lumped_mass_c14)
            __stade_wa_add!(m3, n3_lumped_mass_c14, w_lumped_mass_c14)
            return nothing
        end
end

function cuda_kernel_root_geometry_22!(__inl_stiff_diag_15_6, kd3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_stiff_diag_15_6 - 1, 1) + 1
                return nothing
            end
            i_stiff_diag_c15 = 1 + (__tid - 1)
            kd3[i_stiff_diag_c15] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_23!(__inl_stiff_diag_15_5, area3, c2v3, gx3, gy3, kd3)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_stiff_diag_15_5 - 1, 1) + 1
                return nothing
            end
            c_stiff_diag_c15 = 1 + (__tid - 1)
            n1_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 1]
            n2_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 2]
            n3_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 3]
            w_stiff_diag_c15 = area3[c_stiff_diag_c15]
            __stade_wa_add!(kd3, n1_stiff_diag_c15, w_stiff_diag_c15 * (gx3[c_stiff_diag_c15, 1] * gx3[c_stiff_diag_c15, 1] + gy3[c_stiff_diag_c15, 1] * gy3[c_stiff_diag_c15, 1]))
            __stade_wa_add!(kd3, n2_stiff_diag_c15, w_stiff_diag_c15 * (gx3[c_stiff_diag_c15, 2] * gx3[c_stiff_diag_c15, 2] + gy3[c_stiff_diag_c15, 2] * gy3[c_stiff_diag_c15, 2]))
            __stade_wa_add!(kd3, n3_stiff_diag_c15, w_stiff_diag_c15 * (gx3[c_stiff_diag_c15, 3] * gx3[c_stiff_diag_c15, 3] + gy3[c_stiff_diag_c15, 3] * gy3[c_stiff_diag_c15, 3]))
            return nothing
        end
end

function initstacks_root_geometry_b_cuda()
    x1_geom_cells_c1_stack = Vector{Float64}()
    x2_geom_cells_c1_stack = Vector{Float64}()
    x3_geom_cells_c1_stack = Vector{Float64}()
    y1_geom_cells_c1_stack = Vector{Float64}()
    y2_geom_cells_c1_stack = Vector{Float64}()
    y3_geom_cells_c1_stack = Vector{Float64}()
    det_geom_cells_c1_stack = Vector{Float64}()
    w_stiff_diag_c3_stack = Vector{Float64}()
    x1_geom_cells_c5_stack = Vector{Float64}()
    x2_geom_cells_c5_stack = Vector{Float64}()
    x3_geom_cells_c5_stack = Vector{Float64}()
    y1_geom_cells_c5_stack = Vector{Float64}()
    y2_geom_cells_c5_stack = Vector{Float64}()
    y3_geom_cells_c5_stack = Vector{Float64}()
    det_geom_cells_c5_stack = Vector{Float64}()
    w_stiff_diag_c7_stack = Vector{Float64}()
    x1_geom_cells_c9_stack = Vector{Float64}()
    x2_geom_cells_c9_stack = Vector{Float64}()
    x3_geom_cells_c9_stack = Vector{Float64}()
    y1_geom_cells_c9_stack = Vector{Float64}()
    y2_geom_cells_c9_stack = Vector{Float64}()
    y3_geom_cells_c9_stack = Vector{Float64}()
    det_geom_cells_c9_stack = Vector{Float64}()
    w_stiff_diag_c11_stack = Vector{Float64}()
    x1_geom_cells_c13_stack = Vector{Float64}()
    x2_geom_cells_c13_stack = Vector{Float64}()
    x3_geom_cells_c13_stack = Vector{Float64}()
    y1_geom_cells_c13_stack = Vector{Float64}()
    y2_geom_cells_c13_stack = Vector{Float64}()
    y3_geom_cells_c13_stack = Vector{Float64}()
    det_geom_cells_c13_stack = Vector{Float64}()
    w_stiff_diag_c15_stack = Vector{Float64}()
    return (x1_geom_cells_c1_stack, x2_geom_cells_c1_stack, x3_geom_cells_c1_stack, y1_geom_cells_c1_stack, y2_geom_cells_c1_stack, y3_geom_cells_c1_stack, det_geom_cells_c1_stack, w_stiff_diag_c3_stack, x1_geom_cells_c5_stack, x2_geom_cells_c5_stack, x3_geom_cells_c5_stack, y1_geom_cells_c5_stack, y2_geom_cells_c5_stack, y3_geom_cells_c5_stack, det_geom_cells_c5_stack, w_stiff_diag_c7_stack, x1_geom_cells_c9_stack, x2_geom_cells_c9_stack, x3_geom_cells_c9_stack, y1_geom_cells_c9_stack, y2_geom_cells_c9_stack, y3_geom_cells_c9_stack, det_geom_cells_c9_stack, w_stiff_diag_c11_stack, x1_geom_cells_c13_stack, x2_geom_cells_c13_stack, x3_geom_cells_c13_stack, y1_geom_cells_c13_stack, y2_geom_cells_c13_stack, y3_geom_cells_c13_stack, det_geom_cells_c13_stack, w_stiff_diag_c15_stack)
end

function root_geometry_b_cuda(x0, x0b, y0, y0b, c2v0, area0, area0b, gx0, gx0b, gy0, gy0b, m0, m0b, kd0, kd0b, x1, x1b, y1, y1b, c2v1, area1, area1b, gx1, gx1b, gy1, gy1b, m1, m1b, kd1, kd1b, par1, x2, x2b, y2, y2b, c2v2, area2, area2b, gx2, gx2b, gy2, gy2b, m2, m2b, kd2, kd2b, par2, x3, x3b, y3, y3b, c2v3, area3, area3b, gx3, gx3b, gy3, gy3b, m3, m3b, kd3, kd3b, par3, x1_geom_cells_c1_stack, x2_geom_cells_c1_stack, x3_geom_cells_c1_stack, y1_geom_cells_c1_stack, y2_geom_cells_c1_stack, y3_geom_cells_c1_stack, det_geom_cells_c1_stack, w_stiff_diag_c3_stack, x1_geom_cells_c5_stack, x2_geom_cells_c5_stack, x3_geom_cells_c5_stack, y1_geom_cells_c5_stack, y2_geom_cells_c5_stack, y3_geom_cells_c5_stack, det_geom_cells_c5_stack, w_stiff_diag_c7_stack, x1_geom_cells_c9_stack, x2_geom_cells_c9_stack, x3_geom_cells_c9_stack, y1_geom_cells_c9_stack, y2_geom_cells_c9_stack, y3_geom_cells_c9_stack, det_geom_cells_c9_stack, w_stiff_diag_c11_stack, x1_geom_cells_c13_stack, x2_geom_cells_c13_stack, x3_geom_cells_c13_stack, y1_geom_cells_c13_stack, y2_geom_cells_c13_stack, y3_geom_cells_c13_stack, det_geom_cells_c13_stack, w_stiff_diag_c15_stack)
    w_stiff_diag_c11b = CuArray([0.0])
    w_stiff_diag_c15b = CuArray([0.0])
    w_stiff_diag_c3b = CuArray([0.0])
    w_stiff_diag_c7b = CuArray([0.0])
    nthread_per_block = 256
    det_geom_cells_c1 = 0.0
    det_geom_cells_c13 = 0.0
    det_geom_cells_c5 = 0.0
    det_geom_cells_c9 = 0.0
    w_lumped_mass_c10 = 0.0
    w_lumped_mass_c14 = 0.0
    w_lumped_mass_c2 = 0.0
    w_lumped_mass_c6 = 0.0
    w_stiff_diag_c11 = 0.0
    w_stiff_diag_c15 = 0.0
    w_stiff_diag_c3 = 0.0
    w_stiff_diag_c7 = 0.0
    x1_geom_cells_c1 = 0.0
    x1_geom_cells_c13 = 0.0
    x1_geom_cells_c5 = 0.0
    x1_geom_cells_c9 = 0.0
    x2_geom_cells_c1 = 0.0
    x2_geom_cells_c13 = 0.0
    x2_geom_cells_c5 = 0.0
    x2_geom_cells_c9 = 0.0
    x3_geom_cells_c1 = 0.0
    x3_geom_cells_c13 = 0.0
    x3_geom_cells_c5 = 0.0
    x3_geom_cells_c9 = 0.0
    y1_geom_cells_c1 = 0.0
    y1_geom_cells_c13 = 0.0
    y1_geom_cells_c5 = 0.0
    y1_geom_cells_c9 = 0.0
    y2_geom_cells_c1 = 0.0
    y2_geom_cells_c13 = 0.0
    y2_geom_cells_c5 = 0.0
    y2_geom_cells_c9 = 0.0
    y3_geom_cells_c1 = 0.0
    y3_geom_cells_c13 = 0.0
    y3_geom_cells_c5 = 0.0
    y3_geom_cells_c9 = 0.0
    det_geom_cells_c1b = 0.0
    det_geom_cells_c13b = 0.0
    det_geom_cells_c5b = 0.0
    det_geom_cells_c9b = 0.0
    w_lumped_mass_c10b = 0.0
    w_lumped_mass_c14b = 0.0
    w_lumped_mass_c2b = 0.0
    w_lumped_mass_c6b = 0.0
    x1_geom_cells_c1b = 0.0
    x1_geom_cells_c13b = 0.0
    x1_geom_cells_c5b = 0.0
    x1_geom_cells_c9b = 0.0
    x2_geom_cells_c1b = 0.0
    x2_geom_cells_c13b = 0.0
    x2_geom_cells_c5b = 0.0
    x2_geom_cells_c9b = 0.0
    x3_geom_cells_c1b = 0.0
    x3_geom_cells_c13b = 0.0
    x3_geom_cells_c5b = 0.0
    x3_geom_cells_c9b = 0.0
    y1_geom_cells_c1b = 0.0
    y1_geom_cells_c13b = 0.0
    y1_geom_cells_c5b = 0.0
    y1_geom_cells_c9b = 0.0
    y2_geom_cells_c1b = 0.0
    y2_geom_cells_c13b = 0.0
    y2_geom_cells_c5b = 0.0
    y2_geom_cells_c9b = 0.0
    y3_geom_cells_c1b = 0.0
    y3_geom_cells_c13b = 0.0
    y3_geom_cells_c5b = 0.0
    y3_geom_cells_c9b = 0.0
    __inl_geom_cells_1_4 = 454
    for c_geom_cells_c1 = 1:__inl_geom_cells_1_4
        begin
            CUDA.@allowscalar begin
                    n1_geom_cells_c1 = c2v0[c_geom_cells_c1, 1]
                    n2_geom_cells_c1 = c2v0[c_geom_cells_c1, 2]
                    n3_geom_cells_c1 = c2v0[c_geom_cells_c1, 3]
                end
        end
        push!(x1_geom_cells_c1_stack, x1_geom_cells_c1)
        begin
            CUDA.@allowscalar begin
                    x1_geom_cells_c1 = x0[n1_geom_cells_c1]
                end
        end
        push!(x2_geom_cells_c1_stack, x2_geom_cells_c1)
        begin
            CUDA.@allowscalar begin
                    x2_geom_cells_c1 = x0[n2_geom_cells_c1]
                end
        end
        push!(x3_geom_cells_c1_stack, x3_geom_cells_c1)
        begin
            CUDA.@allowscalar begin
                    x3_geom_cells_c1 = x0[n3_geom_cells_c1]
                end
        end
        push!(y1_geom_cells_c1_stack, y1_geom_cells_c1)
        begin
            CUDA.@allowscalar begin
                    y1_geom_cells_c1 = y0[n1_geom_cells_c1]
                end
        end
        push!(y2_geom_cells_c1_stack, y2_geom_cells_c1)
        begin
            CUDA.@allowscalar begin
                    y2_geom_cells_c1 = y0[n2_geom_cells_c1]
                end
        end
        push!(y3_geom_cells_c1_stack, y3_geom_cells_c1)
        begin
            CUDA.@allowscalar begin
                    y3_geom_cells_c1 = y0[n3_geom_cells_c1]
                end
        end
        push!(det_geom_cells_c1_stack, det_geom_cells_c1)
        begin
            __cse_0 = x2_geom_cells_c1 - x1_geom_cells_c1
            __cse_1 = y3_geom_cells_c1 - y1_geom_cells_c1
            det_geom_cells_c1 = __cse_0 * __cse_1 - (x3_geom_cells_c1 - x1_geom_cells_c1) * (y2_geom_cells_c1 - y1_geom_cells_c1)
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_1!(det_geom_cells_c1, c_geom_cells_c1, area0, y3_geom_cells_c1, y2_geom_cells_c1, gx0, __cse_1, y1_geom_cells_c1, x3_geom_cells_c1, x2_geom_cells_c1, gy0, x1_geom_cells_c1, __cse_0)
        end
    end
    __inl_lumped_mass_2_3 = 454
    __inl_lumped_mass_2_4 = 274
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_2_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_1!(__inl_lumped_mass_2_4, m0)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_2_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_2!(__inl_lumped_mass_2_3, area0, c2v0, m0)
    __inl_stiff_diag_3_5 = 454
    __inl_stiff_diag_3_6 = 274
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_stiff_diag_3_6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_3!(__inl_stiff_diag_3_6, kd0)
    for c_stiff_diag_c3 = 1:__inl_stiff_diag_3_5
        begin
            CUDA.@allowscalar begin
                    n1_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 1]
                    n2_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 2]
                    n3_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 3]
                end
        end
        push!(w_stiff_diag_c3_stack, w_stiff_diag_c3)
        begin
            CUDA.@allowscalar begin
                    w_stiff_diag_c3 = area0[c_stiff_diag_c3]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_2!(gx0, c_stiff_diag_c3, gy0, kd0, n1_stiff_diag_c3, w_stiff_diag_c3, n2_stiff_diag_c3, n3_stiff_diag_c3)
        end
    end
    __inl_midpoints_4_4 = 1002
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_midpoints_4_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_4!(__inl_midpoints_4_4, par1, x0, x1, y0, y1)
    __inl_geom_cells_5_4 = 1816
    for c_geom_cells_c5 = 1:__inl_geom_cells_5_4
        begin
            CUDA.@allowscalar begin
                    n1_geom_cells_c5 = c2v1[c_geom_cells_c5, 1]
                    n2_geom_cells_c5 = c2v1[c_geom_cells_c5, 2]
                    n3_geom_cells_c5 = c2v1[c_geom_cells_c5, 3]
                end
        end
        push!(x1_geom_cells_c5_stack, x1_geom_cells_c5)
        begin
            CUDA.@allowscalar begin
                    x1_geom_cells_c5 = x1[n1_geom_cells_c5]
                end
        end
        push!(x2_geom_cells_c5_stack, x2_geom_cells_c5)
        begin
            CUDA.@allowscalar begin
                    x2_geom_cells_c5 = x1[n2_geom_cells_c5]
                end
        end
        push!(x3_geom_cells_c5_stack, x3_geom_cells_c5)
        begin
            CUDA.@allowscalar begin
                    x3_geom_cells_c5 = x1[n3_geom_cells_c5]
                end
        end
        push!(y1_geom_cells_c5_stack, y1_geom_cells_c5)
        begin
            CUDA.@allowscalar begin
                    y1_geom_cells_c5 = y1[n1_geom_cells_c5]
                end
        end
        push!(y2_geom_cells_c5_stack, y2_geom_cells_c5)
        begin
            CUDA.@allowscalar begin
                    y2_geom_cells_c5 = y1[n2_geom_cells_c5]
                end
        end
        push!(y3_geom_cells_c5_stack, y3_geom_cells_c5)
        begin
            CUDA.@allowscalar begin
                    y3_geom_cells_c5 = y1[n3_geom_cells_c5]
                end
        end
        push!(det_geom_cells_c5_stack, det_geom_cells_c5)
        begin
            __cse_8 = x2_geom_cells_c5 - x1_geom_cells_c5
            __cse_9 = y3_geom_cells_c5 - y1_geom_cells_c5
            det_geom_cells_c5 = __cse_8 * __cse_9 - (x3_geom_cells_c5 - x1_geom_cells_c5) * (y2_geom_cells_c5 - y1_geom_cells_c5)
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_3!(det_geom_cells_c5, c_geom_cells_c5, area1, y3_geom_cells_c5, y2_geom_cells_c5, gx1, __cse_9, y1_geom_cells_c5, x2_geom_cells_c5, x3_geom_cells_c5, gy1, x1_geom_cells_c5, __cse_8)
        end
    end
    __inl_lumped_mass_6_3 = 1816
    __inl_lumped_mass_6_4 = 1002
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_6_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_5!(__inl_lumped_mass_6_4, m1)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_6_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_6!(__inl_lumped_mass_6_3, area1, c2v1, m1)
    __inl_stiff_diag_7_5 = 1816
    __inl_stiff_diag_7_6 = 1002
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_stiff_diag_7_6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_7!(__inl_stiff_diag_7_6, kd1)
    for c_stiff_diag_c7 = 1:__inl_stiff_diag_7_5
        begin
            CUDA.@allowscalar begin
                    n1_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 1]
                    n2_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 2]
                    n3_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 3]
                end
        end
        push!(w_stiff_diag_c7_stack, w_stiff_diag_c7)
        begin
            CUDA.@allowscalar begin
                    w_stiff_diag_c7 = area1[c_stiff_diag_c7]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_4!(gx1, c_stiff_diag_c7, gy1, kd1, n1_stiff_diag_c7, w_stiff_diag_c7, n2_stiff_diag_c7, n3_stiff_diag_c7)
        end
    end
    __inl_midpoints_8_4 = 3820
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_midpoints_8_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_8!(__inl_midpoints_8_4, par2, x1, x2, y1, y2)
    __inl_geom_cells_9_4 = 7264
    for c_geom_cells_c9 = 1:__inl_geom_cells_9_4
        begin
            CUDA.@allowscalar begin
                    n1_geom_cells_c9 = c2v2[c_geom_cells_c9, 1]
                    n2_geom_cells_c9 = c2v2[c_geom_cells_c9, 2]
                    n3_geom_cells_c9 = c2v2[c_geom_cells_c9, 3]
                end
        end
        push!(x1_geom_cells_c9_stack, x1_geom_cells_c9)
        begin
            CUDA.@allowscalar begin
                    x1_geom_cells_c9 = x2[n1_geom_cells_c9]
                end
        end
        push!(x2_geom_cells_c9_stack, x2_geom_cells_c9)
        begin
            CUDA.@allowscalar begin
                    x2_geom_cells_c9 = x2[n2_geom_cells_c9]
                end
        end
        push!(x3_geom_cells_c9_stack, x3_geom_cells_c9)
        begin
            CUDA.@allowscalar begin
                    x3_geom_cells_c9 = x2[n3_geom_cells_c9]
                end
        end
        push!(y1_geom_cells_c9_stack, y1_geom_cells_c9)
        begin
            CUDA.@allowscalar begin
                    y1_geom_cells_c9 = y2[n1_geom_cells_c9]
                end
        end
        push!(y2_geom_cells_c9_stack, y2_geom_cells_c9)
        begin
            CUDA.@allowscalar begin
                    y2_geom_cells_c9 = y2[n2_geom_cells_c9]
                end
        end
        push!(y3_geom_cells_c9_stack, y3_geom_cells_c9)
        begin
            CUDA.@allowscalar begin
                    y3_geom_cells_c9 = y2[n3_geom_cells_c9]
                end
        end
        push!(det_geom_cells_c9_stack, det_geom_cells_c9)
        begin
            __cse_16 = x2_geom_cells_c9 - x1_geom_cells_c9
            __cse_17 = y3_geom_cells_c9 - y1_geom_cells_c9
            det_geom_cells_c9 = __cse_16 * __cse_17 - (x3_geom_cells_c9 - x1_geom_cells_c9) * (y2_geom_cells_c9 - y1_geom_cells_c9)
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_5!(det_geom_cells_c9, c_geom_cells_c9, area2, y2_geom_cells_c9, y3_geom_cells_c9, gx2, __cse_17, y1_geom_cells_c9, x2_geom_cells_c9, x3_geom_cells_c9, gy2, x1_geom_cells_c9, __cse_16)
        end
    end
    __inl_lumped_mass_10_3 = 7264
    __inl_lumped_mass_10_4 = 3820
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_10_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_9!(__inl_lumped_mass_10_4, m2)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_10_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_10!(__inl_lumped_mass_10_3, area2, c2v2, m2)
    __inl_stiff_diag_11_5 = 7264
    __inl_stiff_diag_11_6 = 3820
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_stiff_diag_11_6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_11!(__inl_stiff_diag_11_6, kd2)
    for c_stiff_diag_c11 = 1:__inl_stiff_diag_11_5
        begin
            CUDA.@allowscalar begin
                    n1_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 1]
                    n2_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 2]
                    n3_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 3]
                end
        end
        push!(w_stiff_diag_c11_stack, w_stiff_diag_c11)
        begin
            CUDA.@allowscalar begin
                    w_stiff_diag_c11 = area2[c_stiff_diag_c11]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_6!(gx2, c_stiff_diag_c11, gy2, w_stiff_diag_c11, n1_stiff_diag_c11, kd2, n2_stiff_diag_c11, n3_stiff_diag_c11)
        end
    end
    __inl_midpoints_12_4 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_midpoints_12_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_12!(__inl_midpoints_12_4, par3, x2, x3, y2, y3)
    __inl_geom_cells_13_4 = 29056
    for c_geom_cells_c13 = 1:__inl_geom_cells_13_4
        begin
            CUDA.@allowscalar begin
                    n1_geom_cells_c13 = c2v3[c_geom_cells_c13, 1]
                    n2_geom_cells_c13 = c2v3[c_geom_cells_c13, 2]
                    n3_geom_cells_c13 = c2v3[c_geom_cells_c13, 3]
                end
        end
        push!(x1_geom_cells_c13_stack, x1_geom_cells_c13)
        begin
            CUDA.@allowscalar begin
                    x1_geom_cells_c13 = x3[n1_geom_cells_c13]
                end
        end
        push!(x2_geom_cells_c13_stack, x2_geom_cells_c13)
        begin
            CUDA.@allowscalar begin
                    x2_geom_cells_c13 = x3[n2_geom_cells_c13]
                end
        end
        push!(x3_geom_cells_c13_stack, x3_geom_cells_c13)
        begin
            CUDA.@allowscalar begin
                    x3_geom_cells_c13 = x3[n3_geom_cells_c13]
                end
        end
        push!(y1_geom_cells_c13_stack, y1_geom_cells_c13)
        begin
            CUDA.@allowscalar begin
                    y1_geom_cells_c13 = y3[n1_geom_cells_c13]
                end
        end
        push!(y2_geom_cells_c13_stack, y2_geom_cells_c13)
        begin
            CUDA.@allowscalar begin
                    y2_geom_cells_c13 = y3[n2_geom_cells_c13]
                end
        end
        push!(y3_geom_cells_c13_stack, y3_geom_cells_c13)
        begin
            CUDA.@allowscalar begin
                    y3_geom_cells_c13 = y3[n3_geom_cells_c13]
                end
        end
        push!(det_geom_cells_c13_stack, det_geom_cells_c13)
        begin
            __cse_24 = x2_geom_cells_c13 - x1_geom_cells_c13
            __cse_25 = y3_geom_cells_c13 - y1_geom_cells_c13
            det_geom_cells_c13 = __cse_24 * __cse_25 - (x3_geom_cells_c13 - x1_geom_cells_c13) * (y2_geom_cells_c13 - y1_geom_cells_c13)
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_7!(det_geom_cells_c13, c_geom_cells_c13, area3, y3_geom_cells_c13, y2_geom_cells_c13, gx3, __cse_25, y1_geom_cells_c13, x3_geom_cells_c13, x2_geom_cells_c13, gy3, x1_geom_cells_c13, __cse_24)
        end
    end
    __inl_lumped_mass_14_3 = 29056
    __inl_lumped_mass_14_4 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_14_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_13!(__inl_lumped_mass_14_4, m3)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_14_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_14!(__inl_lumped_mass_14_3, area3, c2v3, m3)
    __inl_stiff_diag_15_5 = 29056
    __inl_stiff_diag_15_6 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_stiff_diag_15_6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_15!(__inl_stiff_diag_15_6, kd3)
    for c_stiff_diag_c15 = 1:__inl_stiff_diag_15_5
        begin
            CUDA.@allowscalar begin
                    n1_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 1]
                    n2_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 2]
                    n3_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 3]
                end
        end
        push!(w_stiff_diag_c15_stack, w_stiff_diag_c15)
        begin
            CUDA.@allowscalar begin
                    w_stiff_diag_c15 = area3[c_stiff_diag_c15]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_8!(gx3, c_stiff_diag_c15, gy3, w_stiff_diag_c15, n1_stiff_diag_c15, kd3, n2_stiff_diag_c15, n3_stiff_diag_c15)
        end
    end
    push!(det_geom_cells_c1_stack, det_geom_cells_c1)
    push!(det_geom_cells_c13_stack, det_geom_cells_c13)
    push!(det_geom_cells_c5_stack, det_geom_cells_c5)
    push!(det_geom_cells_c9_stack, det_geom_cells_c9)
    push!(w_stiff_diag_c11_stack, w_stiff_diag_c11)
    push!(w_stiff_diag_c15_stack, w_stiff_diag_c15)
    push!(w_stiff_diag_c3_stack, w_stiff_diag_c3)
    push!(w_stiff_diag_c7_stack, w_stiff_diag_c7)
    push!(x1_geom_cells_c1_stack, x1_geom_cells_c1)
    push!(x1_geom_cells_c13_stack, x1_geom_cells_c13)
    push!(x1_geom_cells_c5_stack, x1_geom_cells_c5)
    push!(x1_geom_cells_c9_stack, x1_geom_cells_c9)
    push!(x2_geom_cells_c1_stack, x2_geom_cells_c1)
    push!(x2_geom_cells_c13_stack, x2_geom_cells_c13)
    push!(x2_geom_cells_c5_stack, x2_geom_cells_c5)
    push!(x2_geom_cells_c9_stack, x2_geom_cells_c9)
    push!(x3_geom_cells_c1_stack, x3_geom_cells_c1)
    push!(x3_geom_cells_c13_stack, x3_geom_cells_c13)
    push!(x3_geom_cells_c5_stack, x3_geom_cells_c5)
    push!(x3_geom_cells_c9_stack, x3_geom_cells_c9)
    push!(y1_geom_cells_c1_stack, y1_geom_cells_c1)
    push!(y1_geom_cells_c13_stack, y1_geom_cells_c13)
    push!(y1_geom_cells_c5_stack, y1_geom_cells_c5)
    push!(y1_geom_cells_c9_stack, y1_geom_cells_c9)
    push!(y2_geom_cells_c1_stack, y2_geom_cells_c1)
    push!(y2_geom_cells_c13_stack, y2_geom_cells_c13)
    push!(y2_geom_cells_c5_stack, y2_geom_cells_c5)
    push!(y2_geom_cells_c9_stack, y2_geom_cells_c9)
    push!(y3_geom_cells_c1_stack, y3_geom_cells_c1)
    push!(y3_geom_cells_c13_stack, y3_geom_cells_c13)
    push!(y3_geom_cells_c5_stack, y3_geom_cells_c5)
    push!(y3_geom_cells_c9_stack, y3_geom_cells_c9)
    det_geom_cells_c1 = pop!(det_geom_cells_c1_stack)
    det_geom_cells_c13 = pop!(det_geom_cells_c13_stack)
    det_geom_cells_c5 = pop!(det_geom_cells_c5_stack)
    det_geom_cells_c9 = pop!(det_geom_cells_c9_stack)
    w_stiff_diag_c11 = pop!(w_stiff_diag_c11_stack)
    w_stiff_diag_c15 = pop!(w_stiff_diag_c15_stack)
    w_stiff_diag_c3 = pop!(w_stiff_diag_c3_stack)
    w_stiff_diag_c7 = pop!(w_stiff_diag_c7_stack)
    x1_geom_cells_c1 = pop!(x1_geom_cells_c1_stack)
    x1_geom_cells_c13 = pop!(x1_geom_cells_c13_stack)
    x1_geom_cells_c5 = pop!(x1_geom_cells_c5_stack)
    x1_geom_cells_c9 = pop!(x1_geom_cells_c9_stack)
    x2_geom_cells_c1 = pop!(x2_geom_cells_c1_stack)
    x2_geom_cells_c13 = pop!(x2_geom_cells_c13_stack)
    x2_geom_cells_c5 = pop!(x2_geom_cells_c5_stack)
    x2_geom_cells_c9 = pop!(x2_geom_cells_c9_stack)
    x3_geom_cells_c1 = pop!(x3_geom_cells_c1_stack)
    x3_geom_cells_c13 = pop!(x3_geom_cells_c13_stack)
    x3_geom_cells_c5 = pop!(x3_geom_cells_c5_stack)
    x3_geom_cells_c9 = pop!(x3_geom_cells_c9_stack)
    y1_geom_cells_c1 = pop!(y1_geom_cells_c1_stack)
    y1_geom_cells_c13 = pop!(y1_geom_cells_c13_stack)
    y1_geom_cells_c5 = pop!(y1_geom_cells_c5_stack)
    y1_geom_cells_c9 = pop!(y1_geom_cells_c9_stack)
    y2_geom_cells_c1 = pop!(y2_geom_cells_c1_stack)
    y2_geom_cells_c13 = pop!(y2_geom_cells_c13_stack)
    y2_geom_cells_c5 = pop!(y2_geom_cells_c5_stack)
    y2_geom_cells_c9 = pop!(y2_geom_cells_c9_stack)
    y3_geom_cells_c1 = pop!(y3_geom_cells_c1_stack)
    y3_geom_cells_c13 = pop!(y3_geom_cells_c13_stack)
    y3_geom_cells_c5 = pop!(y3_geom_cells_c5_stack)
    y3_geom_cells_c9 = pop!(y3_geom_cells_c9_stack)
    __inl_geom_cells_1_4 = 454
    __inl_lumped_mass_2_3 = 454
    __inl_lumped_mass_2_4 = 274
    __inl_stiff_diag_3_5 = 454
    __inl_stiff_diag_3_6 = 274
    __inl_midpoints_4_4 = 1002
    __inl_geom_cells_5_4 = 1816
    __inl_lumped_mass_6_3 = 1816
    __inl_lumped_mass_6_4 = 1002
    __inl_stiff_diag_7_5 = 1816
    __inl_stiff_diag_7_6 = 1002
    __inl_midpoints_8_4 = 3820
    __inl_geom_cells_9_4 = 7264
    __inl_lumped_mass_10_3 = 7264
    __inl_lumped_mass_10_4 = 3820
    __inl_stiff_diag_11_5 = 7264
    __inl_stiff_diag_11_6 = 3820
    __inl_midpoints_12_4 = 14904
    __inl_geom_cells_13_4 = 29056
    __inl_lumped_mass_14_3 = 29056
    __inl_lumped_mass_14_4 = 14904
    __inl_stiff_diag_15_5 = 29056
    __inl_stiff_diag_15_6 = 14904
    for c_stiff_diag_c15 = __inl_stiff_diag_15_5:-1:1
        begin
            CUDA.@allowscalar begin
                    n1_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 1]
                    n2_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 2]
                    n3_stiff_diag_c15 = c2v3[c_stiff_diag_c15, 3]
                    __cse_32 = gx3[c_stiff_diag_c15, 3]
                    __cse_33 = gy3[c_stiff_diag_c15, 3]
                    __cse_34 = kd3b[n3_stiff_diag_c15]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_9!(w_stiff_diag_c15b, __cse_33, __cse_34, __cse_32)
            begin
                __cse_35 = w_stiff_diag_c15 * __cse_34
                __cse_36 = __cse_32 * __cse_35
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_10!(__cse_36, gx3b, c_stiff_diag_c15)
            begin
                __cse_37 = __cse_33 * __cse_35
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_11!(__cse_37, c_stiff_diag_c15, gy3b)
            CUDA.@allowscalar begin
                    __cse_38 = gx3[c_stiff_diag_c15, 2]
                    __cse_39 = gy3[c_stiff_diag_c15, 2]
                    __cse_40 = kd3b[n2_stiff_diag_c15]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_12!(__cse_38, __cse_39, __cse_40, w_stiff_diag_c15b)
            begin
                __cse_41 = w_stiff_diag_c15 * __cse_40
                __cse_42 = __cse_38 * __cse_41
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_13!(__cse_42, gx3b, c_stiff_diag_c15)
            begin
                __cse_43 = __cse_39 * __cse_41
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_14!(c_stiff_diag_c15, gy3b, __cse_43)
            CUDA.@allowscalar begin
                    __cse_44 = gx3[c_stiff_diag_c15, 1]
                    __cse_45 = gy3[c_stiff_diag_c15, 1]
                    __cse_46 = kd3b[n1_stiff_diag_c15]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_15!(__cse_46, __cse_45, w_stiff_diag_c15b, __cse_44)
            begin
                __cse_47 = w_stiff_diag_c15 * __cse_46
                __cse_48 = __cse_44 * __cse_47
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_16!(gx3b, c_stiff_diag_c15, __cse_48)
            begin
                __cse_49 = __cse_45 * __cse_47
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_17!(c_stiff_diag_c15, gy3b, __cse_49)
            begin
                w_stiff_diag_c15 = pop!(w_stiff_diag_c15_stack)
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_18!(w_stiff_diag_c15b, area3b, c_stiff_diag_c15)
        end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_stiff_diag_15_6, -1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_16!(__inl_stiff_diag_15_6, kd3b)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_lumped_mass_14_3, -1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_17!(__inl_lumped_mass_14_3, area3b, c2v3, m3b)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_lumped_mass_14_4, -1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_18!(__inl_lumped_mass_14_4, m3b)
    for c_geom_cells_c13 = __inl_geom_cells_13_4:-1:1
        begin
            __cse_50 = 1.0 / det_geom_cells_c13
            __cse_52 = x2_geom_cells_c13 - x1_geom_cells_c13
            __cse_53 = det_geom_cells_c13 ^ 2
            __cse_58 = y3_geom_cells_c13 - y1_geom_cells_c13
            CUDA.@allowscalar begin
                    n1_geom_cells_c13 = c2v3[c_geom_cells_c13, 1]
                    n2_geom_cells_c13 = c2v3[c_geom_cells_c13, 2]
                    n3_geom_cells_c13 = c2v3[c_geom_cells_c13, 3]
                    __oldb_0 = gy3b[c_geom_cells_c13, 3]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_19!(c_geom_cells_c13, gy3b)
            CUDA.@allowscalar begin
                    __cse_51 = __cse_50 * __oldb_0
                    x2_geom_cells_c13b = x2_geom_cells_c13b + __cse_51
                    x1_geom_cells_c13b = x1_geom_cells_c13b + -__cse_51
                    det_geom_cells_c13b = det_geom_cells_c13b + -(__cse_52 / __cse_53) * __oldb_0
                    __oldb_0 = gy3b[c_geom_cells_c13, 2]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_20!(c_geom_cells_c13, gy3b)
            CUDA.@allowscalar begin
                    __cse_54 = __cse_50 * __oldb_0
                    x1_geom_cells_c13b = x1_geom_cells_c13b + __cse_54
                    x3_geom_cells_c13b = x3_geom_cells_c13b + -__cse_54
                    det_geom_cells_c13b = det_geom_cells_c13b + -((x1_geom_cells_c13 - x3_geom_cells_c13) / __cse_53) * __oldb_0
                    __oldb_0 = gy3b[c_geom_cells_c13, 1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_21!(c_geom_cells_c13, gy3b)
            CUDA.@allowscalar begin
                    __cse_55 = __cse_50 * __oldb_0
                    x3_geom_cells_c13b = x3_geom_cells_c13b + __cse_55
                    x2_geom_cells_c13b = x2_geom_cells_c13b + -__cse_55
                    det_geom_cells_c13b = det_geom_cells_c13b + -((x3_geom_cells_c13 - x2_geom_cells_c13) / __cse_53) * __oldb_0
                    __oldb_0 = gx3b[c_geom_cells_c13, 3]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_22!(gx3b, c_geom_cells_c13)
            CUDA.@allowscalar begin
                    __cse_56 = __cse_50 * __oldb_0
                    y1_geom_cells_c13b = y1_geom_cells_c13b + __cse_56
                    y2_geom_cells_c13b = y2_geom_cells_c13b + -__cse_56
                    det_geom_cells_c13b = det_geom_cells_c13b + -((y1_geom_cells_c13 - y2_geom_cells_c13) / __cse_53) * __oldb_0
                    __oldb_0 = gx3b[c_geom_cells_c13, 2]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_23!(gx3b, c_geom_cells_c13)
            CUDA.@allowscalar begin
                    __cse_57 = __cse_50 * __oldb_0
                    y3_geom_cells_c13b = y3_geom_cells_c13b + __cse_57
                    y1_geom_cells_c13b = y1_geom_cells_c13b + -__cse_57
                    det_geom_cells_c13b = det_geom_cells_c13b + -(__cse_58 / __cse_53) * __oldb_0
                    __oldb_0 = gx3b[c_geom_cells_c13, 1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_24!(gx3b, c_geom_cells_c13)
            CUDA.@allowscalar begin
                    __cse_59 = __cse_50 * __oldb_0
                    y2_geom_cells_c13b = y2_geom_cells_c13b + __cse_59
                    y3_geom_cells_c13b = y3_geom_cells_c13b + -__cse_59
                    det_geom_cells_c13b = det_geom_cells_c13b + -((y2_geom_cells_c13 - y3_geom_cells_c13) / __cse_53) * __oldb_0
                    __oldb_0 = area3b[c_geom_cells_c13]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_25!(area3b, c_geom_cells_c13)
            begin
                det_geom_cells_c13b = det_geom_cells_c13b + 0.5__oldb_0
                det_geom_cells_c13 = pop!(det_geom_cells_c13_stack)
                __oldb_1 = det_geom_cells_c13b
                det_geom_cells_c13b = 0.0
                __cse_60 = __cse_58 * __oldb_1
                x2_geom_cells_c13b = x2_geom_cells_c13b + __cse_60
                x1_geom_cells_c13b = x1_geom_cells_c13b + -__cse_60
                __cse_61 = __cse_52 * __oldb_1
                y3_geom_cells_c13b = y3_geom_cells_c13b + __cse_61
                y1_geom_cells_c13b = y1_geom_cells_c13b + -__cse_61
                __cse_62 = -__oldb_1
                __cse_63 = (y2_geom_cells_c13 - y1_geom_cells_c13) * __cse_62
                x3_geom_cells_c13b = x3_geom_cells_c13b + __cse_63
                x1_geom_cells_c13b = x1_geom_cells_c13b + -__cse_63
                __cse_64 = (x3_geom_cells_c13 - x1_geom_cells_c13) * __cse_62
                y2_geom_cells_c13b = y2_geom_cells_c13b + __cse_64
                y1_geom_cells_c13b = y1_geom_cells_c13b + -__cse_64
                y3_geom_cells_c13 = pop!(y3_geom_cells_c13_stack)
                __oldb_1 = y3_geom_cells_c13b
                y3_geom_cells_c13b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_26!(n3_geom_cells_c13, y3b, __oldb_1)
            begin
                y2_geom_cells_c13 = pop!(y2_geom_cells_c13_stack)
                __oldb_1 = y2_geom_cells_c13b
                y2_geom_cells_c13b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_27!(n2_geom_cells_c13, y3b, __oldb_1)
            begin
                y1_geom_cells_c13 = pop!(y1_geom_cells_c13_stack)
                __oldb_1 = y1_geom_cells_c13b
                y1_geom_cells_c13b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_28!(n1_geom_cells_c13, y3b, __oldb_1)
            begin
                x3_geom_cells_c13 = pop!(x3_geom_cells_c13_stack)
                __oldb_1 = x3_geom_cells_c13b
                x3_geom_cells_c13b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_29!(x3b, n3_geom_cells_c13, __oldb_1)
            begin
                x2_geom_cells_c13 = pop!(x2_geom_cells_c13_stack)
                __oldb_1 = x2_geom_cells_c13b
                x2_geom_cells_c13b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_30!(n2_geom_cells_c13, x3b, __oldb_1)
            begin
                x1_geom_cells_c13 = pop!(x1_geom_cells_c13_stack)
                __oldb_1 = x1_geom_cells_c13b
                x1_geom_cells_c13b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_31!(n1_geom_cells_c13, x3b, __oldb_1)
        end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_midpoints_12_4, -1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_19!(__inl_midpoints_12_4, par3, x2b, x3b, y2b, y3b)
    for c_stiff_diag_c11 = __inl_stiff_diag_11_5:-1:1
        begin
            CUDA.@allowscalar begin
                    n1_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 1]
                    n2_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 2]
                    n3_stiff_diag_c11 = c2v2[c_stiff_diag_c11, 3]
                    __cse_67 = gx2[c_stiff_diag_c11, 3]
                    __cse_68 = gy2[c_stiff_diag_c11, 3]
                    __cse_69 = kd2b[n3_stiff_diag_c11]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_32!(w_stiff_diag_c11b, __cse_68, __cse_69, __cse_67)
            begin
                __cse_70 = w_stiff_diag_c11 * __cse_69
                __cse_71 = __cse_67 * __cse_70
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_33!(c_stiff_diag_c11, __cse_71, gx2b)
            begin
                __cse_72 = __cse_68 * __cse_70
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_34!(gy2b, __cse_72, c_stiff_diag_c11)
            CUDA.@allowscalar begin
                    __cse_73 = gx2[c_stiff_diag_c11, 2]
                    __cse_74 = gy2[c_stiff_diag_c11, 2]
                    __cse_75 = kd2b[n2_stiff_diag_c11]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_35!(w_stiff_diag_c11b, __cse_74, __cse_75, __cse_73)
            begin
                __cse_76 = w_stiff_diag_c11 * __cse_75
                __cse_77 = __cse_73 * __cse_76
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_36!(__cse_77, c_stiff_diag_c11, gx2b)
            begin
                __cse_78 = __cse_74 * __cse_76
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_37!(gy2b, c_stiff_diag_c11, __cse_78)
            CUDA.@allowscalar begin
                    __cse_79 = gx2[c_stiff_diag_c11, 1]
                    __cse_80 = gy2[c_stiff_diag_c11, 1]
                    __cse_81 = kd2b[n1_stiff_diag_c11]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_38!(w_stiff_diag_c11b, __cse_79, __cse_80, __cse_81)
            begin
                __cse_82 = w_stiff_diag_c11 * __cse_81
                __cse_83 = __cse_79 * __cse_82
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_39!(c_stiff_diag_c11, __cse_83, gx2b)
            begin
                __cse_84 = __cse_80 * __cse_82
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_40!(gy2b, c_stiff_diag_c11, __cse_84)
            begin
                w_stiff_diag_c11 = pop!(w_stiff_diag_c11_stack)
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_41!(w_stiff_diag_c11b, area2b, c_stiff_diag_c11)
        end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_stiff_diag_11_6, -1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_20!(__inl_stiff_diag_11_6, kd2b)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_lumped_mass_10_3, -1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_21!(__inl_lumped_mass_10_3, area2b, c2v2, m2b)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_lumped_mass_10_4, -1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_22!(__inl_lumped_mass_10_4, m2b)
    for c_geom_cells_c9 = __inl_geom_cells_9_4:-1:1
        begin
            __cse_85 = 1.0 / det_geom_cells_c9
            __cse_87 = x2_geom_cells_c9 - x1_geom_cells_c9
            __cse_88 = det_geom_cells_c9 ^ 2
            __cse_93 = y3_geom_cells_c9 - y1_geom_cells_c9
            CUDA.@allowscalar begin
                    n1_geom_cells_c9 = c2v2[c_geom_cells_c9, 1]
                    n2_geom_cells_c9 = c2v2[c_geom_cells_c9, 2]
                    n3_geom_cells_c9 = c2v2[c_geom_cells_c9, 3]
                    __oldb_0 = gy2b[c_geom_cells_c9, 3]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_42!(gy2b, c_geom_cells_c9)
            CUDA.@allowscalar begin
                    __cse_86 = __cse_85 * __oldb_0
                    x2_geom_cells_c9b = x2_geom_cells_c9b + __cse_86
                    x1_geom_cells_c9b = x1_geom_cells_c9b + -__cse_86
                    det_geom_cells_c9b = det_geom_cells_c9b + -(__cse_87 / __cse_88) * __oldb_0
                    __oldb_0 = gy2b[c_geom_cells_c9, 2]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_43!(gy2b, c_geom_cells_c9)
            CUDA.@allowscalar begin
                    __cse_89 = __cse_85 * __oldb_0
                    x1_geom_cells_c9b = x1_geom_cells_c9b + __cse_89
                    x3_geom_cells_c9b = x3_geom_cells_c9b + -__cse_89
                    det_geom_cells_c9b = det_geom_cells_c9b + -((x1_geom_cells_c9 - x3_geom_cells_c9) / __cse_88) * __oldb_0
                    __oldb_0 = gy2b[c_geom_cells_c9, 1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_44!(gy2b, c_geom_cells_c9)
            CUDA.@allowscalar begin
                    __cse_90 = __cse_85 * __oldb_0
                    x3_geom_cells_c9b = x3_geom_cells_c9b + __cse_90
                    x2_geom_cells_c9b = x2_geom_cells_c9b + -__cse_90
                    det_geom_cells_c9b = det_geom_cells_c9b + -((x3_geom_cells_c9 - x2_geom_cells_c9) / __cse_88) * __oldb_0
                    __oldb_0 = gx2b[c_geom_cells_c9, 3]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_45!(c_geom_cells_c9, gx2b)
            CUDA.@allowscalar begin
                    __cse_91 = __cse_85 * __oldb_0
                    y1_geom_cells_c9b = y1_geom_cells_c9b + __cse_91
                    y2_geom_cells_c9b = y2_geom_cells_c9b + -__cse_91
                    det_geom_cells_c9b = det_geom_cells_c9b + -((y1_geom_cells_c9 - y2_geom_cells_c9) / __cse_88) * __oldb_0
                    __oldb_0 = gx2b[c_geom_cells_c9, 2]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_46!(c_geom_cells_c9, gx2b)
            CUDA.@allowscalar begin
                    __cse_92 = __cse_85 * __oldb_0
                    y3_geom_cells_c9b = y3_geom_cells_c9b + __cse_92
                    y1_geom_cells_c9b = y1_geom_cells_c9b + -__cse_92
                    det_geom_cells_c9b = det_geom_cells_c9b + -(__cse_93 / __cse_88) * __oldb_0
                    __oldb_0 = gx2b[c_geom_cells_c9, 1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_47!(c_geom_cells_c9, gx2b)
            CUDA.@allowscalar begin
                    __cse_94 = __cse_85 * __oldb_0
                    y2_geom_cells_c9b = y2_geom_cells_c9b + __cse_94
                    y3_geom_cells_c9b = y3_geom_cells_c9b + -__cse_94
                    det_geom_cells_c9b = det_geom_cells_c9b + -((y2_geom_cells_c9 - y3_geom_cells_c9) / __cse_88) * __oldb_0
                    __oldb_0 = area2b[c_geom_cells_c9]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_48!(area2b, c_geom_cells_c9)
            begin
                det_geom_cells_c9b = det_geom_cells_c9b + 0.5__oldb_0
                det_geom_cells_c9 = pop!(det_geom_cells_c9_stack)
                __oldb_1 = det_geom_cells_c9b
                det_geom_cells_c9b = 0.0
                __cse_95 = __cse_93 * __oldb_1
                x2_geom_cells_c9b = x2_geom_cells_c9b + __cse_95
                x1_geom_cells_c9b = x1_geom_cells_c9b + -__cse_95
                __cse_96 = __cse_87 * __oldb_1
                y3_geom_cells_c9b = y3_geom_cells_c9b + __cse_96
                y1_geom_cells_c9b = y1_geom_cells_c9b + -__cse_96
                __cse_97 = -__oldb_1
                __cse_98 = (y2_geom_cells_c9 - y1_geom_cells_c9) * __cse_97
                x3_geom_cells_c9b = x3_geom_cells_c9b + __cse_98
                x1_geom_cells_c9b = x1_geom_cells_c9b + -__cse_98
                __cse_99 = (x3_geom_cells_c9 - x1_geom_cells_c9) * __cse_97
                y2_geom_cells_c9b = y2_geom_cells_c9b + __cse_99
                y1_geom_cells_c9b = y1_geom_cells_c9b + -__cse_99
                y3_geom_cells_c9 = pop!(y3_geom_cells_c9_stack)
                __oldb_1 = y3_geom_cells_c9b
                y3_geom_cells_c9b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_49!(y2b, __oldb_1, n3_geom_cells_c9)
            begin
                y2_geom_cells_c9 = pop!(y2_geom_cells_c9_stack)
                __oldb_1 = y2_geom_cells_c9b
                y2_geom_cells_c9b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_50!(y2b, __oldb_1, n2_geom_cells_c9)
            begin
                y1_geom_cells_c9 = pop!(y1_geom_cells_c9_stack)
                __oldb_1 = y1_geom_cells_c9b
                y1_geom_cells_c9b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_51!(n1_geom_cells_c9, y2b, __oldb_1)
            begin
                x3_geom_cells_c9 = pop!(x3_geom_cells_c9_stack)
                __oldb_1 = x3_geom_cells_c9b
                x3_geom_cells_c9b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_52!(x2b, __oldb_1, n3_geom_cells_c9)
            begin
                x2_geom_cells_c9 = pop!(x2_geom_cells_c9_stack)
                __oldb_1 = x2_geom_cells_c9b
                x2_geom_cells_c9b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_53!(x2b, __oldb_1, n2_geom_cells_c9)
            begin
                x1_geom_cells_c9 = pop!(x1_geom_cells_c9_stack)
                __oldb_1 = x1_geom_cells_c9b
                x1_geom_cells_c9b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_54!(n1_geom_cells_c9, x2b, __oldb_1)
        end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_midpoints_8_4, -1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_23!(__inl_midpoints_8_4, par2, x1b, x2b, y1b, y2b)
    for c_stiff_diag_c7 = __inl_stiff_diag_7_5:-1:1
        begin
            CUDA.@allowscalar begin
                    n1_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 1]
                    n2_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 2]
                    n3_stiff_diag_c7 = c2v1[c_stiff_diag_c7, 3]
                    __cse_102 = gx1[c_stiff_diag_c7, 3]
                    __cse_103 = gy1[c_stiff_diag_c7, 3]
                    __cse_104 = kd1b[n3_stiff_diag_c7]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_55!(w_stiff_diag_c7b, __cse_102, __cse_104, __cse_103)
            begin
                __cse_105 = w_stiff_diag_c7 * __cse_104
                __cse_106 = __cse_102 * __cse_105
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_56!(gx1b, c_stiff_diag_c7, __cse_106)
            begin
                __cse_107 = __cse_103 * __cse_105
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_57!(gy1b, c_stiff_diag_c7, __cse_107)
            CUDA.@allowscalar begin
                    __cse_108 = gx1[c_stiff_diag_c7, 2]
                    __cse_109 = gy1[c_stiff_diag_c7, 2]
                    __cse_110 = kd1b[n2_stiff_diag_c7]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_58!(w_stiff_diag_c7b, __cse_109, __cse_110, __cse_108)
            begin
                __cse_111 = w_stiff_diag_c7 * __cse_110
                __cse_112 = __cse_108 * __cse_111
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_59!(gx1b, c_stiff_diag_c7, __cse_112)
            begin
                __cse_113 = __cse_109 * __cse_111
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_60!(gy1b, __cse_113, c_stiff_diag_c7)
            CUDA.@allowscalar begin
                    __cse_114 = gx1[c_stiff_diag_c7, 1]
                    __cse_115 = gy1[c_stiff_diag_c7, 1]
                    __cse_116 = kd1b[n1_stiff_diag_c7]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_61!(w_stiff_diag_c7b, __cse_114, __cse_115, __cse_116)
            begin
                __cse_117 = w_stiff_diag_c7 * __cse_116
                __cse_118 = __cse_114 * __cse_117
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_62!(__cse_118, gx1b, c_stiff_diag_c7)
            begin
                __cse_119 = __cse_115 * __cse_117
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_63!(gy1b, c_stiff_diag_c7, __cse_119)
            begin
                w_stiff_diag_c7 = pop!(w_stiff_diag_c7_stack)
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_64!(w_stiff_diag_c7b, area1b, c_stiff_diag_c7)
        end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_stiff_diag_7_6, -1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_24!(__inl_stiff_diag_7_6, kd1b)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_lumped_mass_6_3, -1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_25!(__inl_lumped_mass_6_3, area1b, c2v1, m1b)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_lumped_mass_6_4, -1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_26!(__inl_lumped_mass_6_4, m1b)
    for c_geom_cells_c5 = __inl_geom_cells_5_4:-1:1
        begin
            __cse_120 = 1.0 / det_geom_cells_c5
            __cse_122 = x2_geom_cells_c5 - x1_geom_cells_c5
            __cse_123 = det_geom_cells_c5 ^ 2
            __cse_128 = y3_geom_cells_c5 - y1_geom_cells_c5
            CUDA.@allowscalar begin
                    n1_geom_cells_c5 = c2v1[c_geom_cells_c5, 1]
                    n2_geom_cells_c5 = c2v1[c_geom_cells_c5, 2]
                    n3_geom_cells_c5 = c2v1[c_geom_cells_c5, 3]
                    __oldb_0 = gy1b[c_geom_cells_c5, 3]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_65!(gy1b, c_geom_cells_c5)
            CUDA.@allowscalar begin
                    __cse_121 = __cse_120 * __oldb_0
                    x2_geom_cells_c5b = x2_geom_cells_c5b + __cse_121
                    x1_geom_cells_c5b = x1_geom_cells_c5b + -__cse_121
                    det_geom_cells_c5b = det_geom_cells_c5b + -(__cse_122 / __cse_123) * __oldb_0
                    __oldb_0 = gy1b[c_geom_cells_c5, 2]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_66!(gy1b, c_geom_cells_c5)
            CUDA.@allowscalar begin
                    __cse_124 = __cse_120 * __oldb_0
                    x1_geom_cells_c5b = x1_geom_cells_c5b + __cse_124
                    x3_geom_cells_c5b = x3_geom_cells_c5b + -__cse_124
                    det_geom_cells_c5b = det_geom_cells_c5b + -((x1_geom_cells_c5 - x3_geom_cells_c5) / __cse_123) * __oldb_0
                    __oldb_0 = gy1b[c_geom_cells_c5, 1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_67!(gy1b, c_geom_cells_c5)
            CUDA.@allowscalar begin
                    __cse_125 = __cse_120 * __oldb_0
                    x3_geom_cells_c5b = x3_geom_cells_c5b + __cse_125
                    x2_geom_cells_c5b = x2_geom_cells_c5b + -__cse_125
                    det_geom_cells_c5b = det_geom_cells_c5b + -((x3_geom_cells_c5 - x2_geom_cells_c5) / __cse_123) * __oldb_0
                    __oldb_0 = gx1b[c_geom_cells_c5, 3]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_68!(c_geom_cells_c5, gx1b)
            CUDA.@allowscalar begin
                    __cse_126 = __cse_120 * __oldb_0
                    y1_geom_cells_c5b = y1_geom_cells_c5b + __cse_126
                    y2_geom_cells_c5b = y2_geom_cells_c5b + -__cse_126
                    det_geom_cells_c5b = det_geom_cells_c5b + -((y1_geom_cells_c5 - y2_geom_cells_c5) / __cse_123) * __oldb_0
                    __oldb_0 = gx1b[c_geom_cells_c5, 2]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_69!(c_geom_cells_c5, gx1b)
            CUDA.@allowscalar begin
                    __cse_127 = __cse_120 * __oldb_0
                    y3_geom_cells_c5b = y3_geom_cells_c5b + __cse_127
                    y1_geom_cells_c5b = y1_geom_cells_c5b + -__cse_127
                    det_geom_cells_c5b = det_geom_cells_c5b + -(__cse_128 / __cse_123) * __oldb_0
                    __oldb_0 = gx1b[c_geom_cells_c5, 1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_70!(c_geom_cells_c5, gx1b)
            CUDA.@allowscalar begin
                    __cse_129 = __cse_120 * __oldb_0
                    y2_geom_cells_c5b = y2_geom_cells_c5b + __cse_129
                    y3_geom_cells_c5b = y3_geom_cells_c5b + -__cse_129
                    det_geom_cells_c5b = det_geom_cells_c5b + -((y2_geom_cells_c5 - y3_geom_cells_c5) / __cse_123) * __oldb_0
                    __oldb_0 = area1b[c_geom_cells_c5]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_71!(area1b, c_geom_cells_c5)
            begin
                det_geom_cells_c5b = det_geom_cells_c5b + 0.5__oldb_0
                det_geom_cells_c5 = pop!(det_geom_cells_c5_stack)
                __oldb_1 = det_geom_cells_c5b
                det_geom_cells_c5b = 0.0
                __cse_130 = __cse_128 * __oldb_1
                x2_geom_cells_c5b = x2_geom_cells_c5b + __cse_130
                x1_geom_cells_c5b = x1_geom_cells_c5b + -__cse_130
                __cse_131 = __cse_122 * __oldb_1
                y3_geom_cells_c5b = y3_geom_cells_c5b + __cse_131
                y1_geom_cells_c5b = y1_geom_cells_c5b + -__cse_131
                __cse_132 = -__oldb_1
                __cse_133 = (y2_geom_cells_c5 - y1_geom_cells_c5) * __cse_132
                x3_geom_cells_c5b = x3_geom_cells_c5b + __cse_133
                x1_geom_cells_c5b = x1_geom_cells_c5b + -__cse_133
                __cse_134 = (x3_geom_cells_c5 - x1_geom_cells_c5) * __cse_132
                y2_geom_cells_c5b = y2_geom_cells_c5b + __cse_134
                y1_geom_cells_c5b = y1_geom_cells_c5b + -__cse_134
                y3_geom_cells_c5 = pop!(y3_geom_cells_c5_stack)
                __oldb_1 = y3_geom_cells_c5b
                y3_geom_cells_c5b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_72!(y1b, __oldb_1, n3_geom_cells_c5)
            begin
                y2_geom_cells_c5 = pop!(y2_geom_cells_c5_stack)
                __oldb_1 = y2_geom_cells_c5b
                y2_geom_cells_c5b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_73!(n2_geom_cells_c5, y1b, __oldb_1)
            begin
                y1_geom_cells_c5 = pop!(y1_geom_cells_c5_stack)
                __oldb_1 = y1_geom_cells_c5b
                y1_geom_cells_c5b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_74!(n1_geom_cells_c5, y1b, __oldb_1)
            begin
                x3_geom_cells_c5 = pop!(x3_geom_cells_c5_stack)
                __oldb_1 = x3_geom_cells_c5b
                x3_geom_cells_c5b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_75!(x1b, __oldb_1, n3_geom_cells_c5)
            begin
                x2_geom_cells_c5 = pop!(x2_geom_cells_c5_stack)
                __oldb_1 = x2_geom_cells_c5b
                x2_geom_cells_c5b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_76!(n2_geom_cells_c5, x1b, __oldb_1)
            begin
                x1_geom_cells_c5 = pop!(x1_geom_cells_c5_stack)
                __oldb_1 = x1_geom_cells_c5b
                x1_geom_cells_c5b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_77!(n1_geom_cells_c5, x1b, __oldb_1)
        end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_midpoints_4_4, -1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_27!(__inl_midpoints_4_4, par1, x0b, x1b, y0b, y1b)
    for c_stiff_diag_c3 = __inl_stiff_diag_3_5:-1:1
        begin
            CUDA.@allowscalar begin
                    n1_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 1]
                    n2_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 2]
                    n3_stiff_diag_c3 = c2v0[c_stiff_diag_c3, 3]
                    __cse_137 = gx0[c_stiff_diag_c3, 3]
                    __cse_138 = gy0[c_stiff_diag_c3, 3]
                    __cse_139 = kd0b[n3_stiff_diag_c3]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_78!(w_stiff_diag_c3b, __cse_137, __cse_138, __cse_139)
            begin
                __cse_140 = w_stiff_diag_c3 * __cse_139
                __cse_141 = __cse_137 * __cse_140
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_79!(__cse_141, gx0b, c_stiff_diag_c3)
            begin
                __cse_142 = __cse_138 * __cse_140
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_80!(gy0b, __cse_142, c_stiff_diag_c3)
            CUDA.@allowscalar begin
                    __cse_143 = gx0[c_stiff_diag_c3, 2]
                    __cse_144 = gy0[c_stiff_diag_c3, 2]
                    __cse_145 = kd0b[n2_stiff_diag_c3]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_81!(w_stiff_diag_c3b, __cse_145, __cse_143, __cse_144)
            begin
                __cse_146 = w_stiff_diag_c3 * __cse_145
                __cse_147 = __cse_143 * __cse_146
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_82!(gx0b, c_stiff_diag_c3, __cse_147)
            begin
                __cse_148 = __cse_144 * __cse_146
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_83!(gy0b, __cse_148, c_stiff_diag_c3)
            CUDA.@allowscalar begin
                    __cse_149 = gx0[c_stiff_diag_c3, 1]
                    __cse_150 = gy0[c_stiff_diag_c3, 1]
                    __cse_151 = kd0b[n1_stiff_diag_c3]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_84!(w_stiff_diag_c3b, __cse_150, __cse_151, __cse_149)
            begin
                __cse_152 = w_stiff_diag_c3 * __cse_151
                __cse_153 = __cse_149 * __cse_152
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_85!(gx0b, c_stiff_diag_c3, __cse_153)
            begin
                __cse_154 = __cse_150 * __cse_152
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_86!(gy0b, c_stiff_diag_c3, __cse_154)
            begin
                w_stiff_diag_c3 = pop!(w_stiff_diag_c3_stack)
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_87!(w_stiff_diag_c3b, area0b, c_stiff_diag_c3)
        end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_stiff_diag_3_6, -1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_28!(__inl_stiff_diag_3_6, kd0b)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_lumped_mass_2_3, -1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_29!(__inl_lumped_mass_2_3, area0b, c2v0, m0b)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_lumped_mass_2_4, -1) + 1, nthread_per_block)) cuda_kernel_root_geometry_b_30!(__inl_lumped_mass_2_4, m0b)
    for c_geom_cells_c1 = __inl_geom_cells_1_4:-1:1
        begin
            __cse_155 = 1.0 / det_geom_cells_c1
            __cse_157 = x2_geom_cells_c1 - x1_geom_cells_c1
            __cse_158 = det_geom_cells_c1 ^ 2
            __cse_163 = y3_geom_cells_c1 - y1_geom_cells_c1
            CUDA.@allowscalar begin
                    n1_geom_cells_c1 = c2v0[c_geom_cells_c1, 1]
                    n2_geom_cells_c1 = c2v0[c_geom_cells_c1, 2]
                    n3_geom_cells_c1 = c2v0[c_geom_cells_c1, 3]
                    __oldb_0 = gy0b[c_geom_cells_c1, 3]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_88!(gy0b, c_geom_cells_c1)
            CUDA.@allowscalar begin
                    __cse_156 = __cse_155 * __oldb_0
                    x2_geom_cells_c1b = x2_geom_cells_c1b + __cse_156
                    x1_geom_cells_c1b = x1_geom_cells_c1b + -__cse_156
                    det_geom_cells_c1b = det_geom_cells_c1b + -(__cse_157 / __cse_158) * __oldb_0
                    __oldb_0 = gy0b[c_geom_cells_c1, 2]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_89!(gy0b, c_geom_cells_c1)
            CUDA.@allowscalar begin
                    __cse_159 = __cse_155 * __oldb_0
                    x1_geom_cells_c1b = x1_geom_cells_c1b + __cse_159
                    x3_geom_cells_c1b = x3_geom_cells_c1b + -__cse_159
                    det_geom_cells_c1b = det_geom_cells_c1b + -((x1_geom_cells_c1 - x3_geom_cells_c1) / __cse_158) * __oldb_0
                    __oldb_0 = gy0b[c_geom_cells_c1, 1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_90!(gy0b, c_geom_cells_c1)
            CUDA.@allowscalar begin
                    __cse_160 = __cse_155 * __oldb_0
                    x3_geom_cells_c1b = x3_geom_cells_c1b + __cse_160
                    x2_geom_cells_c1b = x2_geom_cells_c1b + -__cse_160
                    det_geom_cells_c1b = det_geom_cells_c1b + -((x3_geom_cells_c1 - x2_geom_cells_c1) / __cse_158) * __oldb_0
                    __oldb_0 = gx0b[c_geom_cells_c1, 3]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_91!(gx0b, c_geom_cells_c1)
            CUDA.@allowscalar begin
                    __cse_161 = __cse_155 * __oldb_0
                    y1_geom_cells_c1b = y1_geom_cells_c1b + __cse_161
                    y2_geom_cells_c1b = y2_geom_cells_c1b + -__cse_161
                    det_geom_cells_c1b = det_geom_cells_c1b + -((y1_geom_cells_c1 - y2_geom_cells_c1) / __cse_158) * __oldb_0
                    __oldb_0 = gx0b[c_geom_cells_c1, 2]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_92!(gx0b, c_geom_cells_c1)
            CUDA.@allowscalar begin
                    __cse_162 = __cse_155 * __oldb_0
                    y3_geom_cells_c1b = y3_geom_cells_c1b + __cse_162
                    y1_geom_cells_c1b = y1_geom_cells_c1b + -__cse_162
                    det_geom_cells_c1b = det_geom_cells_c1b + -(__cse_163 / __cse_158) * __oldb_0
                    __oldb_0 = gx0b[c_geom_cells_c1, 1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_93!(gx0b, c_geom_cells_c1)
            CUDA.@allowscalar begin
                    __cse_164 = __cse_155 * __oldb_0
                    y2_geom_cells_c1b = y2_geom_cells_c1b + __cse_164
                    y3_geom_cells_c1b = y3_geom_cells_c1b + -__cse_164
                    det_geom_cells_c1b = det_geom_cells_c1b + -((y2_geom_cells_c1 - y3_geom_cells_c1) / __cse_158) * __oldb_0
                    __oldb_0 = area0b[c_geom_cells_c1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_94!(area0b, c_geom_cells_c1)
            begin
                det_geom_cells_c1b = det_geom_cells_c1b + 0.5__oldb_0
                det_geom_cells_c1 = pop!(det_geom_cells_c1_stack)
                __oldb_1 = det_geom_cells_c1b
                det_geom_cells_c1b = 0.0
                __cse_165 = __cse_163 * __oldb_1
                x2_geom_cells_c1b = x2_geom_cells_c1b + __cse_165
                x1_geom_cells_c1b = x1_geom_cells_c1b + -__cse_165
                __cse_166 = __cse_157 * __oldb_1
                y3_geom_cells_c1b = y3_geom_cells_c1b + __cse_166
                y1_geom_cells_c1b = y1_geom_cells_c1b + -__cse_166
                __cse_167 = -__oldb_1
                __cse_168 = (y2_geom_cells_c1 - y1_geom_cells_c1) * __cse_167
                x3_geom_cells_c1b = x3_geom_cells_c1b + __cse_168
                x1_geom_cells_c1b = x1_geom_cells_c1b + -__cse_168
                __cse_169 = (x3_geom_cells_c1 - x1_geom_cells_c1) * __cse_167
                y2_geom_cells_c1b = y2_geom_cells_c1b + __cse_169
                y1_geom_cells_c1b = y1_geom_cells_c1b + -__cse_169
                y3_geom_cells_c1 = pop!(y3_geom_cells_c1_stack)
                __oldb_1 = y3_geom_cells_c1b
                y3_geom_cells_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_95!(n3_geom_cells_c1, __oldb_1, y0b)
            begin
                y2_geom_cells_c1 = pop!(y2_geom_cells_c1_stack)
                __oldb_1 = y2_geom_cells_c1b
                y2_geom_cells_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_96!(__oldb_1, n2_geom_cells_c1, y0b)
            begin
                y1_geom_cells_c1 = pop!(y1_geom_cells_c1_stack)
                __oldb_1 = y1_geom_cells_c1b
                y1_geom_cells_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_97!(n1_geom_cells_c1, __oldb_1, y0b)
            begin
                x3_geom_cells_c1 = pop!(x3_geom_cells_c1_stack)
                __oldb_1 = x3_geom_cells_c1b
                x3_geom_cells_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_98!(n3_geom_cells_c1, __oldb_1, x0b)
            begin
                x2_geom_cells_c1 = pop!(x2_geom_cells_c1_stack)
                __oldb_1 = x2_geom_cells_c1b
                x2_geom_cells_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_99!(__oldb_1, x0b, n2_geom_cells_c1)
            begin
                x1_geom_cells_c1 = pop!(x1_geom_cells_c1_stack)
                __oldb_1 = x1_geom_cells_c1b
                x1_geom_cells_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_geometry_b_100!(n1_geom_cells_c1, __oldb_1, x0b)
        end
    end
    return nothing
end

function root_geometry_cuda(x0, y0, c2v0, area0, gx0, gy0, m0, kd0, x1, y1, c2v1, area1, gx1, gy1, m1, kd1, par1, x2, y2, c2v2, area2, gx2, gy2, m2, kd2, par2, x3, y3, c2v3, area3, gx3, gy3, m3, kd3, par3)
    nthread_per_block = 256
    __inl_geom_cells_1_4 = 454
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_geom_cells_1_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_1!(__inl_geom_cells_1_4, area0, c2v0, gx0, gy0, x0, y0)
    __inl_lumped_mass_2_3 = 454
    __inl_lumped_mass_2_4 = 274
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_2_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_2!(__inl_lumped_mass_2_4, m0)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_2_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_3!(__inl_lumped_mass_2_3, area0, c2v0, m0)
    __inl_stiff_diag_3_5 = 454
    __inl_stiff_diag_3_6 = 274
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_stiff_diag_3_6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_4!(__inl_stiff_diag_3_6, kd0)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_stiff_diag_3_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_5!(__inl_stiff_diag_3_5, area0, c2v0, gx0, gy0, kd0)
    __inl_midpoints_4_4 = 1002
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_midpoints_4_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_6!(__inl_midpoints_4_4, par1, x0, x1, y0, y1)
    __inl_geom_cells_5_4 = 1816
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_geom_cells_5_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_7!(__inl_geom_cells_5_4, area1, c2v1, gx1, gy1, x1, y1)
    __inl_lumped_mass_6_3 = 1816
    __inl_lumped_mass_6_4 = 1002
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_6_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_8!(__inl_lumped_mass_6_4, m1)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_6_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_9!(__inl_lumped_mass_6_3, area1, c2v1, m1)
    __inl_stiff_diag_7_5 = 1816
    __inl_stiff_diag_7_6 = 1002
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_stiff_diag_7_6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_10!(__inl_stiff_diag_7_6, kd1)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_stiff_diag_7_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_11!(__inl_stiff_diag_7_5, area1, c2v1, gx1, gy1, kd1)
    __inl_midpoints_8_4 = 3820
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_midpoints_8_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_12!(__inl_midpoints_8_4, par2, x1, x2, y1, y2)
    __inl_geom_cells_9_4 = 7264
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_geom_cells_9_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_13!(__inl_geom_cells_9_4, area2, c2v2, gx2, gy2, x2, y2)
    __inl_lumped_mass_10_3 = 7264
    __inl_lumped_mass_10_4 = 3820
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_10_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_14!(__inl_lumped_mass_10_4, m2)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_10_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_15!(__inl_lumped_mass_10_3, area2, c2v2, m2)
    __inl_stiff_diag_11_5 = 7264
    __inl_stiff_diag_11_6 = 3820
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_stiff_diag_11_6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_16!(__inl_stiff_diag_11_6, kd2)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_stiff_diag_11_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_17!(__inl_stiff_diag_11_5, area2, c2v2, gx2, gy2, kd2)
    __inl_midpoints_12_4 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_midpoints_12_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_18!(__inl_midpoints_12_4, par3, x2, x3, y2, y3)
    __inl_geom_cells_13_4 = 29056
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_geom_cells_13_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_19!(__inl_geom_cells_13_4, area3, c2v3, gx3, gy3, x3, y3)
    __inl_lumped_mass_14_3 = 29056
    __inl_lumped_mass_14_4 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_14_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_20!(__inl_lumped_mass_14_4, m3)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_14_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_21!(__inl_lumped_mass_14_3, area3, c2v3, m3)
    __inl_stiff_diag_15_5 = 29056
    __inl_stiff_diag_15_6 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_stiff_diag_15_6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_22!(__inl_stiff_diag_15_6, kd3)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_stiff_diag_15_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_23!(__inl_stiff_diag_15_5, area3, c2v3, gx3, gy3, kd3)
    return nothing
end
