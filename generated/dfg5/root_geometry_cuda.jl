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

function cuda_kernel_root_geometry_24!(__inl_midpoints_16_4, par4, x3, x4, y3, y4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_midpoints_16_4 - 1, 1) + 1
                return nothing
            end
            i_midpoints_c16 = 1 + (__tid - 1)
            p1_midpoints_c16 = par4[i_midpoints_c16, 1]
            p2_midpoints_c16 = par4[i_midpoints_c16, 2]
            x4[i_midpoints_c16] = 0.5 * (x3[p1_midpoints_c16] + x3[p2_midpoints_c16])
            y4[i_midpoints_c16] = 0.5 * (y3[p1_midpoints_c16] + y3[p2_midpoints_c16])
            return nothing
        end
end

function cuda_kernel_root_geometry_25!(__inl_geom_cells_17_4, area4, c2v4, gx4, gy4, x4, y4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_geom_cells_17_4 - 1, 1) + 1
                return nothing
            end
            c_geom_cells_c17 = 1 + (__tid - 1)
            n1_geom_cells_c17 = c2v4[c_geom_cells_c17, 1]
            n2_geom_cells_c17 = c2v4[c_geom_cells_c17, 2]
            n3_geom_cells_c17 = c2v4[c_geom_cells_c17, 3]
            x1_geom_cells_c17 = x4[n1_geom_cells_c17]
            x2_geom_cells_c17 = x4[n2_geom_cells_c17]
            x3_geom_cells_c17 = x4[n3_geom_cells_c17]
            y1_geom_cells_c17 = y4[n1_geom_cells_c17]
            y2_geom_cells_c17 = y4[n2_geom_cells_c17]
            y3_geom_cells_c17 = y4[n3_geom_cells_c17]
            det_geom_cells_c17 = (x2_geom_cells_c17 - x1_geom_cells_c17) * (y3_geom_cells_c17 - y1_geom_cells_c17) - (x3_geom_cells_c17 - x1_geom_cells_c17) * (y2_geom_cells_c17 - y1_geom_cells_c17)
            area4[c_geom_cells_c17] = 0.5det_geom_cells_c17
            gx4[c_geom_cells_c17, 1] = (y2_geom_cells_c17 - y3_geom_cells_c17) / det_geom_cells_c17
            gx4[c_geom_cells_c17, 2] = (y3_geom_cells_c17 - y1_geom_cells_c17) / det_geom_cells_c17
            gx4[c_geom_cells_c17, 3] = (y1_geom_cells_c17 - y2_geom_cells_c17) / det_geom_cells_c17
            gy4[c_geom_cells_c17, 1] = (x3_geom_cells_c17 - x2_geom_cells_c17) / det_geom_cells_c17
            gy4[c_geom_cells_c17, 2] = (x1_geom_cells_c17 - x3_geom_cells_c17) / det_geom_cells_c17
            gy4[c_geom_cells_c17, 3] = (x2_geom_cells_c17 - x1_geom_cells_c17) / det_geom_cells_c17
            return nothing
        end
end

function cuda_kernel_root_geometry_26!(__inl_lumped_mass_18_4, m4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_18_4 - 1, 1) + 1
                return nothing
            end
            i_lumped_mass_c18 = 1 + (__tid - 1)
            m4[i_lumped_mass_c18] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_27!(__inl_lumped_mass_18_3, area4, c2v4, m4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_lumped_mass_18_3 - 1, 1) + 1
                return nothing
            end
            c_lumped_mass_c18 = 1 + (__tid - 1)
            n1_lumped_mass_c18 = c2v4[c_lumped_mass_c18, 1]
            n2_lumped_mass_c18 = c2v4[c_lumped_mass_c18, 2]
            n3_lumped_mass_c18 = c2v4[c_lumped_mass_c18, 3]
            w_lumped_mass_c18 = area4[c_lumped_mass_c18] / 3.0
            __stade_wa_add!(m4, n1_lumped_mass_c18, w_lumped_mass_c18)
            __stade_wa_add!(m4, n2_lumped_mass_c18, w_lumped_mass_c18)
            __stade_wa_add!(m4, n3_lumped_mass_c18, w_lumped_mass_c18)
            return nothing
        end
end

function cuda_kernel_root_geometry_28!(__inl_stiff_diag_19_6, kd4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_stiff_diag_19_6 - 1, 1) + 1
                return nothing
            end
            i_stiff_diag_c19 = 1 + (__tid - 1)
            kd4[i_stiff_diag_c19] = 0.0
            return nothing
        end
end

function cuda_kernel_root_geometry_29!(__inl_stiff_diag_19_5, area4, c2v4, gx4, gy4, kd4)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_stiff_diag_19_5 - 1, 1) + 1
                return nothing
            end
            c_stiff_diag_c19 = 1 + (__tid - 1)
            n1_stiff_diag_c19 = c2v4[c_stiff_diag_c19, 1]
            n2_stiff_diag_c19 = c2v4[c_stiff_diag_c19, 2]
            n3_stiff_diag_c19 = c2v4[c_stiff_diag_c19, 3]
            w_stiff_diag_c19 = area4[c_stiff_diag_c19]
            __stade_wa_add!(kd4, n1_stiff_diag_c19, w_stiff_diag_c19 * (gx4[c_stiff_diag_c19, 1] * gx4[c_stiff_diag_c19, 1] + gy4[c_stiff_diag_c19, 1] * gy4[c_stiff_diag_c19, 1]))
            __stade_wa_add!(kd4, n2_stiff_diag_c19, w_stiff_diag_c19 * (gx4[c_stiff_diag_c19, 2] * gx4[c_stiff_diag_c19, 2] + gy4[c_stiff_diag_c19, 2] * gy4[c_stiff_diag_c19, 2]))
            __stade_wa_add!(kd4, n3_stiff_diag_c19, w_stiff_diag_c19 * (gx4[c_stiff_diag_c19, 3] * gx4[c_stiff_diag_c19, 3] + gy4[c_stiff_diag_c19, 3] * gy4[c_stiff_diag_c19, 3]))
            return nothing
        end
end

function root_geometry_cuda(x0, y0, c2v0, area0, gx0, gy0, m0, kd0, x1, y1, c2v1, area1, gx1, gy1, m1, kd1, par1, x2, y2, c2v2, area2, gx2, gy2, m2, kd2, par2, x3, y3, c2v3, area3, gx3, gy3, m3, kd3, par3, x4, y4, c2v4, area4, gx4, gy4, m4, kd4, par4)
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
    __inl_midpoints_16_4 = 58864
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_midpoints_16_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_24!(__inl_midpoints_16_4, par4, x3, x4, y3, y4)
    __inl_geom_cells_17_4 = 116224
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_geom_cells_17_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_25!(__inl_geom_cells_17_4, area4, c2v4, gx4, gy4, x4, y4)
    __inl_lumped_mass_18_3 = 116224
    __inl_lumped_mass_18_4 = 58864
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_18_4 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_26!(__inl_lumped_mass_18_4, m4)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_lumped_mass_18_3 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_27!(__inl_lumped_mass_18_3, area4, c2v4, m4)
    __inl_stiff_diag_19_5 = 116224
    __inl_stiff_diag_19_6 = 58864
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_stiff_diag_19_6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_28!(__inl_stiff_diag_19_6, kd4)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_stiff_diag_19_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_geometry_29!(__inl_stiff_diag_19_5, area4, c2v4, gx4, gy4, kd4)
    return nothing
end
