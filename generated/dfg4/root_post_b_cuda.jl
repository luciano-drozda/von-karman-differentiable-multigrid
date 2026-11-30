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

function cuda_kernel_root_post_b_1!(__inl_grad_apply_1_7, qx, qy)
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

function cuda_kernel_root_post_b_2!(bd0, chi, dt, dv, m3, nu, p, phi, pn, qx, qy, sx, sy, unx, uny)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(14904 - 1, 1) + 1
                return nothing
            end
            i4 = 1 + (__tid - 1)
            __cse_2 = dt[1] / bd0[1]
            __cse_3 = m3[i4]
            unx[i4] = sx[i4] - (__cse_2 * qx[i4]) / __cse_3
            uny[i4] = sy[i4] - (__cse_2 * qy[i4]) / __cse_3
            pn[i4] = (p[i4] + phi[i4]) - (chi[1] * nu[1] * dv[i4]) / __cse_3
            return nothing
        end
end

function cuda_kernel_root_post_b_3!(__inl_set_at_2_5, amp, lv3, unx, vbx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_set_at_2_5 - 1, 1) + 1
                return nothing
            end
            k_set_at_c2 = 1 + (__tid - 1)
            v_set_at_c2 = lv3[k_set_at_c2]
            unx[v_set_at_c2] = amp[1] * vbx[k_set_at_c2]
            return nothing
        end
end

function cuda_kernel_root_post_b_4!(__inl_set_at_3_5, amp, lv3, uny, vby)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_set_at_3_5 - 1, 1) + 1
                return nothing
            end
            k_set_at_c3 = 1 + (__tid - 1)
            v_set_at_c3 = lv3[k_set_at_c3]
            uny[v_set_at_c3] = amp[1] * vby[k_set_at_c3]
            return nothing
        end
end

function cuda_kernel_root_post_b_5!(__inl_set_at_3_5, amp, ampb, lv3, unyb, vby, vbyb)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_set_at_3_5, -1) + 1
                return nothing
            end
            k_set_at_c3 = __inl_set_at_3_5 + (__tid - 1) * -1
            v_set_at_c3 = lv3[k_set_at_c3]
            __oldb_0 = unyb[v_set_at_c3]
            unyb[v_set_at_c3] = 0.0
            __stade_wa_add!(ampb, 1, vby[k_set_at_c3] * __oldb_0)
            vbyb[k_set_at_c3] = vbyb[k_set_at_c3] + amp[1] * __oldb_0
            return nothing
        end
end

function cuda_kernel_root_post_b_6!(__inl_set_at_2_5, amp, ampb, lv3, unxb, vbx, vbxb)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_set_at_2_5, -1) + 1
                return nothing
            end
            k_set_at_c2 = __inl_set_at_2_5 + (__tid - 1) * -1
            v_set_at_c2 = lv3[k_set_at_c2]
            __oldb_0 = unxb[v_set_at_c2]
            unxb[v_set_at_c2] = 0.0
            __stade_wa_add!(ampb, 1, vbx[k_set_at_c2] * __oldb_0)
            vbxb[k_set_at_c2] = vbxb[k_set_at_c2] + amp[1] * __oldb_0
            return nothing
        end
end

