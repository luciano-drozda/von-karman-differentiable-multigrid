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

function cuda_kernel_root_pre_b_1!(ex1, ex2, ux, uxo, uy, uyo, wx, wy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(14904 - 1, 1) + 1
                return nothing
            end
            i1 = 1 + (__tid - 1)
            wx[i1] = ex1[1] * ux[i1] + ex2[1] * uxo[i1]
            wy[i1] = ex1[1] * uy[i1] + ex2[1] * uyo[i1]
            return nothing
        end
end

function cuda_kernel_root_pre_b_2!(__inl_conv_apply_1_12, cvx, cvy)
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

function cuda_kernel_root_pre_b_3!(__inl_grad_apply_2_7, gpx, gpy)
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

function cuda_kernel_root_pre_b_4!(bd1, bd2, cvx, cvy, dt, fx, fy, gpx, gpy, m3, sx, sy, ux, uxo, uy, uyo)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(14904 - 1, 1) + 1
                return nothing
            end
            i2 = 1 + (__tid - 1)
            __cse_6 = m3[i2] / dt[1]
            __cse_7 = ux[i2]
            fx[i2] = (__cse_6 * (bd1[1] * __cse_7 + bd2[1] * uxo[i2]) - cvx[i2]) - gpx[i2]
            __cse_8 = uy[i2]
            fy[i2] = (__cse_6 * (bd1[1] * __cse_8 + bd2[1] * uyo[i2]) - cvy[i2]) - gpy[i2]
            sx[i2] = __cse_7
            sy[i2] = __cse_8
            return nothing
        end
end

function cuda_kernel_root_pre_b_5!(__inl_set_at_3_5, amp, lv3, sx, vbx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_set_at_3_5 - 1, 1) + 1
                return nothing
            end
            k_set_at_c3 = 1 + (__tid - 1)
            v_set_at_c3 = lv3[k_set_at_c3]
            sx[v_set_at_c3] = amp[1] * vbx[k_set_at_c3]
            return nothing
        end
end

function cuda_kernel_root_pre_b_6!(__inl_set_at_4_5, amp, lv3, sy, vby)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_set_at_4_5 - 1, 1) + 1
                return nothing
            end
            k_set_at_c4 = 1 + (__tid - 1)
            v_set_at_c4 = lv3[k_set_at_c4]
            sy[v_set_at_c4] = amp[1] * vby[k_set_at_c4]
            return nothing
        end
end

function cuda_kernel_root_pre_b_7!(__inl_set_at_4_5, amp, ampb, lv3, syb, vby, vbyb)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_set_at_4_5, -1) + 1
                return nothing
            end
            k_set_at_c4 = __inl_set_at_4_5 + (__tid - 1) * -1
            v_set_at_c4 = lv3[k_set_at_c4]
            __oldb_0 = syb[v_set_at_c4]
            syb[v_set_at_c4] = 0.0
            __stade_wa_add!(ampb, 1, vby[k_set_at_c4] * __oldb_0)
            vbyb[k_set_at_c4] = vbyb[k_set_at_c4] + amp[1] * __oldb_0
            return nothing
        end
end

function cuda_kernel_root_pre_b_8!(__inl_set_at_3_5, amp, ampb, lv3, sxb, vbx, vbxb)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_set_at_3_5, -1) + 1
                return nothing
            end
            k_set_at_c3 = __inl_set_at_3_5 + (__tid - 1) * -1
            v_set_at_c3 = lv3[k_set_at_c3]
            __oldb_0 = sxb[v_set_at_c3]
            sxb[v_set_at_c3] = 0.0
            __stade_wa_add!(ampb, 1, vbx[k_set_at_c3] * __oldb_0)
            vbxb[k_set_at_c3] = vbxb[k_set_at_c3] + amp[1] * __oldb_0
            return nothing
        end
end

function cuda_kernel_root_pre_b_9!(bd1, bd1b, bd2, bd2b, cvxb, cvyb, dt, dtb, fxb, fyb, gpxb, gpyb, m3, m3b, sxb, syb, ux, uxb, uxo, uxob, uy, uyb, uyo, uyob)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - 14904, -1) + 1
                return nothing
            end
            i2 = 14904 + (__tid - 1) * -1
            __oldb_0 = syb[i2]
            syb[i2] = 0.0
            uyb[i2] = uyb[i2] + __oldb_0
            __oldb_0 = sxb[i2]
            sxb[i2] = 0.0
            uxb[i2] = uxb[i2] + __oldb_0
            __oldb_0 = fyb[i2]
            fyb[i2] = 0.0
            __cse_9 = 1.0 / dt[1]
            __cse_10 = uy[i2]
            __cse_11 = uyo[i2]
            __cse_12 = (bd1[1] * __cse_10 + bd2[1] * __cse_11) * __oldb_0
            m3b[i2] = m3b[i2] + __cse_9 * __cse_12
            __cse_13 = m3[i2]
            __cse_14 = -(__cse_13 / dt[1] ^ 2)
            __stade_wa_add!(dtb, 1, __cse_14 * __cse_12)
            __cse_15 = __cse_13 / dt[1]
            __cse_16 = __cse_15 * __oldb_0
            __stade_wa_add!(bd1b, 1, __cse_10 * __cse_16)
            uyb[i2] = uyb[i2] + bd1[1] * __cse_16
            __stade_wa_add!(bd2b, 1, __cse_11 * __cse_16)
            uyob[i2] = uyob[i2] + bd2[1] * __cse_16
            __cse_17 = -__oldb_0
            cvyb[i2] = cvyb[i2] + __cse_17
            gpyb[i2] = gpyb[i2] + __cse_17
            __oldb_0 = fxb[i2]
            fxb[i2] = 0.0
            __cse_18 = ux[i2]
            __cse_19 = uxo[i2]
            __cse_20 = (bd1[1] * __cse_18 + bd2[1] * __cse_19) * __oldb_0
            m3b[i2] = m3b[i2] + __cse_9 * __cse_20
            __stade_wa_add!(dtb, 1, __cse_14 * __cse_20)
            __cse_21 = __cse_15 * __oldb_0
            __stade_wa_add!(bd1b, 1, __cse_18 * __cse_21)
            uxb[i2] = uxb[i2] + bd1[1] * __cse_21
            __stade_wa_add!(bd2b, 1, __cse_19 * __cse_21)
            uxob[i2] = uxob[i2] + bd2[1] * __cse_21
            __cse_22 = -__oldb_0
            cvxb[i2] = cvxb[i2] + __cse_22
            gpxb[i2] = gpxb[i2] + __cse_22
            return nothing
        end
end

function cuda_kernel_root_pre_b_10!(__inl_grad_apply_2_7, gpxb, gpyb)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_grad_apply_2_7, -1) + 1
                return nothing
            end
            i_grad_apply_c2 = __inl_grad_apply_2_7 + (__tid - 1) * -1
            gpyb[i_grad_apply_c2] = 0.0
            gpxb[i_grad_apply_c2] = 0.0
            return nothing
        end
end

function cuda_kernel_root_pre_b_11!(__inl_conv_apply_1_12, cvxb, cvyb)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_conv_apply_1_12, -1) + 1
                return nothing
            end
            i_conv_apply_c1 = __inl_conv_apply_1_12 + (__tid - 1) * -1
            cvyb[i_conv_apply_c1] = 0.0
            cvxb[i_conv_apply_c1] = 0.0
            return nothing
        end
end

function cuda_kernel_root_pre_b_12!(ex1, ex1b, ex2, ex2b, ux, uxb, uxo, uxob, uy, uyb, uyo, uyob, wxb, wyb)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - 14904, -1) + 1
                return nothing
            end
            i1 = 14904 + (__tid - 1) * -1
            __oldb_0 = wyb[i1]
            wyb[i1] = 0.0
            __stade_wa_add!(ex1b, 1, uy[i1] * __oldb_0)
            uyb[i1] = uyb[i1] + ex1[1] * __oldb_0
            __stade_wa_add!(ex2b, 1, uyo[i1] * __oldb_0)
            uyob[i1] = uyob[i1] + ex2[1] * __oldb_0
            __oldb_0 = wxb[i1]
            wxb[i1] = 0.0
            __stade_wa_add!(ex1b, 1, ux[i1] * __oldb_0)
            uxb[i1] = uxb[i1] + ex1[1] * __oldb_0
            __stade_wa_add!(ex2b, 1, uxo[i1] * __oldb_0)
            uxob[i1] = uxob[i1] + ex2[1] * __oldb_0
            return nothing
        end
end

