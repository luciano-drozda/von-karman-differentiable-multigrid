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

function cuda_kernel_root_mid_b_1!(__inl_div_apply_1_8, dv)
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

function cuda_kernel_root_mid_b_2!(bd0, dt, dv, fp, phi)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(14904 - 1, 1) + 1
                return nothing
            end
            i3 = 1 + (__tid - 1)
            fp[i3] = (-(bd0[1]) / dt[1]) * dv[i3]
            phi[i3] = 0.0
            return nothing
        end
end

function cuda_kernel_root_mid_b_3!(bd0, bd0b, dt, dtb, dv, dvb, fpb, phib)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - 14904, -1) + 1
                return nothing
            end
            i3 = 14904 + (__tid - 1) * -1
            phib[i3] = 0.0
            __oldb_0 = fpb[i3]
            fpb[i3] = 0.0
            __cse_1 = dv[i3] * __oldb_0
            __stade_wa_add!(bd0b, 1, -((1.0 / dt[1]) * __cse_1))
            __cse_2 = -(bd0[1])
            __stade_wa_add!(dtb, 1, -(__cse_2 / dt[1] ^ 2) * __cse_1)
            dvb[i3] = dvb[i3] + (__cse_2 / dt[1]) * __oldb_0
            return nothing
        end
end

function cuda_kernel_root_mid_b_4!(__inl_div_apply_1_8, dvb)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_div_apply_1_8, -1) + 1
                return nothing
            end
            i_div_apply_c1 = __inl_div_apply_1_8 + (__tid - 1) * -1
            dvb[i_div_apply_c1] = 0.0
            return nothing
        end
end

function cuda_glue_root_mid_b_1!(bd0, dt, bd0b, dtb, prm)
    @inbounds begin
            bd0[1] = 0.0
            dt[1] = 0.0
            bd0b[1] = 0.0
            dtb[1] = 0.0
            dt[1] = prm[2]
            bd0[1] = prm[3]
            return nothing
        end
end

function cuda_glue_root_mid_b_2!(__cse_0, n1_div_apply_c1, dv, n2_div_apply_c1, n3_div_apply_c1)
    @inbounds begin
            dv[n1_div_apply_c1] = dv[n1_div_apply_c1] + __cse_0
            dv[n2_div_apply_c1] = dv[n2_div_apply_c1] + __cse_0
            dv[n3_div_apply_c1] = dv[n3_div_apply_c1] + __cse_0
            return nothing
        end
end

function cuda_glue_root_mid_b_3!(gx3b, n1_div_apply_c1, c_div_apply_c1, sx, __oldb_1, gx3, sxb, n2_div_apply_c1, n3_div_apply_c1, sy, gy3b, gy3, syb)
    @inbounds begin
            gx3b[c_div_apply_c1, 1] = gx3b[c_div_apply_c1, 1] + sx[n1_div_apply_c1] * __oldb_1
            sxb[n1_div_apply_c1] = sxb[n1_div_apply_c1] + gx3[c_div_apply_c1, 1] * __oldb_1
            gx3b[c_div_apply_c1, 2] = gx3b[c_div_apply_c1, 2] + sx[n2_div_apply_c1] * __oldb_1
            sxb[n2_div_apply_c1] = sxb[n2_div_apply_c1] + gx3[c_div_apply_c1, 2] * __oldb_1
            gx3b[c_div_apply_c1, 3] = gx3b[c_div_apply_c1, 3] + sx[n3_div_apply_c1] * __oldb_1
            sxb[n3_div_apply_c1] = sxb[n3_div_apply_c1] + gx3[c_div_apply_c1, 3] * __oldb_1
            gy3b[c_div_apply_c1, 1] = gy3b[c_div_apply_c1, 1] + sy[n1_div_apply_c1] * __oldb_1
            syb[n1_div_apply_c1] = syb[n1_div_apply_c1] + gy3[c_div_apply_c1, 1] * __oldb_1
            gy3b[c_div_apply_c1, 2] = gy3b[c_div_apply_c1, 2] + sy[n2_div_apply_c1] * __oldb_1
            syb[n2_div_apply_c1] = syb[n2_div_apply_c1] + gy3[c_div_apply_c1, 2] * __oldb_1
            gy3b[c_div_apply_c1, 3] = gy3b[c_div_apply_c1, 3] + sy[n3_div_apply_c1] * __oldb_1
            syb[n3_div_apply_c1] = syb[n3_div_apply_c1] + gy3[c_div_apply_c1, 3] * __oldb_1
            return nothing
        end