function cuda_kernel_root_post_b_7!(bd0, bd0b, chi, chib, dt, dtb, dv, dvb, m3, m3b, nu, nub, pb, phib, pnb, qx, qxb, qy, qyb, sxb, syb, unxb, unyb)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - 14904, -1) + 1
                return nothing
            end
            i4 = 14904 + (__tid - 1) * -1
            __oldb_0 = pnb[i4]
            pnb[i4] = 0.0
            pb[i4] = pb[i4] + __oldb_0
            phib[i4] = phib[i4] + __oldb_0
            __cse_4 = dv[i4]
            __cse_5 = m3[i4]
            __cse_6 = 1.0 / __cse_5
            __cse_7 = -__oldb_0
            __cse_8 = __cse_6 * __cse_7
            __stade_wa_add!(chib, 1, (nu[1] * __cse_4) * __cse_8)
            __stade_wa_add!(nub, 1, (chi[1] * __cse_4) * __cse_8)
            dvb[i4] = dvb[i4] + (chi[1] * nu[1]) * __cse_8
            __cse_9 = __cse_5 ^ 2
            m3b[i4] = m3b[i4] + -((chi[1] * nu[1] * __cse_4) / __cse_9) * __cse_7
            __oldb_0 = unyb[i4]
            unyb[i4] = 0.0
            syb[i4] = syb[i4] + __oldb_0
            __cse_10 = 1.0 / bd0[1]
            __cse_11 = qy[i4]
            __cse_12 = -__oldb_0
            __cse_13 = __cse_6 * __cse_12
            __cse_14 = __cse_11 * __cse_13
            __stade_wa_add!(dtb, 1, __cse_10 * __cse_14)
            __cse_15 = -(dt[1] / bd0[1] ^ 2)
            __stade_wa_add!(bd0b, 1, __cse_15 * __cse_14)
            __cse_16 = dt[1] / bd0[1]
            qyb[i4] = qyb[i4] + __cse_16 * __cse_13
            m3b[i4] = m3b[i4] + -((__cse_16 * __cse_11) / __cse_9) * __cse_12
            __oldb_0 = unxb[i4]
            unxb[i4] = 0.0
            sxb[i4] = sxb[i4] + __oldb_0
            __cse_17 = qx[i4]
            __cse_18 = -__oldb_0
            __cse_19 = __cse_6 * __cse_18
            __cse_20 = __cse_17 * __cse_19
            __stade_wa_add!(dtb, 1, __cse_10 * __cse_20)
            __stade_wa_add!(bd0b, 1, __cse_15 * __cse_20)
            qxb[i4] = qxb[i4] + __cse_16 * __cse_19
            m3b[i4] = m3b[i4] + -((__cse_16 * __cse_17) / __cse_9) * __cse_18
            return nothing
        end
end

function cuda_kernel_root_post_b_8!(__inl_grad_apply_1_7, qxb, qyb)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_grad_apply_1_7, -1) + 1
                return nothing
            end
            i_grad_apply_c1 = __inl_grad_apply_1_7 + (__tid - 1) * -1
            qyb[i_grad_apply_c1] = 0.0
            qxb[i_grad_apply_c1] = 0.0
            return nothing
        end
end

function cuda_glue_root_post_b_1!(amp, bd0, chi, dt, nu, ampb, bd0b, chib, dtb, nub, prm)
    @inbounds begin
            amp[1] = 0.0
            bd0[1] = 0.0
            chi[1] = 0.0
            dt[1] = 0.0
            nu[1] = 0.0
            ampb[1] = 0.0
            bd0b[1] = 0.0
            chib[1] = 0.0
            dtb[1] = 0.0
            nub[1] = 0.0
            nu[1] = prm[1]
            dt[1] = prm[2]
            bd0[1] = prm[3]
            amp[1] = prm[8]
            chi[1] = prm[9]
            return nothing
        end
end

function cuda_glue_root_post_b_2!(__cse_0, n1_grad_apply_c1, qx, n2_grad_apply_c1, n3_grad_apply_c1)
    @inbounds begin
            qx[n1_grad_apply_c1] = qx[n1_grad_apply_c1] + __cse_0
            qx[n2_grad_apply_c1] = qx[n2_grad_apply_c1] + __cse_0
            qx[n3_grad_apply_c1] = qx[n3_grad_apply_c1] + __cse_0
            return nothing
        end
end

function cuda_glue_root_post_b_3!(n1_grad_apply_c1, qy, __cse_1, n2_grad_apply_c1, n3_grad_apply_c1)
    @inbounds begin
            qy[n1_grad_apply_c1] = qy[n1_grad_apply_c1] + __cse_1
            qy[n2_grad_apply_c1] = qy[n2_grad_apply_c1] + __cse_1
            qy[n3_grad_apply_c1] = qy[n3_grad_apply_c1] + __cse_1
            return nothing
        end
end

function cuda_glue_root_post_b_4!(c_grad_apply_c1, __cse_27, __oldb_1, gy3b, n1_grad_apply_c1, gy3, phib)
    @inbounds begin
            gy3b[c_grad_apply_c1, 1] = gy3b[c_grad_apply_c1, 1] + __cse_27 * __oldb_1
            phib[n1_grad_apply_c1] = phib[n1_grad_apply_c1] + gy3[c_grad_apply_c1, 1] * __oldb_1
            return nothing
        end
end