function cuda_glue_root_pre_b_1!(amp, bd1, bd2, dt, ex1, ex2, ampb, bd1b, bd2b, cstabb, dtb, epsvb, ex1b, ex2b, prm)
    @inbounds begin
            amp[1] = 0.0
            bd1[1] = 0.0
            bd2[1] = 0.0
            dt[1] = 0.0
            ex1[1] = 0.0
            ex2[1] = 0.0
            ampb[1] = 0.0
            bd1b[1] = 0.0
            bd2b[1] = 0.0
            cstabb[1] = 0.0
            dtb[1] = 0.0
            epsvb[1] = 0.0
            ex1b[1] = 0.0
            ex2b[1] = 0.0
            dt[1] = prm[2]
            bd1[1] = prm[4]
            bd2[1] = prm[5]
            ex1[1] = prm[6]
            ex2[1] = prm[7]
            amp[1] = prm[8]
            return nothing
        end
end

function cuda_glue_root_pre_b_2!(wcy_conv_apply_c1, c_conv_apply_c1, gx3, gy3, wcx_conv_apply_c1, n1_conv_apply_c1, tx_conv_apply_c1, sx_conv_apply_c1, cvx, n2_conv_apply_c1, n3_conv_apply_c1, ty_conv_apply_c1, sy_conv_apply_c1, cvy)
    @inbounds begin
            __cse_1 = wcx_conv_apply_c1 * gx3[c_conv_apply_c1, 1] + wcy_conv_apply_c1 * gy3[c_conv_apply_c1, 1]
            cvx[n1_conv_apply_c1] = cvx[n1_conv_apply_c1] + tx_conv_apply_c1 + sx_conv_apply_c1 * __cse_1
            __cse_2 = wcx_conv_apply_c1 * gx3[c_conv_apply_c1, 2] + wcy_conv_apply_c1 * gy3[c_conv_apply_c1, 2]
            cvx[n2_conv_apply_c1] = cvx[n2_conv_apply_c1] + tx_conv_apply_c1 + sx_conv_apply_c1 * __cse_2
            __cse_3 = wcx_conv_apply_c1 * gx3[c_conv_apply_c1, 3] + wcy_conv_apply_c1 * gy3[c_conv_apply_c1, 3]
            cvx[n3_conv_apply_c1] = cvx[n3_conv_apply_c1] + tx_conv_apply_c1 + sx_conv_apply_c1 * __cse_3
            cvy[n1_conv_apply_c1] = cvy[n1_conv_apply_c1] + ty_conv_apply_c1 + sy_conv_apply_c1 * __cse_1
            cvy[n2_conv_apply_c1] = cvy[n2_conv_apply_c1] + ty_conv_apply_c1 + sy_conv_apply_c1 * __cse_2
            cvy[n3_conv_apply_c1] = cvy[n3_conv_apply_c1] + ty_conv_apply_c1 + sy_conv_apply_c1 * __cse_3
            return nothing
        end
end

function cuda_glue_root_pre_b_3!(gpx, __cse_4, n1_grad_apply_c2, n2_grad_apply_c2, n3_grad_apply_c2)
    @inbounds begin
            gpx[n1_grad_apply_c2] = gpx[n1_grad_apply_c2] + __cse_4
            gpx[n2_grad_apply_c2] = gpx[n2_grad_apply_c2] + __cse_4
            gpx[n3_grad_apply_c2] = gpx[n3_grad_apply_c2] + __cse_4
            return nothing
        end
end

function cuda_glue_root_pre_b_4!(gpy, __cse_5, n1_grad_apply_c2, n2_grad_apply_c2, n3_grad_apply_c2)
    @inbounds begin
            gpy[n1_grad_apply_c2] = gpy[n1_grad_apply_c2] + __cse_5
            gpy[n2_grad_apply_c2] = gpy[n2_grad_apply_c2] + __cse_5
            gpy[n3_grad_apply_c2] = gpy[n3_grad_apply_c2] + __cse_5
            return nothing
        end
end

function cuda_glue_root_pre_b_5!(__oldb_1, __cse_29, gy3b, c_grad_apply_c2, gy3, pb, n1_grad_apply_c2)
    @inbounds begin
            gy3b[c_grad_apply_c2, 1] = gy3b[c_grad_apply_c2, 1] + __cse_29 * __oldb_1
            pb[n1_grad_apply_c2] = pb[n1_grad_apply_c2] + gy3[c_grad_apply_c2, 1] * __oldb_1
            return nothing
        end
end

function cuda_glue_root_pre_b_6!(__cse_30, __oldb_1, gy3b, c_grad_apply_c2, gy3, pb, n2_grad_apply_c2)
    @inbounds begin
            gy3b[c_grad_apply_c2, 2] = gy3b[c_grad_apply_c2, 2] + __cse_30 * __oldb_1
            pb[n2_grad_apply_c2] = pb[n2_grad_apply_c2] + gy3[c_grad_apply_c2, 2] * __oldb_1
            return nothing
        end
end

function cuda_glue_root_pre_b_7!(__oldb_1, gy3b, __cse_31, c_grad_apply_c2, gy3, pb, n3_grad_apply_c2)
    @inbounds begin
            gy3b[c_grad_apply_c2, 3] = gy3b[c_grad_apply_c2, 3] + __cse_31 * __oldb_1
            pb[n3_grad_apply_c2] = pb[n3_grad_apply_c2] + gy3[c_grad_apply_c2, 3] * __oldb_1
            return nothing
        end
end

function cuda_glue_root_pre_b_8!(gx3b, __oldb_1, __cse_29, c_grad_apply_c2, gx3, pb, n1_grad_apply_c2, __cse_30, n2_grad_apply_c2, __cse_31, n3_grad_apply_c2)
    @inbounds begin
            gx3b[c_grad_apply_c2, 1] = gx3b[c_grad_apply_c2, 1] + __cse_29 * __oldb_1
            pb[n1_grad_apply_c2] = pb[n1_grad_apply_c2] + gx3[c_grad_apply_c2, 1] * __oldb_1
            gx3b[c_grad_apply_c2, 2] = gx3b[c_grad_apply_c2, 2] + __cse_30 * __oldb_1
            pb[n2_grad_apply_c2] = pb[n2_grad_apply_c2] + gx3[c_grad_apply_c2, 2] * __oldb_1
            gx3b[c_grad_apply_c2, 3] = gx3b[c_grad_apply_c2, 3] + __cse_31 * __oldb_1
            pb[n3_grad_apply_c2] = pb[n3_grad_apply_c2] + gx3[c_grad_apply_c2, 3] * __oldb_1
            return nothing
        end
end

function cuda_glue_root_pre_b_9!(area3b, __oldb_1, c_grad_apply_c2)
    @inbounds begin
            area3b[c_grad_apply_c2] = area3b[c_grad_apply_c2] + 0.3333333333333333__oldb_1
            return nothing
        end
end

function cuda_glue_root_pre_b_10!(__cse_36, gx3b, c_conv_apply_c1, wcx_conv_apply_c1)
    @inbounds begin
            gx3b[c_conv_apply_c1, 3] = gx3b[c_conv_apply_c1, 3] + wcx_conv_apply_c1 * __cse_36
            return nothing
        end
end

function cuda_glue_root_pre_b_11!(__cse_36, wcy_conv_apply_c1, c_conv_apply_c1, gy3b)
    @inbounds begin
            gy3b[c_conv_apply_c1, 3] = gy3b[c_conv_apply_c1, 3] + wcy_conv_apply_c1 * __cse_36
            return nothing
        end
end

function cuda_glue_root_pre_b_12!(gx3b, c_conv_apply_c1, __cse_41, wcx_conv_apply_c1)
    @inbounds begin
            gx3b[c_conv_apply_c1, 2] = gx3b[c_conv_apply_c1, 2] + wcx_conv_apply_c1 * __cse_41
            return nothing
        end
end

function cuda_glue_root_pre_b_13!(wcy_conv_apply_c1, c_conv_apply_c1, __cse_41, gy3b)
    @inbounds begin
            gy3b[c_conv_apply_c1, 2] = gy3b[c_conv_apply_c1, 2] + wcy_conv_apply_c1 * __cse_41
            return nothing
        end
end

function cuda_glue_root_pre_b_14!(__cse_46, gx3b, c_conv_apply_c1, wcx_conv_apply_c1)
    @inbounds begin
            gx3b[c_conv_apply_c1, 1] = gx3b[c_conv_apply_c1, 1] + wcx_conv_apply_c1 * __cse_46
            return nothing
        end
end

function cuda_glue_root_pre_b_15!(__cse_46, wcy_conv_apply_c1, c_conv_apply_c1, gy3b)
    @inbounds begin
            gy3b[c_conv_apply_c1, 1] = gy3b[c_conv_apply_c1, 1] + wcy_conv_apply_c1 * __cse_46
            return nothing
        end