end

function cuda_glue_root_mid_b_4!(area3b, c_div_apply_c1, __oldb_1)
    @inbounds begin
            area3b[c_div_apply_c1] = area3b[c_div_apply_c1] + 0.3333333333333333__oldb_1
            return nothing
        end
end

function cuda_glue_root_mid_b_5!(epsvb, cstabb, chib, ampb, ex2b, ex1b, bd2b, bd1b, bd0b, prmb, dtb, nub)
    @inbounds begin
            epsvb[1] = 0.0
            cstabb[1] = 0.0
            chib[1] = 0.0
            ampb[1] = 0.0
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
            nub[1] = 0.0
            return nothing
        end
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

function cuda_kernel_root_mid_2!(__inl_div_apply_1_7, area3, c2v3, dv, gx3, gy3, sx, sy)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_div_apply_1_7 - 1, 1) + 1
                return nothing
            end
            c_div_apply_c1 = 1 + (__tid - 1)
            n1_div_apply_c1 = c2v3[c_div_apply_c1, 1]
            n2_div_apply_c1 = c2v3[c_div_apply_c1, 2]
            n3_div_apply_c1 = c2v3[c_div_apply_c1, 3]
            w_div_apply_c1 = area3[c_div_apply_c1] / 3.0
            d_div_apply_c1 = gx3[c_div_apply_c1, 1] * sx[n1_div_apply_c1] + gx3[c_div_apply_c1, 2] * sx[n2_div_apply_c1] + gx3[c_div_apply_c1, 3] * sx[n3_div_apply_c1] + gy3[c_div_apply_c1, 1] * sy[n1_div_apply_c1] + gy3[c_div_apply_c1, 2] * sy[n2_div_apply_c1] + gy3[c_div_apply_c1, 3] * sy[n3_div_apply_c1]
            __stade_wa_add!(dv, n1_div_apply_c1, w_div_apply_c1 * d_div_apply_c1)
            __stade_wa_add!(dv, n2_div_apply_c1, w_div_apply_c1 * d_div_apply_c1)
            __stade_wa_add!(dv, n3_div_apply_c1, w_div_apply_c1 * d_div_apply_c1)
            return nothing
        end
end

function cuda_kernel_root_mid_3!(bd0, dt, dv, fp, phi)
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

function initstacks_root_mid_b_cuda()
    w_div_apply_c1_stack = Vector{Float64}()
    d_div_apply_c1_stack = Vector{Float64}()
    return (w_div_apply_c1_stack, d_div_apply_c1_stack)
end