function cuda_glue_root_post_b_5!(c_grad_apply_c1, __oldb_1, __cse_28, gy3b, n2_grad_apply_c1, gy3, phib)
    @inbounds begin
            gy3b[c_grad_apply_c1, 2] = gy3b[c_grad_apply_c1, 2] + __cse_28 * __oldb_1
            phib[n2_grad_apply_c1] = phib[n2_grad_apply_c1] + gy3[c_grad_apply_c1, 2] * __oldb_1
            return nothing
        end
end

function cuda_glue_root_post_b_6!(c_grad_apply_c1, __oldb_1, __cse_29, gy3b, gy3, n3_grad_apply_c1, phib)
    @inbounds begin
            gy3b[c_grad_apply_c1, 3] = gy3b[c_grad_apply_c1, 3] + __cse_29 * __oldb_1
            phib[n3_grad_apply_c1] = phib[n3_grad_apply_c1] + gy3[c_grad_apply_c1, 3] * __oldb_1
            return nothing
        end
end

function cuda_glue_root_post_b_7!(gx3b, c_grad_apply_c1, __cse_27, __oldb_1, n1_grad_apply_c1, gx3, phib, __cse_28, n2_grad_apply_c1, __cse_29, n3_grad_apply_c1)
    @inbounds begin
            gx3b[c_grad_apply_c1, 1] = gx3b[c_grad_apply_c1, 1] + __cse_27 * __oldb_1
            phib[n1_grad_apply_c1] = phib[n1_grad_apply_c1] + gx3[c_grad_apply_c1, 1] * __oldb_1
            gx3b[c_grad_apply_c1, 2] = gx3b[c_grad_apply_c1, 2] + __cse_28 * __oldb_1
            phib[n2_grad_apply_c1] = phib[n2_grad_apply_c1] + gx3[c_grad_apply_c1, 2] * __oldb_1
            gx3b[c_grad_apply_c1, 3] = gx3b[c_grad_apply_c1, 3] + __cse_29 * __oldb_1
            phib[n3_grad_apply_c1] = phib[n3_grad_apply_c1] + gx3[c_grad_apply_c1, 3] * __oldb_1
            return nothing
        end
end

function cuda_glue_root_post_b_8!(area3b, c_grad_apply_c1, __oldb_1)
    @inbounds begin
            area3b[c_grad_apply_c1] = area3b[c_grad_apply_c1] + 0.3333333333333333__oldb_1
            return nothing
        end
end

function cuda_glue_root_post_b_9!(epsvb, cstabb, chib, prmb, ampb, ex2b, ex1b, bd2b, bd1b, bd0b, dtb, nub)
    @inbounds begin
            epsvb[1] = 0.0
            cstabb[1] = 0.0
            __oldb_0 = chib[1]
            chib[1] = 0.0
            prmb[9] = prmb[9] + __oldb_0
            __oldb_0 = ampb[1]
            ampb[1] = 0.0
            prmb[8] = prmb[8] + __oldb_0
            ex2b[1] = 0.0
            ex1b[1] = 0.0
            bd2b[1] = 0.0
            bd1b[1] = 0.0
            __oldb_0 = bd0b[1]
            bd0b[1] = 0.0
            prmb[3] = prmb[3] + __oldb_0
            __oldb_0 = dtb[1]
            dtb[1] = 0.0
            prmb[2] = prmb[2] + __oldb_0
            __oldb_0 = nub[1]
            nub[1] = 0.0
            prmb[1] = prmb[1] + __oldb_0
            return nothing
        end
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