end

function cuda_glue_root_pre_b_16!(gx3b, c_conv_apply_c1, __cse_48, wcx_conv_apply_c1)
    @inbounds begin
            gx3b[c_conv_apply_c1, 3] = gx3b[c_conv_apply_c1, 3] + wcx_conv_apply_c1 * __cse_48
            return nothing
        end
end

function cuda_glue_root_pre_b_17!(wcy_conv_apply_c1, c_conv_apply_c1, gy3b, __cse_48)
    @inbounds begin
            gy3b[c_conv_apply_c1, 3] = gy3b[c_conv_apply_c1, 3] + wcy_conv_apply_c1 * __cse_48
            return nothing
        end
end

function cuda_glue_root_pre_b_18!(__cse_50, gx3b, c_conv_apply_c1, wcx_conv_apply_c1)
    @inbounds begin
            gx3b[c_conv_apply_c1, 2] = gx3b[c_conv_apply_c1, 2] + wcx_conv_apply_c1 * __cse_50
            return nothing
        end
end

function cuda_glue_root_pre_b_19!(__cse_50, wcy_conv_apply_c1, c_conv_apply_c1, gy3b)
    @inbounds begin
            gy3b[c_conv_apply_c1, 2] = gy3b[c_conv_apply_c1, 2] + wcy_conv_apply_c1 * __cse_50
            return nothing
        end
end

function cuda_glue_root_pre_b_20!(gx3b, __cse_52, c_conv_apply_c1, wcx_conv_apply_c1)
    @inbounds begin
            gx3b[c_conv_apply_c1, 1] = gx3b[c_conv_apply_c1, 1] + wcx_conv_apply_c1 * __cse_52
            return nothing
        end
end

function cuda_glue_root_pre_b_21!(wcy_conv_apply_c1, __cse_52, c_conv_apply_c1, gy3b)
    @inbounds begin
            gy3b[c_conv_apply_c1, 1] = gy3b[c_conv_apply_c1, 1] + wcy_conv_apply_c1 * __cse_52
            return nothing
        end
end

function cuda_glue_root_pre_b_22!(__cse_56, cstabb, __cse_54)
    @inbounds begin
            cstabb[1] = cstabb[1] + __cse_54 * __cse_56
            return nothing
        end
end

function cuda_glue_root_pre_b_23!(epsvb, __cse_57)
    @inbounds begin
            epsvb[1] = epsvb[1] + __cse_57
            return nothing
        end
end

function cuda_glue_root_pre_b_24!(__oldb_1, __cse_64, n1_conv_apply_c1, uyb, n2_conv_apply_c1, n3_conv_apply_c1)
    @inbounds begin
            __cse_64[1] = 0.3333333333333333__oldb_1
            uyb[n1_conv_apply_c1] = uyb[n1_conv_apply_c1] + __cse_64[1]
            uyb[n2_conv_apply_c1] = uyb[n2_conv_apply_c1] + __cse_64[1]
            uyb[n3_conv_apply_c1] = uyb[n3_conv_apply_c1] + __cse_64[1]
            return nothing
        end
end

function cuda_glue_root_pre_b_25!(__oldb_1, __cse_65, n1_conv_apply_c1, uxb, n2_conv_apply_c1, n3_conv_apply_c1)
    @inbounds begin
            __cse_65[1] = 0.3333333333333333__oldb_1
            uxb[n1_conv_apply_c1] = uxb[n1_conv_apply_c1] + __cse_65[1]
            uxb[n2_conv_apply_c1] = uxb[n2_conv_apply_c1] + __cse_65[1]
            uxb[n3_conv_apply_c1] = uxb[n3_conv_apply_c1] + __cse_65[1]
            return nothing
        end
end

function cuda_glue_root_pre_b_26!(c_conv_apply_c1, __cse_66, __oldb_1, gy3b, n1_conv_apply_c1, uyb, __cse_44)
    @inbounds begin
            gy3b[c_conv_apply_c1, 1] = gy3b[c_conv_apply_c1, 1] + __cse_66 * __oldb_1
            uyb[n1_conv_apply_c1] = uyb[n1_conv_apply_c1] + __cse_44 * __oldb_1
            return nothing
        end
end

function cuda_glue_root_pre_b_27!(c_conv_apply_c1, __oldb_1, gy3b, __cse_67, __cse_39, n2_conv_apply_c1, uyb)
    @inbounds begin
            gy3b[c_conv_apply_c1, 2] = gy3b[c_conv_apply_c1, 2] + __cse_67 * __oldb_1
            uyb[n2_conv_apply_c1] = uyb[n2_conv_apply_c1] + __cse_39 * __oldb_1
            return nothing
        end
end

function cuda_glue_root_pre_b_28!(c_conv_apply_c1, __cse_68, __oldb_1, gy3b, __cse_34, uyb, n3_conv_apply_c1)
    @inbounds begin
            gy3b[c_conv_apply_c1, 3] = gy3b[c_conv_apply_c1, 3] + __cse_68 * __oldb_1
            uyb[n3_conv_apply_c1] = uyb[n3_conv_apply_c1] + __cse_34 * __oldb_1
            return nothing
        end
end

function cuda_glue_root_pre_b_29!(gx3b, c_conv_apply_c1, __cse_66, __oldb_1, n1_conv_apply_c1, __cse_43, uyb, __cse_67, __cse_38, n2_conv_apply_c1, __cse_68, __cse_33, n3_conv_apply_c1)
    @inbounds begin
            gx3b[c_conv_apply_c1, 1] = gx3b[c_conv_apply_c1, 1] + __cse_66 * __oldb_1
            uyb[n1_conv_apply_c1] = uyb[n1_conv_apply_c1] + __cse_43 * __oldb_1
            gx3b[c_conv_apply_c1, 2] = gx3b[c_conv_apply_c1, 2] + __cse_67 * __oldb_1
            uyb[n2_conv_apply_c1] = uyb[n2_conv_apply_c1] + __cse_38 * __oldb_1
            gx3b[c_conv_apply_c1, 3] = gx3b[c_conv_apply_c1, 3] + __cse_68 * __oldb_1
            uyb[n3_conv_apply_c1] = uyb[n3_conv_apply_c1] + __cse_33 * __oldb_1
            return nothing
        end
end

function cuda_glue_root_pre_b_30!(c_conv_apply_c1, __cse_69, __oldb_1, gy3b, n1_conv_apply_c1, uxb, __cse_44)
    @inbounds begin
            gy3b[c_conv_apply_c1, 1] = gy3b[c_conv_apply_c1, 1] + __cse_69 * __oldb_1
            uxb[n1_conv_apply_c1] = uxb[n1_conv_apply_c1] + __cse_44 * __oldb_1
            return nothing
        end
end

function cuda_glue_root_pre_b_31!(__cse_70, c_conv_apply_c1, __oldb_1, gy3b, __cse_39, uxb, n2_conv_apply_c1)
    @inbounds begin
            gy3b[c_conv_apply_c1, 2] = gy3b[c_conv_apply_c1, 2] + __cse_70 * __oldb_1
            uxb[n2_conv_apply_c1] = uxb[n2_conv_apply_c1] + __cse_39 * __oldb_1
            return nothing
        end
end

function cuda_glue_root_pre_b_32!(c_conv_apply_c1, __cse_71, __oldb_1, gy3b, uxb, n3_conv_apply_c1, __cse_34)
    @inbounds begin
            gy3b[c_conv_apply_c1, 3] = gy3b[c_conv_apply_c1, 3] + __cse_71 * __oldb_1
            uxb[n3_conv_apply_c1] = uxb[n3_conv_apply_c1] + __cse_34 * __oldb_1
            return nothing
        end
end

function cuda_glue_root_pre_b_33!(gx3b, c_conv_apply_c1, __cse_69, __oldb_1, n1_conv_apply_c1, uxb, __cse_43, __cse_70, __cse_38, n2_conv_apply_c1, __cse_71, __cse_33, n3_conv_apply_c1)
    @inbounds begin
            gx3b[c_conv_apply_c1, 1] = gx3b[c_conv_apply_c1, 1] + __cse_69 * __oldb_1
            uxb[n1_conv_apply_c1] = uxb[n1_conv_apply_c1] + __cse_43 * __oldb_1
            gx3b[c_conv_apply_c1, 2] = gx3b[c_conv_apply_c1, 2] + __cse_70 * __oldb_1
            uxb[n2_conv_apply_c1] = uxb[n2_conv_apply_c1] + __cse_38 * __oldb_1
            gx3b[c_conv_apply_c1, 3] = gx3b[c_conv_apply_c1, 3] + __cse_71 * __oldb_1
            uxb[n3_conv_apply_c1] = uxb[n3_conv_apply_c1] + __cse_33 * __oldb_1
            return nothing
        end