function root_mid_b_cuda(prm, prmb, c2v3, area3, area3b, gx3, gx3b, gy3, gy3b, sx, sxb, sy, syb, dv, dvb, fp, fpb, phi, phib, w_div_apply_c1_stack, d_div_apply_c1_stack)
    ampb = CuArray([0.0])
    bd0 = CuArray([0.0])
    bd1b = CuArray([0.0])
    bd2b = CuArray([0.0])
    chib = CuArray([0.0])
    cstabb = CuArray([0.0])
    dt = CuArray([0.0])
    epsvb = CuArray([0.0])
    ex1b = CuArray([0.0])
    ex2b = CuArray([0.0])
    nub = CuArray([0.0])
    bd0b = CuArray([0.0])
    dtb = CuArray([0.0])
    nthread_per_block = 256
    begin
        d_div_apply_c1 = 0.0
        w_div_apply_c1 = 0.0
        d_div_apply_c1b = 0.0
        w_div_apply_c1b = 0.0
        __inl_div_apply_1_7 = 29056
        __inl_div_apply_1_8 = 14904
        @cuda threads = 1 blocks = 1 cuda_glue_root_mid_b_1!(bd0, dt, bd0b, dtb, prm)
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_div_apply_1_8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_mid_b_1!(__inl_div_apply_1_8, dv)
    for c_div_apply_c1 = 1:__inl_div_apply_1_7
        begin
            CUDA.@allowscalar begin
                    n1_div_apply_c1 = c2v3[c_div_apply_c1, 1]
                    n2_div_apply_c1 = c2v3[c_div_apply_c1, 2]
                    n3_div_apply_c1 = c2v3[c_div_apply_c1, 3]
                end
        end
        push!(w_div_apply_c1_stack, w_div_apply_c1)
        begin
            CUDA.@allowscalar begin
                    w_div_apply_c1 = area3[c_div_apply_c1] / 3.0
                end
        end
        push!(d_div_apply_c1_stack, d_div_apply_c1)
        begin
            CUDA.@allowscalar begin
                    d_div_apply_c1 = gx3[c_div_apply_c1, 1] * sx[n1_div_apply_c1] + gx3[c_div_apply_c1, 2] * sx[n2_div_apply_c1] + gx3[c_div_apply_c1, 3] * sx[n3_div_apply_c1] + gy3[c_div_apply_c1, 1] * sy[n1_div_apply_c1] + gy3[c_div_apply_c1, 2] * sy[n2_div_apply_c1] + gy3[c_div_apply_c1, 3] * sy[n3_div_apply_c1]
                    __cse_0 = w_div_apply_c1 * d_div_apply_c1
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_mid_b_2!(__cse_0, n1_div_apply_c1, dv, n2_div_apply_c1, n3_div_apply_c1)
        end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(14904 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_mid_b_2!(bd0, dt, dv, fp, phi)
    push!(d_div_apply_c1_stack, d_div_apply_c1)
    push!(w_div_apply_c1_stack, w_div_apply_c1)
    d_div_apply_c1 = pop!(d_div_apply_c1_stack)
    w_div_apply_c1 = pop!(w_div_apply_c1_stack)
    __inl_div_apply_1_7 = 29056
    __inl_div_apply_1_8 = 14904
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - 14904, -1) + 1, nthread_per_block)) cuda_kernel_root_mid_b_3!(bd0, bd0b, dt, dtb, dv, dvb, fpb, phib)
    for c_div_apply_c1 = __inl_div_apply_1_7:-1:1
        begin
            CUDA.@allowscalar begin
                    n1_div_apply_c1 = c2v3[c_div_apply_c1, 1]
                    n2_div_apply_c1 = c2v3[c_div_apply_c1, 2]
                    n3_div_apply_c1 = c2v3[c_div_apply_c1, 3]
                    __cse_3 = dvb[n3_div_apply_c1]
                    w_div_apply_c1b = w_div_apply_c1b + d_div_apply_c1 * __cse_3
                    d_div_apply_c1b = d_div_apply_c1b + w_div_apply_c1 * __cse_3
                    __cse_4 = dvb[n2_div_apply_c1]
                    w_div_apply_c1b = w_div_apply_c1b + d_div_apply_c1 * __cse_4
                    d_div_apply_c1b = d_div_apply_c1b + w_div_apply_c1 * __cse_4
                    __cse_5 = dvb[n1_div_apply_c1]
                    w_div_apply_c1b = w_div_apply_c1b + d_div_apply_c1 * __cse_5
                    d_div_apply_c1b = d_div_apply_c1b + w_div_apply_c1 * __cse_5
                    d_div_apply_c1 = pop!(d_div_apply_c1_stack)
                    __oldb_1 = d_div_apply_c1b
                    d_div_apply_c1b = 0.0
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_mid_b_3!(gx3b, n1_div_apply_c1, c_div_apply_c1, sx, __oldb_1, gx3, sxb, n2_div_apply_c1, n3_div_apply_c1, sy, gy3b, gy3, syb)
            begin
                w_div_apply_c1 = pop!(w_div_apply_c1_stack)
                __oldb_1 = w_div_apply_c1b
                w_div_apply_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_mid_b_4!(area3b, c_div_apply_c1, __oldb_1)
        end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_div_apply_1_8, -1) + 1, nthread_per_block)) cuda_kernel_root_mid_b_4!(__inl_div_apply_1_8, dvb)
    begin
        @cuda threads = 1 blocks = 1 cuda_glue_root_mid_b_5!(epsvb, cstabb, chib, ampb, ex2b, ex1b, bd2b, bd1b, bd0b, prmb, dtb, nub)
    end
    return nothing
end

function root_mid_cuda(prm, c2v3, area3, gx3, gy3, sx, sy, dv, fp, phi)
    nthread_per_block = 256
    begin
        __inl_div_apply_1_7 = 29056
        __inl_div_apply_1_8 = 14904
        @cuda threads = 1 blocks = 1 cuda_glue_root_mid_1!(prm)
        CUDA.@allowscalar begin
                dt = prm[2]
                bd0 = prm[3]
            end
        @cuda threads = 1 blocks = 1 cuda_glue_root_mid_2!(prm)
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_div_apply_1_8 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_mid_1!(__inl_div_apply_1_8, dv)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_div_apply_1_7 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_mid_2!(__inl_div_apply_1_7, area3, c2v3, dv, gx3, gy3, sx, sy)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(14904 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_mid_3!(bd0, dt, dv, fp, phi)
    return nothing
end