function cuda_kernel_root_post_2!(__inl_grad_apply_1_6, area3, c2v3, gx3, gy3, phi, qx, qy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_grad_apply_1_6 - 1, 1) + 1
                return nothing
            end
            c_grad_apply_c1 = 1 + (__tid - 1)
            n1_grad_apply_c1 = c2v3[c_grad_apply_c1, 1]
            n2_grad_apply_c1 = c2v3[c_grad_apply_c1, 2]
            n3_grad_apply_c1 = c2v3[c_grad_apply_c1, 3]
            w_grad_apply_c1 = area3[c_grad_apply_c1] / 3.0
            px_grad_apply_c1 = gx3[c_grad_apply_c1, 1] * phi[n1_grad_apply_c1] + gx3[c_grad_apply_c1, 2] * phi[n2_grad_apply_c1] + gx3[c_grad_apply_c1, 3] * phi[n3_grad_apply_c1]
            py_grad_apply_c1 = gy3[c_grad_apply_c1, 1] * phi[n1_grad_apply_c1] + gy3[c_grad_apply_c1, 2] * phi[n2_grad_apply_c1] + gy3[c_grad_apply_c1, 3] * phi[n3_grad_apply_c1]
            __stade_wa_add!(qx, n1_grad_apply_c1, w_grad_apply_c1 * px_grad_apply_c1)
            __stade_wa_add!(qx, n2_grad_apply_c1, w_grad_apply_c1 * px_grad_apply_c1)
            __stade_wa_add!(qx, n3_grad_apply_c1, w_grad_apply_c1 * px_grad_apply_c1)
            __stade_wa_add!(qy, n1_grad_apply_c1, w_grad_apply_c1 * py_grad_apply_c1)
            __stade_wa_add!(qy, n2_grad_apply_c1, w_grad_apply_c1 * py_grad_apply_c1)
            __stade_wa_add!(qy, n3_grad_apply_c1, w_grad_apply_c1 * py_grad_apply_c1)
            return nothing
        end
end

function cuda_kernel_root_post_3!(bd0, chi, dt, dv, m3, nu, p, phi, pn, qx, qy, sx, sy, unx, uny)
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

function cuda_kernel_root_post_4!(__inl_set_at_2_5, amp, lv3, unx, vbx)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_set_at_2_5 - 1, 1) + 1
                return nothing
            end
            k_set_at_c2 = 1 + (__tid - 1)
            v_set_at_c2 = lv3[k_set_at_c2]
            unx[v_set_at_c2] = amp * vbx[k_set_at_c2]
            return nothing
        end
end

function cuda_kernel_root_post_5!(__inl_set_at_3_5, amp, lv3, uny, vby)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_set_at_3_5 - 1, 1) + 1
                return nothing
            end
            k_set_at_c3 = 1 + (__tid - 1)
            v_set_at_c3 = lv3[k_set_at_c3]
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

function initstacks_root_post_b_cuda()
    w_grad_apply_c1_stack = Vector{Float64}()
    px_grad_apply_c1_stack = Vector{Float64}()
    py_grad_apply_c1_stack = Vector{Float64}()
    return (w_grad_apply_c1_stack, px_grad_apply_c1_stack, py_grad_apply_c1_stack)
end