end

function cuda_glue_root_pre_b_34!(gx3b, n1_conv_apply_c1, c_conv_apply_c1, __oldb_1, wx, wxb, __cse_43, n2_conv_apply_c1, __cse_38, n3_conv_apply_c1, __cse_33, wy, gy3b, __cse_44, wyb, __cse_39, __cse_34)
    @inbounds begin
            gx3b[c_conv_apply_c1, 1] = gx3b[c_conv_apply_c1, 1] + wx[n1_conv_apply_c1] * __oldb_1
            wxb[n1_conv_apply_c1] = wxb[n1_conv_apply_c1] + __cse_43 * __oldb_1
            gx3b[c_conv_apply_c1, 2] = gx3b[c_conv_apply_c1, 2] + wx[n2_conv_apply_c1] * __oldb_1
            wxb[n2_conv_apply_c1] = wxb[n2_conv_apply_c1] + __cse_38 * __oldb_1
            gx3b[c_conv_apply_c1, 3] = gx3b[c_conv_apply_c1, 3] + wx[n3_conv_apply_c1] * __oldb_1
            wxb[n3_conv_apply_c1] = wxb[n3_conv_apply_c1] + __cse_33 * __oldb_1
            gy3b[c_conv_apply_c1, 1] = gy3b[c_conv_apply_c1, 1] + wy[n1_conv_apply_c1] * __oldb_1
            wyb[n1_conv_apply_c1] = wyb[n1_conv_apply_c1] + __cse_44 * __oldb_1
            gy3b[c_conv_apply_c1, 2] = gy3b[c_conv_apply_c1, 2] + wy[n2_conv_apply_c1] * __oldb_1
            wyb[n2_conv_apply_c1] = wyb[n2_conv_apply_c1] + __cse_39 * __oldb_1
            gy3b[c_conv_apply_c1, 3] = gy3b[c_conv_apply_c1, 3] + wy[n3_conv_apply_c1] * __oldb_1
            wyb[n3_conv_apply_c1] = wyb[n3_conv_apply_c1] + __cse_34 * __oldb_1
            return nothing
        end
end

function cuda_glue_root_pre_b_35!(__oldb_1, __cse_72, n1_conv_apply_c1, wyb, n2_conv_apply_c1, n3_conv_apply_c1)
    @inbounds begin
            __cse_72[1] = 0.3333333333333333__oldb_1
            wyb[n1_conv_apply_c1] = wyb[n1_conv_apply_c1] + __cse_72[1]
            wyb[n2_conv_apply_c1] = wyb[n2_conv_apply_c1] + __cse_72[1]
            wyb[n3_conv_apply_c1] = wyb[n3_conv_apply_c1] + __cse_72[1]
            return nothing
        end
end

function cuda_glue_root_pre_b_36!(__oldb_1, __cse_73, n1_conv_apply_c1, wxb, n2_conv_apply_c1, n3_conv_apply_c1)
    @inbounds begin
            __cse_73[1] = 0.3333333333333333__oldb_1
            wxb[n1_conv_apply_c1] = wxb[n1_conv_apply_c1] + __cse_73[1]
            wxb[n2_conv_apply_c1] = wxb[n2_conv_apply_c1] + __cse_73[1]
            wxb[n3_conv_apply_c1] = wxb[n3_conv_apply_c1] + __cse_73[1]
            return nothing
        end
end

function cuda_glue_root_pre_b_37!(area3b, c_conv_apply_c1, __oldb_1)
    @inbounds begin
            area3b[c_conv_apply_c1] = area3b[c_conv_apply_c1] + __oldb_1
            return nothing
        end
end

function cuda_glue_root_pre_b_38!(epsvb, prmb, cstabb, chib, ampb, ex2b, ex1b, bd2b, bd1b, bd0b, dtb, nub)
    @inbounds begin
            __oldb_0 = epsvb[1]
            epsvb[1] = 0.0
            prmb[11] = prmb[11] + __oldb_0
            __oldb_0 = cstabb[1]
            cstabb[1] = 0.0
            prmb[10] = prmb[10] + __oldb_0
            chib[1] = 0.0
            __oldb_0 = ampb[1]
            ampb[1] = 0.0
            prmb[8] = prmb[8] + __oldb_0
            __oldb_0 = ex2b[1]
            ex2b[1] = 0.0
            prmb[7] = prmb[7] + __oldb_0
            __oldb_0 = ex1b[1]
            ex1b[1] = 0.0
            prmb[6] = prmb[6] + __oldb_0
            __oldb_0 = bd2b[1]
            bd2b[1] = 0.0
            prmb[5] = prmb[5] + __oldb_0
            __oldb_0 = bd1b[1]
            bd1b[1] = 0.0
            prmb[4] = prmb[4] + __oldb_0
            bd0b[1] = 0.0
            __oldb_0 = dtb[1]
            dtb[1] = 0.0
            prmb[2] = prmb[2] + __oldb_0
            nub[1] = 0.0
            return nothing
        end
end

function cuda_kernel_root_pre_1!(ex1, ex2, ux, uxo, uy, uyo, wx, wy)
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

function cuda_kernel_root_pre_3!(__inl_conv_apply_1_11, area3, c2v3, cstab, cvx, cvy, epsv, gx3, gy3, ux, uy, wx, wy)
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

function cuda_kernel_root_pre_5!(__inl_grad_apply_2_6, area3, c2v3, gpx, gpy, gx3, gy3, p)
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

function cuda_kernel_root_pre_6!(bd1, bd2, cvx, cvy, dt, fx, fy, gpx, gpy, m3, sx, sy, ux, uxo, uy, uyo)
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

function cuda_kernel_root_pre_7!(__inl_set_at_3_5, amp, lv3, sx, vbx)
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

function cuda_kernel_root_pre_8!(__inl_set_at_4_5, amp, lv3, sy, vby)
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

function initstacks_root_pre_b_cuda()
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
    return (a_conv_apply_c1_stack, wcx_conv_apply_c1_stack, wcy_conv_apply_c1_stack, divw_conv_apply_c1_stack, uxx_conv_apply_c1_stack, uxy_conv_apply_c1_stack, uyx_conv_apply_c1_stack, uyy_conv_apply_c1_stack, ucx_conv_apply_c1_stack, ucy_conv_apply_c1_stack, adx_conv_apply_c1_stack, ady_conv_apply_c1_stack, tau_conv_apply_c1_stack, sx_conv_apply_c1_stack, sy_conv_apply_c1_stack, w_grad_apply_c2_stack, px_grad_apply_c2_stack, py_grad_apply_c2_stack)
end