function root_post_b_cuda(prm, prmb, c2v3, area3, area3b, gx3, gx3b, gy3, gy3b, m3, m3b, lv3, vbx, vbxb, vby, vbyb, sx, sxb, sy, syb, phi, phib, dv, dvb, p, pb, unx, unxb, uny, unyb, pn, pnb, qx, qxb, qy, qyb, w_grad_apply_c1_stack, px_grad_apply_c1_stack, py_grad_apply_c1_stack)
    amp = CuArray([0.0])
    bd0 = CuArray([0.0])
    bd1b = CuArray([0.0])
    bd2b = CuArray([0.0])
    chi = CuArray([0.0])
    cstabb = CuArray([0.0])
    dt = CuArray([0.0])
    epsvb = CuArray([0.0])
    ex1b = CuArray([0.0])
    ex2b = CuArray([0.0])
    nu = CuArray([0.0])
    ampb = CuArray([0.0])
    bd0b = CuArray([0.0])
    chib = CuArray([0.0])
    dtb = CuArray([0.0])
    nub = CuArray([0.0])
    nthread_per_block = 256
    begin
        px_grad_apply_c1 = 0.0
        py_grad_apply_c1 = 0.0
        w_grad_apply_c1 = 0.0
        px_grad_apply_c1b = 0.0
        py_grad_apply_c1b = 0.0
        w_grad_apply_c1b = 0.0
        __inl_grad_apply_1_6 = 29056
        __inl_grad_apply_1_7 = 14904
        @cuda threads = 1 blocks = 1 cuda_glue_root_post_b_1!(amp, bd0, chi, dt, nu, ampb, bd0b, chib, dtb, nub, prm)
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_grad_apply_1_7 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_post_b_1!(__inl_grad_apply_1_7, qx, qy)
    for c_grad_apply_c1 = 1:__inl_grad_apply_1_6
        begin
            CUDA.@allowscalar begin
                    n1_grad_apply_c1 = c2v3[c_grad_apply_c1, 1]
                    n2_grad_apply_c1 = c2v3[c_grad_apply_c1, 2]
                    n3_grad_apply_c1 = c2v3[c_grad_apply_c1, 3]
                end
        end
        push!(w_grad_apply_c1_stack, w_grad_apply_c1)
        begin
            CUDA.@allowscalar begin
                    w_grad_apply_c1 = area3[c_grad_apply_c1] / 3.0
                end
        end
        push!(px_grad_apply_c1_stack, px_grad_apply_c1)
        begin
            CUDA.@allowscalar begin
                    px_grad_apply_c1 = gx3[c_grad_apply_c1, 1] * phi[n1_grad_apply_c1] + gx3[c_grad_apply_c1, 2] * phi[n2_grad_apply_c1] + gx3[c_grad_apply_c1, 3] * phi[n3_grad_apply_c1]
                end
        end
        push!(py_grad_apply_c1_stack, py_grad_apply_c1)
        begin
            __cse_0 = w_grad_apply_c1 * px_grad_apply_c1
            CUDA.@allowscalar begin
                    py_grad_apply_c1 = gy3[c_grad_apply_c1, 1] * phi[n1_grad_apply_c1] + gy3[c_grad_apply_c1, 2] * phi[n2_grad_apply_c1] + gy3[c_grad_apply_c1, 3] * phi[n3_grad_apply_c1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_post_b_2!(__cse_0, n1_grad_apply_c1, qx, n2_grad_apply_c1, n3_grad_apply_c1)
            begin
                __cse_1 = w_grad_apply_c1 * py_grad_apply_c1
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_post_b_3!(n1_grad_apply_c1, qy, __cse_1, n2_grad_apply_c1, n3_grad_apply_c1)
        end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(14904 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_post_b_2!(bd0, chi, dt, dv, m3, nu, p, phi, pn, qx, qy, sx, sy, unx, uny)
    __inl_set_at_2_5 = 728
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_set_at_2_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_post_b_3!(__inl_set_at_2_5, amp, lv3, unx, vbx)
    __inl_set_at_3_5 = 728
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_set_at_3_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_post_b_4!(__inl_set_at_3_5, amp, lv3, uny, vby)
    push!(px_grad_apply_c1_stack, px_grad_apply_c1)
    push!(py_grad_apply_c1_stack, py_grad_apply_c1)
    push!(w_grad_apply_c1_stack, w_grad_apply_c1)
    px_grad_apply_c1 = pop!(px_grad_apply_c1_stack)
    py_grad_apply_c1 = pop!(py_grad_apply_c1_stack)
    w_grad_apply_c1 = pop!(w_grad_apply_c1_stack)
    __inl_grad_apply_1_6 = 29056
    __inl_grad_apply_1_7 = 14904
    __inl_set_at_2_5 = 728
    __inl_set_at_3_5 = 728
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_set_at_3_5, -1) + 1, nthread_per_block)) cuda_kernel_root_post_b_5!(__inl_set_at_3_5, amp, ampb, lv3, unyb, vby, vbyb)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_set_at_2_5, -1) + 1, nthread_per_block)) cuda_kernel_root_post_b_6!(__inl_set_at_2_5, amp, ampb, lv3, unxb, vbx, vbxb)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - 14904, -1) + 1, nthread_per_block)) cuda_kernel_root_post_b_7!(bd0, bd0b, chi, chib, dt, dtb, dv, dvb, m3, m3b, nu, nub, pb, phib, pnb, qx, qxb, qy, qyb, sxb, syb, unxb, unyb)
    for c_grad_apply_c1 = __inl_grad_apply_1_6:-1:1
        begin
            CUDA.@allowscalar begin
                    n1_grad_apply_c1 = c2v3[c_grad_apply_c1, 1]
                    n2_grad_apply_c1 = c2v3[c_grad_apply_c1, 2]
                    n3_grad_apply_c1 = c2v3[c_grad_apply_c1, 3]
                    __cse_21 = qyb[n3_grad_apply_c1]
                    w_grad_apply_c1b = w_grad_apply_c1b + py_grad_apply_c1 * __cse_21
                    py_grad_apply_c1b = py_grad_apply_c1b + w_grad_apply_c1 * __cse_21
                    __cse_22 = qyb[n2_grad_apply_c1]
                    w_grad_apply_c1b = w_grad_apply_c1b + py_grad_apply_c1 * __cse_22
                    py_grad_apply_c1b = py_grad_apply_c1b + w_grad_apply_c1 * __cse_22
                    __cse_23 = qyb[n1_grad_apply_c1]
                    w_grad_apply_c1b = w_grad_apply_c1b + py_grad_apply_c1 * __cse_23
                    py_grad_apply_c1b = py_grad_apply_c1b + w_grad_apply_c1 * __cse_23
                    __cse_24 = qxb[n3_grad_apply_c1]
                    w_grad_apply_c1b = w_grad_apply_c1b + px_grad_apply_c1 * __cse_24
                    px_grad_apply_c1b = px_grad_apply_c1b + w_grad_apply_c1 * __cse_24
                    __cse_25 = qxb[n2_grad_apply_c1]
                    w_grad_apply_c1b = w_grad_apply_c1b + px_grad_apply_c1 * __cse_25
                    px_grad_apply_c1b = px_grad_apply_c1b + w_grad_apply_c1 * __cse_25
                    __cse_26 = qxb[n1_grad_apply_c1]
                    w_grad_apply_c1b = w_grad_apply_c1b + px_grad_apply_c1 * __cse_26
                    px_grad_apply_c1b = px_grad_apply_c1b + w_grad_apply_c1 * __cse_26
                    py_grad_apply_c1 = pop!(py_grad_apply_c1_stack)
                    __oldb_1 = py_grad_apply_c1b
                    py_grad_apply_c1b = 0.0
                    __cse_27 = phi[n1_grad_apply_c1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_post_b_4!(c_grad_apply_c1, __cse_27, __oldb_1, gy3b, n1_grad_apply_c1, gy3, phib)
            CUDA.@allowscalar begin
                    __cse_28 = phi[n2_grad_apply_c1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_post_b_5!(c_grad_apply_c1, __oldb_1, __cse_28, gy3b, n2_grad_apply_c1, gy3, phib)
            CUDA.@allowscalar begin
                    __cse_29 = phi[n3_grad_apply_c1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_post_b_6!(c_grad_apply_c1, __oldb_1, __cse_29, gy3b, gy3, n3_grad_apply_c1, phib)
            begin
                px_grad_apply_c1 = pop!(px_grad_apply_c1_stack)
                __oldb_1 = px_grad_apply_c1b
                px_grad_apply_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_post_b_7!(gx3b, c_grad_apply_c1, __cse_27, __oldb_1, n1_grad_apply_c1, gx3, phib, __cse_28, n2_grad_apply_c1, __cse_29, n3_grad_apply_c1)
            begin
                w_grad_apply_c1 = pop!(w_grad_apply_c1_stack)
                __oldb_1 = w_grad_apply_c1b
                w_grad_apply_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_post_b_8!(area3b, c_grad_apply_c1, __oldb_1)
        end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_grad_apply_1_7, -1) + 1, nthread_per_block)) cuda_kernel_root_post_b_8!(__inl_grad_apply_1_7, qxb, qyb)
    begin
        @cuda threads = 1 blocks = 1 cuda_glue_root_post_b_9!(epsvb, cstabb, chib, prmb, ampb, ex2b, ex1b, bd2b, bd1b, bd0b, dtb, nub)
    end
    return nothing
end

function root_post_cuda(prm, c2v3, area3, gx3, gy3, m3, lv3, vbx, vby, sx, sy, phi, dv, p, unx, uny, pn, qx, qy)
    nthread_per_block = 256
    begin
        __inl_grad_apply_1_6 = 29056
        __inl_grad_apply_1_7 = 14904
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
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_grad_apply_1_6 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_post_2!(__inl_grad_apply_1_6, area3, c2v3, gx3, gy3, phi, qx, qy)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(14904 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_post_3!(bd0, chi, dt, dv, m3, nu, p, phi, pn, qx, qy, sx, sy, unx, uny)
    __inl_set_at_2_5 = 728
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_set_at_2_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_post_4!(__inl_set_at_2_5, amp, lv3, unx, vbx)
    __inl_set_at_3_5 = 728
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_set_at_3_5 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_post_5!(__inl_set_at_3_5, amp, lv3, uny, vby)
    return nothing
end