function root_pre_b_cuda(prm, prmb, c2v3, area3, area3b, gx3, gx3b, gy3, gy3b, m3, m3b, lv3, vbx, vbxb, vby, vbyb, ux, uxb, uy, uyb, p, pb, uxo, uxob, uyo, uyob, fx, fxb, fy, fyb, sx, sxb, sy, syb, wx, wxb, wy, wyb, cvx, cvxb, cvy, cvyb, gpx, gpxb, gpy, gpyb, a_conv_apply_c1_stack, wcx_conv_apply_c1_stack, wcy_conv_apply_c1_stack, divw_conv_apply_c1_stack, uxx_conv_apply_c1_stack, uxy_conv_apply_c1_stack, uyx_conv_apply_c1_stack, uyy_conv_apply_c1_stack, ucx_conv_apply_c1_stack, ucy_conv_apply_c1_stack, adx_conv_apply_c1_stack, ady_conv_apply_c1_stack, tau_conv_apply_c1_stack, sx_conv_apply_c1_stack, sy_conv_apply_c1_stack, w_grad_apply_c2_stack, px_grad_apply_c2_stack, py_grad_apply_c2_stack)
    __cse_64 = CuArray([0.0])
    __cse_65 = CuArray([0.0])
    __cse_72 = CuArray([0.0])
    __cse_73 = CuArray([0.0])
    amp = CuArray([0.0])
    bd0b = CuArray([0.0])
    bd1 = CuArray([0.0])
    bd2 = CuArray([0.0])
    chib = CuArray([0.0])
    cstabb = CuArray([0.0])
    dt = CuArray([0.0])
    epsvb = CuArray([0.0])
    ex1 = CuArray([0.0])
    ex2 = CuArray([0.0])
    nub = CuArray([0.0])
    ampb = CuArray([0.0])
    bd1b = CuArray([0.0])
    bd2b = CuArray([0.0])
    dtb = CuArray([0.0])
    ex1b = CuArray([0.0])
    ex2b = CuArray([0.0])
    nthread_per_block = 256
    begin
        a_conv_apply_c1 = 0.0
        adx_conv_apply_c1 = 0.0
        ady_conv_apply_c1 = 0.0
        cstab = 0.0
        divw_conv_apply_c1 = 0.0
        epsv = 0.0
        px_grad_apply_c2 = 0.0
        py_grad_apply_c2 = 0.0
        sx_conv_apply_c1 = 0.0
        sy_conv_apply_c1 = 0.0
        tau_conv_apply_c1 = 0.0
        tx_conv_apply_c1 = 0.0
        ty_conv_apply_c1 = 0.0
        ucx_conv_apply_c1 = 0.0
        ucy_conv_apply_c1 = 0.0
        uxx_conv_apply_c1 = 0.0
        uxy_conv_apply_c1 = 0.0
        uyx_conv_apply_c1 = 0.0
        uyy_conv_apply_c1 = 0.0
        w_grad_apply_c2 = 0.0
        wcx_conv_apply_c1 = 0.0
        wcy_conv_apply_c1 = 0.0
        a_conv_apply_c1b = 0.0
        adx_conv_apply_c1b = 0.0
        ady_conv_apply_c1b = 0.0
        divw_conv_apply_c1b = 0.0
        px_grad_apply_c2b = 0.0
        py_grad_apply_c2b = 0.0
        sx_conv_apply_c1b = 0.0
        sy_conv_apply_c1b = 0.0
        tau_conv_apply_c1b = 0.0
        tx_conv_apply_c1b = 0.0
        ty_conv_apply_c1b = 0.0
        ucx_conv_apply_c1b = 0.0
        ucy_conv_apply_c1b = 0.0
        uxx_conv_apply_c1b = 0.0
        uxy_conv_apply_c1b = 0.0
        uyx_conv_apply_c1b = 0.0
        uyy_conv_apply_c1b = 0.0
        w_grad_apply_c2b = 0.0
        wcx_conv_apply_c1b = 0.0
        wcy_conv_apply_c1b = 0.0
        @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_1!(amp, bd1, bd2, dt, ex1, ex2, ampb, bd1b, bd2b, cstabb, dtb, epsvb, ex1b, ex2b, prm)
        CUDA.@allowscalar begin
                cstab = prm[10]
                epsv = prm[11]
            end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(14904 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_b_1!(ex1, ex2, ux, uxo, uy, uyo, wx, wy)
    __inl_conv_apply_1_11 = 29056
    __inl_conv_apply_1_12 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_conv_apply_1_12 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_b_2!(__inl_conv_apply_1_12, cvx, cvy)
    for c_conv_apply_c1 = 1:__inl_conv_apply_1_11
        begin
            CUDA.@allowscalar begin
                    n1_conv_apply_c1 = c2v3[c_conv_apply_c1, 1]
                    n2_conv_apply_c1 = c2v3[c_conv_apply_c1, 2]
                    n3_conv_apply_c1 = c2v3[c_conv_apply_c1, 3]
                end
        end
        push!(a_conv_apply_c1_stack, a_conv_apply_c1)
        begin
            CUDA.@allowscalar begin
                    a_conv_apply_c1 = area3[c_conv_apply_c1]
                end
        end
        push!(wcx_conv_apply_c1_stack, wcx_conv_apply_c1)
        begin
            CUDA.@allowscalar begin
                    wcx_conv_apply_c1 = (wx[n1_conv_apply_c1] + wx[n2_conv_apply_c1] + wx[n3_conv_apply_c1]) / 3.0
                end
        end
        push!(wcy_conv_apply_c1_stack, wcy_conv_apply_c1)
        begin
            CUDA.@allowscalar begin
                    wcy_conv_apply_c1 = (wy[n1_conv_apply_c1] + wy[n2_conv_apply_c1] + wy[n3_conv_apply_c1]) / 3.0
                end
        end
        push!(divw_conv_apply_c1_stack, divw_conv_apply_c1)
        begin
            CUDA.@allowscalar begin
                    divw_conv_apply_c1 = gx3[c_conv_apply_c1, 1] * wx[n1_conv_apply_c1] + gx3[c_conv_apply_c1, 2] * wx[n2_conv_apply_c1] + gx3[c_conv_apply_c1, 3] * wx[n3_conv_apply_c1] + gy3[c_conv_apply_c1, 1] * wy[n1_conv_apply_c1] + gy3[c_conv_apply_c1, 2] * wy[n2_conv_apply_c1] + gy3[c_conv_apply_c1, 3] * wy[n3_conv_apply_c1]
                end
        end
        push!(uxx_conv_apply_c1_stack, uxx_conv_apply_c1)
        begin
            CUDA.@allowscalar begin
                    uxx_conv_apply_c1 = gx3[c_conv_apply_c1, 1] * ux[n1_conv_apply_c1] + gx3[c_conv_apply_c1, 2] * ux[n2_conv_apply_c1] + gx3[c_conv_apply_c1, 3] * ux[n3_conv_apply_c1]
                end
        end
        push!(uxy_conv_apply_c1_stack, uxy_conv_apply_c1)
        begin
            CUDA.@allowscalar begin
                    uxy_conv_apply_c1 = gy3[c_conv_apply_c1, 1] * ux[n1_conv_apply_c1] + gy3[c_conv_apply_c1, 2] * ux[n2_conv_apply_c1] + gy3[c_conv_apply_c1, 3] * ux[n3_conv_apply_c1]
                end
        end
        push!(uyx_conv_apply_c1_stack, uyx_conv_apply_c1)
        begin
            CUDA.@allowscalar begin
                    uyx_conv_apply_c1 = gx3[c_conv_apply_c1, 1] * uy[n1_conv_apply_c1] + gx3[c_conv_apply_c1, 2] * uy[n2_conv_apply_c1] + gx3[c_conv_apply_c1, 3] * uy[n3_conv_apply_c1]
                end
        end
        push!(uyy_conv_apply_c1_stack, uyy_conv_apply_c1)
        begin
            CUDA.@allowscalar begin
                    uyy_conv_apply_c1 = gy3[c_conv_apply_c1, 1] * uy[n1_conv_apply_c1] + gy3[c_conv_apply_c1, 2] * uy[n2_conv_apply_c1] + gy3[c_conv_apply_c1, 3] * uy[n3_conv_apply_c1]
                end
        end
        push!(ucx_conv_apply_c1_stack, ucx_conv_apply_c1)
        begin
            CUDA.@allowscalar begin
                    ucx_conv_apply_c1 = (ux[n1_conv_apply_c1] + ux[n2_conv_apply_c1] + ux[n3_conv_apply_c1]) / 3.0
                end
        end
        push!(ucy_conv_apply_c1_stack, ucy_conv_apply_c1)
        begin
            CUDA.@allowscalar begin
                    ucy_conv_apply_c1 = (uy[n1_conv_apply_c1] + uy[n2_conv_apply_c1] + uy[n3_conv_apply_c1]) / 3.0
                end
        end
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
        begin
            sy_conv_apply_c1 = tau_conv_apply_c1 * a_conv_apply_c1 * ady_conv_apply_c1
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_2!(wcy_conv_apply_c1, c_conv_apply_c1, gx3, gy3, wcx_conv_apply_c1, n1_conv_apply_c1, tx_conv_apply_c1, sx_conv_apply_c1, cvx, n2_conv_apply_c1, n3_conv_apply_c1, ty_conv_apply_c1, sy_conv_apply_c1, cvy)
        end
    end
    __inl_grad_apply_2_6 = 29056
    __inl_grad_apply_2_7 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_grad_apply_2_7 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_b_3!(__inl_grad_apply_2_7, gpx, gpy)
    for c_grad_apply_c2 = 1:__inl_grad_apply_2_6
        begin
            CUDA.@allowscalar begin
                    n1_grad_apply_c2 = c2v3[c_grad_apply_c2, 1]
                    n2_grad_apply_c2 = c2v3[c_grad_apply_c2, 2]
                    n3_grad_apply_c2 = c2v3[c_grad_apply_c2, 3]
                end
        end
        push!(w_grad_apply_c2_stack, w_grad_apply_c2)
        begin
            CUDA.@allowscalar begin
                    w_grad_apply_c2 = area3[c_grad_apply_c2] / 3.0
                end
        end
        push!(px_grad_apply_c2_stack, px_grad_apply_c2)
        begin
            CUDA.@allowscalar begin
                    px_grad_apply_c2 = gx3[c_grad_apply_c2, 1] * p[n1_grad_apply_c2] + gx3[c_grad_apply_c2, 2] * p[n2_grad_apply_c2] + gx3[c_grad_apply_c2, 3] * p[n3_grad_apply_c2]
                end
        end
        push!(py_grad_apply_c2_stack, py_grad_apply_c2)
        begin
            __cse_4 = w_grad_apply_c2 * px_grad_apply_c2
            CUDA.@allowscalar begin
                    py_grad_apply_c2 = gy3[c_grad_apply_c2, 1] * p[n1_grad_apply_c2] + gy3[c_grad_apply_c2, 2] * p[n2_grad_apply_c2] + gy3[c_grad_apply_c2, 3] * p[n3_grad_apply_c2]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_3!(gpx, __cse_4, n1_grad_apply_c2, n2_grad_apply_c2, n3_grad_apply_c2)
            begin
                __cse_5 = w_grad_apply_c2 * py_grad_apply_c2
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_4!(gpy, __cse_5, n1_grad_apply_c2, n2_grad_apply_c2, n3_grad_apply_c2)
        end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(14904 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_b_4!(bd1, bd2, cvx, cvy, dt, fx, fy, gpx, gpy, m3, sx, sy, ux, uxo, uy, uyo)
    __inl_set_at_3_5 = 728
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_set_at_3_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_b_5!(__inl_set_at_3_5, amp, lv3, sx, vbx)
    __inl_set_at_4_5 = 728
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_set_at_4_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_b_6!(__inl_set_at_4_5, amp, lv3, sy, vby)
    push!(a_conv_apply_c1_stack, a_conv_apply_c1)
    push!(adx_conv_apply_c1_stack, adx_conv_apply_c1)
    push!(ady_conv_apply_c1_stack, ady_conv_apply_c1)
    push!(divw_conv_apply_c1_stack, divw_conv_apply_c1)
    push!(px_grad_apply_c2_stack, px_grad_apply_c2)
    push!(py_grad_apply_c2_stack, py_grad_apply_c2)
    push!(sx_conv_apply_c1_stack, sx_conv_apply_c1)
    push!(sy_conv_apply_c1_stack, sy_conv_apply_c1)
    push!(tau_conv_apply_c1_stack, tau_conv_apply_c1)
    push!(ucx_conv_apply_c1_stack, ucx_conv_apply_c1)
    push!(ucy_conv_apply_c1_stack, ucy_conv_apply_c1)
    push!(uxx_conv_apply_c1_stack, uxx_conv_apply_c1)
    push!(uxy_conv_apply_c1_stack, uxy_conv_apply_c1)
    push!(uyx_conv_apply_c1_stack, uyx_conv_apply_c1)
    push!(uyy_conv_apply_c1_stack, uyy_conv_apply_c1)
    push!(w_grad_apply_c2_stack, w_grad_apply_c2)
    push!(wcx_conv_apply_c1_stack, wcx_conv_apply_c1)
    push!(wcy_conv_apply_c1_stack, wcy_conv_apply_c1)
    a_conv_apply_c1 = pop!(a_conv_apply_c1_stack)
    adx_conv_apply_c1 = pop!(adx_conv_apply_c1_stack)
    ady_conv_apply_c1 = pop!(ady_conv_apply_c1_stack)
    divw_conv_apply_c1 = pop!(divw_conv_apply_c1_stack)
    px_grad_apply_c2 = pop!(px_grad_apply_c2_stack)
    py_grad_apply_c2 = pop!(py_grad_apply_c2_stack)
    sx_conv_apply_c1 = pop!(sx_conv_apply_c1_stack)
    sy_conv_apply_c1 = pop!(sy_conv_apply_c1_stack)
    tau_conv_apply_c1 = pop!(tau_conv_apply_c1_stack)
    ucx_conv_apply_c1 = pop!(ucx_conv_apply_c1_stack)
    ucy_conv_apply_c1 = pop!(ucy_conv_apply_c1_stack)
    uxx_conv_apply_c1 = pop!(uxx_conv_apply_c1_stack)
    uxy_conv_apply_c1 = pop!(uxy_conv_apply_c1_stack)
    uyx_conv_apply_c1 = pop!(uyx_conv_apply_c1_stack)
    uyy_conv_apply_c1 = pop!(uyy_conv_apply_c1_stack)
    w_grad_apply_c2 = pop!(w_grad_apply_c2_stack)
    wcx_conv_apply_c1 = pop!(wcx_conv_apply_c1_stack)
    wcy_conv_apply_c1 = pop!(wcy_conv_apply_c1_stack)
    __inl_conv_apply_1_11 = 29056
    __inl_conv_apply_1_12 = 14904
    __inl_grad_apply_2_6 = 29056
    __inl_grad_apply_2_7 = 14904
    __inl_set_at_3_5 = 728
    __inl_set_at_4_5 = 728
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_set_at_4_5, -1) + 1, nthread_per_block)) cuda_kernel_root_pre_b_7!(__inl_set_at_4_5, amp, ampb, lv3, syb, vby, vbyb)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_set_at_3_5, -1) + 1, nthread_per_block)) cuda_kernel_root_pre_b_8!(__inl_set_at_3_5, amp, ampb, lv3, sxb, vbx, vbxb)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - 14904, -1) + 1, nthread_per_block)) cuda_kernel_root_pre_b_9!(bd1, bd1b, bd2, bd2b, cvxb, cvyb, dt, dtb, fxb, fyb, gpxb, gpyb, m3, m3b, sxb, syb, ux, uxb, uxo, uxob, uy, uyb, uyo, uyob)
    for c_grad_apply_c2 = __inl_grad_apply_2_6:-1:1
        begin
            CUDA.@allowscalar begin
                    n1_grad_apply_c2 = c2v3[c_grad_apply_c2, 1]
                    n2_grad_apply_c2 = c2v3[c_grad_apply_c2, 2]
                    n3_grad_apply_c2 = c2v3[c_grad_apply_c2, 3]
                    __cse_23 = gpyb[n3_grad_apply_c2]
                    w_grad_apply_c2b = w_grad_apply_c2b + py_grad_apply_c2 * __cse_23
                    py_grad_apply_c2b = py_grad_apply_c2b + w_grad_apply_c2 * __cse_23
                    __cse_24 = gpyb[n2_grad_apply_c2]
                    w_grad_apply_c2b = w_grad_apply_c2b + py_grad_apply_c2 * __cse_24
                    py_grad_apply_c2b = py_grad_apply_c2b + w_grad_apply_c2 * __cse_24
                    __cse_25 = gpyb[n1_grad_apply_c2]
                    w_grad_apply_c2b = w_grad_apply_c2b + py_grad_apply_c2 * __cse_25
                    py_grad_apply_c2b = py_grad_apply_c2b + w_grad_apply_c2 * __cse_25
                    __cse_26 = gpxb[n3_grad_apply_c2]
                    w_grad_apply_c2b = w_grad_apply_c2b + px_grad_apply_c2 * __cse_26
                    px_grad_apply_c2b = px_grad_apply_c2b + w_grad_apply_c2 * __cse_26
                    __cse_27 = gpxb[n2_grad_apply_c2]
                    w_grad_apply_c2b = w_grad_apply_c2b + px_grad_apply_c2 * __cse_27
                    px_grad_apply_c2b = px_grad_apply_c2b + w_grad_apply_c2 * __cse_27
                    __cse_28 = gpxb[n1_grad_apply_c2]
                    w_grad_apply_c2b = w_grad_apply_c2b + px_grad_apply_c2 * __cse_28
                    px_grad_apply_c2b = px_grad_apply_c2b + w_grad_apply_c2 * __cse_28
                    py_grad_apply_c2 = pop!(py_grad_apply_c2_stack)
                    __oldb_1 = py_grad_apply_c2b
                    py_grad_apply_c2b = 0.0
                    __cse_29 = p[n1_grad_apply_c2]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_5!(__oldb_1, __cse_29, gy3b, c_grad_apply_c2, gy3, pb, n1_grad_apply_c2)
            CUDA.@allowscalar begin
                    __cse_30 = p[n2_grad_apply_c2]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_6!(__cse_30, __oldb_1, gy3b, c_grad_apply_c2, gy3, pb, n2_grad_apply_c2)
            CUDA.@allowscalar begin
                    __cse_31 = p[n3_grad_apply_c2]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_7!(__oldb_1, gy3b, __cse_31, c_grad_apply_c2, gy3, pb, n3_grad_apply_c2)
            begin
                px_grad_apply_c2 = pop!(px_grad_apply_c2_stack)
                __oldb_1 = px_grad_apply_c2b
                px_grad_apply_c2b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_8!(gx3b, __oldb_1, __cse_29, c_grad_apply_c2, gx3, pb, n1_grad_apply_c2, __cse_30, n2_grad_apply_c2, __cse_31, n3_grad_apply_c2)
            begin
                w_grad_apply_c2 = pop!(w_grad_apply_c2_stack)
                __oldb_1 = w_grad_apply_c2b
                w_grad_apply_c2b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_9!(area3b, __oldb_1, c_grad_apply_c2)
        end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_grad_apply_2_7, -1) + 1, nthread_per_block)) cuda_kernel_root_pre_b_10!(__inl_grad_apply_2_7, gpxb, gpyb)
    for c_conv_apply_c1 = __inl_conv_apply_1_11:-1:1
        begin
            __cse_53 = tau_conv_apply_c1 * a_conv_apply_c1
            __cse_54 = sqrt(2.0a_conv_apply_c1)
            __cse_55 = sqrt(wcx_conv_apply_c1 * wcx_conv_apply_c1 + wcy_conv_apply_c1 * wcy_conv_apply_c1 + epsv)
            __cse_60 = a_conv_apply_c1 / 3.0
            __cse_62 = 0.5divw_conv_apply_c1
            CUDA.@allowscalar begin
                    n1_conv_apply_c1 = c2v3[c_conv_apply_c1, 1]
                    n2_conv_apply_c1 = c2v3[c_conv_apply_c1, 2]
                    n3_conv_apply_c1 = c2v3[c_conv_apply_c1, 3]
                    __cse_32 = cvyb[n3_conv_apply_c1]
                    ty_conv_apply_c1b = ty_conv_apply_c1b + __cse_32
                    __cse_33 = gx3[c_conv_apply_c1, 3]
                    __cse_34 = gy3[c_conv_apply_c1, 3]
                    __cse_35 = wcx_conv_apply_c1 * __cse_33 + wcy_conv_apply_c1 * __cse_34
                    sy_conv_apply_c1b = sy_conv_apply_c1b + __cse_35 * __cse_32
                    __cse_36 = sy_conv_apply_c1 * __cse_32
                    wcx_conv_apply_c1b = wcx_conv_apply_c1b + __cse_33 * __cse_36
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_10!(__cse_36, gx3b, c_conv_apply_c1, wcx_conv_apply_c1)
            begin
                wcy_conv_apply_c1b = wcy_conv_apply_c1b + __cse_34 * __cse_36
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_11!(__cse_36, wcy_conv_apply_c1, c_conv_apply_c1, gy3b)
            CUDA.@allowscalar begin
                    __cse_37 = cvyb[n2_conv_apply_c1]
                    ty_conv_apply_c1b = ty_conv_apply_c1b + __cse_37
                    __cse_38 = gx3[c_conv_apply_c1, 2]
                    __cse_39 = gy3[c_conv_apply_c1, 2]
                    __cse_40 = wcx_conv_apply_c1 * __cse_38 + wcy_conv_apply_c1 * __cse_39
                    sy_conv_apply_c1b = sy_conv_apply_c1b + __cse_40 * __cse_37
                    __cse_41 = sy_conv_apply_c1 * __cse_37
                    wcx_conv_apply_c1b = wcx_conv_apply_c1b + __cse_38 * __cse_41
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_12!(gx3b, c_conv_apply_c1, __cse_41, wcx_conv_apply_c1)
            begin
                wcy_conv_apply_c1b = wcy_conv_apply_c1b + __cse_39 * __cse_41
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_13!(wcy_conv_apply_c1, c_conv_apply_c1, __cse_41, gy3b)
            CUDA.@allowscalar begin
                    __cse_42 = cvyb[n1_conv_apply_c1]
                    ty_conv_apply_c1b = ty_conv_apply_c1b + __cse_42
                    __cse_43 = gx3[c_conv_apply_c1, 1]
                    __cse_44 = gy3[c_conv_apply_c1, 1]
                    __cse_45 = wcx_conv_apply_c1 * __cse_43 + wcy_conv_apply_c1 * __cse_44
                    sy_conv_apply_c1b = sy_conv_apply_c1b + __cse_45 * __cse_42
                    __cse_46 = sy_conv_apply_c1 * __cse_42
                    wcx_conv_apply_c1b = wcx_conv_apply_c1b + __cse_43 * __cse_46
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_14!(__cse_46, gx3b, c_conv_apply_c1, wcx_conv_apply_c1)
            begin
                wcy_conv_apply_c1b = wcy_conv_apply_c1b + __cse_44 * __cse_46
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_15!(__cse_46, wcy_conv_apply_c1, c_conv_apply_c1, gy3b)
            CUDA.@allowscalar begin
                    __cse_47 = cvxb[n3_conv_apply_c1]
                    tx_conv_apply_c1b = tx_conv_apply_c1b + __cse_47
                    sx_conv_apply_c1b = sx_conv_apply_c1b + __cse_35 * __cse_47
                    __cse_48 = sx_conv_apply_c1 * __cse_47
                    wcx_conv_apply_c1b = wcx_conv_apply_c1b + __cse_33 * __cse_48
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_16!(gx3b, c_conv_apply_c1, __cse_48, wcx_conv_apply_c1)
            begin
                wcy_conv_apply_c1b = wcy_conv_apply_c1b + __cse_34 * __cse_48
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_17!(wcy_conv_apply_c1, c_conv_apply_c1, gy3b, __cse_48)
            CUDA.@allowscalar begin
                    __cse_49 = cvxb[n2_conv_apply_c1]
                    tx_conv_apply_c1b = tx_conv_apply_c1b + __cse_49
                    sx_conv_apply_c1b = sx_conv_apply_c1b + __cse_40 * __cse_49
                    __cse_50 = sx_conv_apply_c1 * __cse_49
                    wcx_conv_apply_c1b = wcx_conv_apply_c1b + __cse_38 * __cse_50
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_18!(__cse_50, gx3b, c_conv_apply_c1, wcx_conv_apply_c1)
            begin
                wcy_conv_apply_c1b = wcy_conv_apply_c1b + __cse_39 * __cse_50
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_19!(__cse_50, wcy_conv_apply_c1, c_conv_apply_c1, gy3b)
            CUDA.@allowscalar begin
                    __cse_51 = cvxb[n1_conv_apply_c1]
                    tx_conv_apply_c1b = tx_conv_apply_c1b + __cse_51
                    sx_conv_apply_c1b = sx_conv_apply_c1b + __cse_45 * __cse_51
                    __cse_52 = sx_conv_apply_c1 * __cse_51
                    wcx_conv_apply_c1b = wcx_conv_apply_c1b + __cse_43 * __cse_52
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_20!(gx3b, __cse_52, c_conv_apply_c1, wcx_conv_apply_c1)
            begin
                wcy_conv_apply_c1b = wcy_conv_apply_c1b + __cse_44 * __cse_52
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_21!(wcy_conv_apply_c1, __cse_52, c_conv_apply_c1, gy3b)
            begin
                sy_conv_apply_c1 = pop!(sy_conv_apply_c1_stack)
                __oldb_1 = sy_conv_apply_c1b
                sy_conv_apply_c1b = 0.0
                tau_conv_apply_c1b = tau_conv_apply_c1b + (a_conv_apply_c1 * ady_conv_apply_c1) * __oldb_1
                a_conv_apply_c1b = a_conv_apply_c1b + (tau_conv_apply_c1 * ady_conv_apply_c1) * __oldb_1
                ady_conv_apply_c1b = ady_conv_apply_c1b + __cse_53 * __oldb_1
                sx_conv_apply_c1 = pop!(sx_conv_apply_c1_stack)
                __oldb_1 = sx_conv_apply_c1b
                sx_conv_apply_c1b = 0.0
                tau_conv_apply_c1b = tau_conv_apply_c1b + (a_conv_apply_c1 * adx_conv_apply_c1) * __oldb_1
                a_conv_apply_c1b = a_conv_apply_c1b + (tau_conv_apply_c1 * adx_conv_apply_c1) * __oldb_1
                adx_conv_apply_c1b = adx_conv_apply_c1b + __cse_53 * __oldb_1
                tau_conv_apply_c1 = pop!(tau_conv_apply_c1_stack)
                __oldb_1 = tau_conv_apply_c1b
                tau_conv_apply_c1b = 0.0
                __cse_56 = (1.0 / __cse_55) * __oldb_1
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_22!(__cse_56, cstabb, __cse_54)
            begin
                a_conv_apply_c1b = a_conv_apply_c1b + 2.0 * ((1.0 / (2.0__cse_54)) * (cstab * __cse_56))
                __cse_57 = (1.0 / (2.0__cse_55)) * (-((cstab * __cse_54) / __cse_55 ^ 2) * __oldb_1)
                __cse_58 = wcx_conv_apply_c1 * __cse_57
                wcx_conv_apply_c1b = wcx_conv_apply_c1b + __cse_58
                wcx_conv_apply_c1b = wcx_conv_apply_c1b + __cse_58
                __cse_59 = wcy_conv_apply_c1 * __cse_57
                wcy_conv_apply_c1b = wcy_conv_apply_c1b + __cse_59
                wcy_conv_apply_c1b = wcy_conv_apply_c1b + __cse_59
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_23!(epsvb, __cse_57)
            begin
                __oldb_0 = ty_conv_apply_c1b
                ty_conv_apply_c1b = 0.0
                a_conv_apply_c1b = a_conv_apply_c1b + 0.3333333333333333 * ((ady_conv_apply_c1 + 0.5 * divw_conv_apply_c1 * ucy_conv_apply_c1) * __oldb_0)
                __cse_61 = __cse_60 * __oldb_0
                ady_conv_apply_c1b = ady_conv_apply_c1b + __cse_61
                divw_conv_apply_c1b = divw_conv_apply_c1b + (0.5ucy_conv_apply_c1) * __cse_61
                ucy_conv_apply_c1b = ucy_conv_apply_c1b + __cse_62 * __cse_61
                __oldb_0 = tx_conv_apply_c1b
                tx_conv_apply_c1b = 0.0
                a_conv_apply_c1b = a_conv_apply_c1b + 0.3333333333333333 * ((adx_conv_apply_c1 + 0.5 * divw_conv_apply_c1 * ucx_conv_apply_c1) * __oldb_0)
                __cse_63 = __cse_60 * __oldb_0
                adx_conv_apply_c1b = adx_conv_apply_c1b + __cse_63
                divw_conv_apply_c1b = divw_conv_apply_c1b + (0.5ucx_conv_apply_c1) * __cse_63
                ucx_conv_apply_c1b = ucx_conv_apply_c1b + __cse_62 * __cse_63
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
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_24!(__oldb_1, __cse_64, n1_conv_apply_c1, uyb, n2_conv_apply_c1, n3_conv_apply_c1)
            begin
                ucx_conv_apply_c1 = pop!(ucx_conv_apply_c1_stack)
                __oldb_1 = ucx_conv_apply_c1b
                ucx_conv_apply_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_25!(__oldb_1, __cse_65, n1_conv_apply_c1, uxb, n2_conv_apply_c1, n3_conv_apply_c1)
            CUDA.@allowscalar begin
                    uyy_conv_apply_c1 = pop!(uyy_conv_apply_c1_stack)
                    __oldb_1 = uyy_conv_apply_c1b
                    uyy_conv_apply_c1b = 0.0
                    __cse_66 = uy[n1_conv_apply_c1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_26!(c_conv_apply_c1, __cse_66, __oldb_1, gy3b, n1_conv_apply_c1, uyb, __cse_44)
            CUDA.@allowscalar begin
                    __cse_67 = uy[n2_conv_apply_c1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_27!(c_conv_apply_c1, __oldb_1, gy3b, __cse_67, __cse_39, n2_conv_apply_c1, uyb)
            CUDA.@allowscalar begin
                    __cse_68 = uy[n3_conv_apply_c1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_28!(c_conv_apply_c1, __cse_68, __oldb_1, gy3b, __cse_34, uyb, n3_conv_apply_c1)
            begin
                uyx_conv_apply_c1 = pop!(uyx_conv_apply_c1_stack)
                __oldb_1 = uyx_conv_apply_c1b
                uyx_conv_apply_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_29!(gx3b, c_conv_apply_c1, __cse_66, __oldb_1, n1_conv_apply_c1, __cse_43, uyb, __cse_67, __cse_38, n2_conv_apply_c1, __cse_68, __cse_33, n3_conv_apply_c1)
            CUDA.@allowscalar begin
                    uxy_conv_apply_c1 = pop!(uxy_conv_apply_c1_stack)
                    __oldb_1 = uxy_conv_apply_c1b
                    uxy_conv_apply_c1b = 0.0
                    __cse_69 = ux[n1_conv_apply_c1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_30!(c_conv_apply_c1, __cse_69, __oldb_1, gy3b, n1_conv_apply_c1, uxb, __cse_44)
            CUDA.@allowscalar begin
                    __cse_70 = ux[n2_conv_apply_c1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_31!(__cse_70, c_conv_apply_c1, __oldb_1, gy3b, __cse_39, uxb, n2_conv_apply_c1)
            CUDA.@allowscalar begin
                    __cse_71 = ux[n3_conv_apply_c1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_32!(c_conv_apply_c1, __cse_71, __oldb_1, gy3b, uxb, n3_conv_apply_c1, __cse_34)
            begin
                uxx_conv_apply_c1 = pop!(uxx_conv_apply_c1_stack)
                __oldb_1 = uxx_conv_apply_c1b
                uxx_conv_apply_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_33!(gx3b, c_conv_apply_c1, __cse_69, __oldb_1, n1_conv_apply_c1, uxb, __cse_43, __cse_70, __cse_38, n2_conv_apply_c1, __cse_71, __cse_33, n3_conv_apply_c1)
            begin
                divw_conv_apply_c1 = pop!(divw_conv_apply_c1_stack)
                __oldb_1 = divw_conv_apply_c1b
                divw_conv_apply_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_34!(gx3b, n1_conv_apply_c1, c_conv_apply_c1, __oldb_1, wx, wxb, __cse_43, n2_conv_apply_c1, __cse_38, n3_conv_apply_c1, __cse_33, wy, gy3b, __cse_44, wyb, __cse_39, __cse_34)
            begin
                wcy_conv_apply_c1 = pop!(wcy_conv_apply_c1_stack)
                __oldb_1 = wcy_conv_apply_c1b
                wcy_conv_apply_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_35!(__oldb_1, __cse_72, n1_conv_apply_c1, wyb, n2_conv_apply_c1, n3_conv_apply_c1)
            begin
                wcx_conv_apply_c1 = pop!(wcx_conv_apply_c1_stack)
                __oldb_1 = wcx_conv_apply_c1b
                wcx_conv_apply_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_36!(__oldb_1, __cse_73, n1_conv_apply_c1, wxb, n2_conv_apply_c1, n3_conv_apply_c1)
            begin
                a_conv_apply_c1 = pop!(a_conv_apply_c1_stack)
                __oldb_1 = a_conv_apply_c1b
                a_conv_apply_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_37!(area3b, c_conv_apply_c1, __oldb_1)
        end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_conv_apply_1_12, -1) + 1, nthread_per_block)) cuda_kernel_root_pre_b_11!(__inl_conv_apply_1_12, cvxb, cvyb)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - 14904, -1) + 1, nthread_per_block)) cuda_kernel_root_pre_b_12!(ex1, ex1b, ex2, ex2b, ux, uxb, uxo, uxob, uy, uyb, uyo, uyob, wxb, wyb)
    begin
        @cuda threads = 1 blocks = 1 cuda_glue_root_pre_b_38!(epsvb, prmb, cstabb, chib, ampb, ex2b, ex1b, bd2b, bd1b, bd0b, dtb, nub)
    end
    return nothing
end

function root_pre_cuda(prm, c2v3, area3, gx3, gy3, m3, lv3, vbx, vby, ux, uy, p, uxo, uyo, fx, fy, sx, sy, wx, wy, cvx, cvy, gpx, gpy)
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
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(14904 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_1!(ex1, ex2, ux, uxo, uy, uyo, wx, wy)
    __inl_conv_apply_1_11 = 29056
    __inl_conv_apply_1_12 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_conv_apply_1_12 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_2!(__inl_conv_apply_1_12, cvx, cvy)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_conv_apply_1_11 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_3!(__inl_conv_apply_1_11, area3, c2v3, cstab, cvx, cvy, epsv, gx3, gy3, ux, uy, wx, wy)
    __inl_grad_apply_2_6 = 29056
    __inl_grad_apply_2_7 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_grad_apply_2_7 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_4!(__inl_grad_apply_2_7, gpx, gpy)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_grad_apply_2_6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_5!(__inl_grad_apply_2_6, area3, c2v3, gpx, gpy, gx3, gy3, p)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(14904 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_6!(bd1, bd2, cvx, cvy, dt, fx, fy, gpx, gpy, m3, sx, sy, ux, uxo, uy, uyo)
    __inl_set_at_3_5 = 728
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_set_at_3_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_7!(__inl_set_at_3_5, amp, lv3, sx, vbx)
    __inl_set_at_4_5 = 728
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_set_at_4_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_pre_8!(__inl_set_at_4_5, amp, lv3, sy, vby)
    return nothing
end
