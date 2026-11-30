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

function cuda_kernel_root_op_b_1!(__inl_helm_apply_1_1, __inl_helm_apply_1_10, m3, out, u)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_helm_apply_1_10 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1 = 1 + (__tid - 1)
            out[i_helm_apply_c1] = __inl_helm_apply_1_1[1] * m3[i_helm_apply_c1] * u[i_helm_apply_c1]
            return nothing
        end
end

function cuda_kernel_root_op_b_2!(__inl_helm_apply_1_1, __inl_helm_apply_1_10, __inl_helm_apply_1_1b, m3, m3b, outb, u, ub)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(1 - __inl_helm_apply_1_10, -1) + 1
                return nothing
            end
            i_helm_apply_c1 = __inl_helm_apply_1_10 + (__tid - 1) * -1
            __oldb_0 = outb[i_helm_apply_c1]
            outb[i_helm_apply_c1] = 0.0
            __cse_15 = m3[i_helm_apply_c1]
            __cse_16 = u[i_helm_apply_c1]
            __stade_wa_add!(__inl_helm_apply_1_1b, 1, (__cse_15 * __cse_16) * __oldb_0)
            m3b[i_helm_apply_c1] = m3b[i_helm_apply_c1] + (__inl_helm_apply_1_1[1] * __cse_16) * __oldb_0
            ub[i_helm_apply_c1] = ub[i_helm_apply_c1] + (__inl_helm_apply_1_1[1] * __cse_15) * __oldb_0
            return nothing
        end
end

function cuda_glue_root_op_b_1!(__inl_helm_apply_1_1, __inl_helm_apply_1_1b, __inl_helm_apply_1_2b, ab)
    @inbounds begin
            __inl_helm_apply_1_1[1] = 0.0
            __inl_helm_apply_1_1b[1] = 0.0
            __inl_helm_apply_1_2b[1] = 0.0
            __inl_helm_apply_1_1[1] = ab[1]
            return nothing
        end
end

function cuda_glue_root_op_b_2!(n1_helm_apply_c1, c_helm_apply_c1, ux_helm_apply_c1, gy3, gx3, uy_helm_apply_c1, out, w_helm_apply_c1, n2_helm_apply_c1, n3_helm_apply_c1)
    @inbounds begin
            out[n1_helm_apply_c1] = out[n1_helm_apply_c1] + w_helm_apply_c1 * (gx3[c_helm_apply_c1, 1] * ux_helm_apply_c1 + gy3[c_helm_apply_c1, 1] * uy_helm_apply_c1)
            out[n2_helm_apply_c1] = out[n2_helm_apply_c1] + w_helm_apply_c1 * (gx3[c_helm_apply_c1, 2] * ux_helm_apply_c1 + gy3[c_helm_apply_c1, 2] * uy_helm_apply_c1)
            out[n3_helm_apply_c1] = out[n3_helm_apply_c1] + w_helm_apply_c1 * (gx3[c_helm_apply_c1, 3] * ux_helm_apply_c1 + gy3[c_helm_apply_c1, 3] * uy_helm_apply_c1)
            return nothing
        end
end

function cuda_glue_root_op_b_3!(gx3b, ux_helm_apply_c1, __cse_3, c_helm_apply_c1)
    @inbounds begin
            gx3b[c_helm_apply_c1, 3] = gx3b[c_helm_apply_c1, 3] + ux_helm_apply_c1 * __cse_3
            return nothing
        end
end

function cuda_glue_root_op_b_4!(uy_helm_apply_c1, __cse_3, gy3b, c_helm_apply_c1)
    @inbounds begin
            gy3b[c_helm_apply_c1, 3] = gy3b[c_helm_apply_c1, 3] + uy_helm_apply_c1 * __cse_3
            return nothing
        end
end

function cuda_glue_root_op_b_5!(gx3b, ux_helm_apply_c1, __cse_7, c_helm_apply_c1)
    @inbounds begin
            gx3b[c_helm_apply_c1, 2] = gx3b[c_helm_apply_c1, 2] + ux_helm_apply_c1 * __cse_7
            return nothing
        end
end

function cuda_glue_root_op_b_6!(__cse_7, uy_helm_apply_c1, gy3b, c_helm_apply_c1)
    @inbounds begin
            gy3b[c_helm_apply_c1, 2] = gy3b[c_helm_apply_c1, 2] + uy_helm_apply_c1 * __cse_7
            return nothing
        end
end

function cuda_glue_root_op_b_7!(gx3b, ux_helm_apply_c1, __cse_11, c_helm_apply_c1)
    @inbounds begin
            gx3b[c_helm_apply_c1, 1] = gx3b[c_helm_apply_c1, 1] + ux_helm_apply_c1 * __cse_11
            return nothing
        end
end

function cuda_glue_root_op_b_8!(uy_helm_apply_c1, __cse_11, gy3b, c_helm_apply_c1)
    @inbounds begin
            gy3b[c_helm_apply_c1, 1] = gy3b[c_helm_apply_c1, 1] + uy_helm_apply_c1 * __cse_11
            return nothing
        end
end

function cuda_glue_root_op_b_9!(__inl_helm_apply_1_2b, __oldb_1, area3, c_helm_apply_c1, area3b, __inl_helm_apply_1_2)
    @inbounds begin
            __inl_helm_apply_1_2b[1] = __inl_helm_apply_1_2b[1] + area3[c_helm_apply_c1] * __oldb_1
            area3b[c_helm_apply_c1] = area3b[c_helm_apply_c1] + __inl_helm_apply_1_2 * __oldb_1
            return nothing
        end
end

function cuda_glue_root_op_b_10!(__cse_12, __oldb_1, gy3b, c_helm_apply_c1, ub, n1_helm_apply_c1, __cse_9)
    @inbounds begin
            gy3b[c_helm_apply_c1, 1] = gy3b[c_helm_apply_c1, 1] + __cse_12 * __oldb_1
            ub[n1_helm_apply_c1] = ub[n1_helm_apply_c1] + __cse_9 * __oldb_1
            return nothing
        end
end

function cuda_glue_root_op_b_11!(__cse_13, __oldb_1, gy3b, c_helm_apply_c1, ub, __cse_5, n2_helm_apply_c1)
    @inbounds begin
            gy3b[c_helm_apply_c1, 2] = gy3b[c_helm_apply_c1, 2] + __cse_13 * __oldb_1
            ub[n2_helm_apply_c1] = ub[n2_helm_apply_c1] + __cse_5 * __oldb_1
            return nothing
        end
end

function cuda_glue_root_op_b_12!(__oldb_1, gy3b, __cse_14, c_helm_apply_c1, ub, n3_helm_apply_c1, __cse_1)
    @inbounds begin
            gy3b[c_helm_apply_c1, 3] = gy3b[c_helm_apply_c1, 3] + __cse_14 * __oldb_1
            ub[n3_helm_apply_c1] = ub[n3_helm_apply_c1] + __cse_1 * __oldb_1
            return nothing
        end
end

function cuda_glue_root_op_b_13!(__cse_12, gx3b, __oldb_1, c_helm_apply_c1, ub, n1_helm_apply_c1, __cse_8, __cse_13, __cse_4, n2_helm_apply_c1, __cse_14, n3_helm_apply_c1, __cse_0)
    @inbounds begin
            gx3b[c_helm_apply_c1, 1] = gx3b[c_helm_apply_c1, 1] + __cse_12 * __oldb_1
            ub[n1_helm_apply_c1] = ub[n1_helm_apply_c1] + __cse_8 * __oldb_1
            gx3b[c_helm_apply_c1, 2] = gx3b[c_helm_apply_c1, 2] + __cse_13 * __oldb_1
            ub[n2_helm_apply_c1] = ub[n2_helm_apply_c1] + __cse_4 * __oldb_1
            gx3b[c_helm_apply_c1, 3] = gx3b[c_helm_apply_c1, 3] + __cse_14 * __oldb_1
            ub[n3_helm_apply_c1] = ub[n3_helm_apply_c1] + __cse_0 * __oldb_1
            return nothing
        end
end

function cuda_glue_root_op_b_14!(__inl_helm_apply_1_2b, abb, __inl_helm_apply_1_1b)
    @inbounds begin
            __oldb_0 = __inl_helm_apply_1_2b[1]
            __inl_helm_apply_1_2b[1] = 0.0
            abb[2] = abb[2] + __oldb_0
            __oldb_0 = __inl_helm_apply_1_1b[1]
            __inl_helm_apply_1_1b[1] = 0.0
            abb[1] = abb[1] + __oldb_0
            return nothing
        end
end

function cuda_kernel_root_op_1!(__inl_helm_apply_1_1, __inl_helm_apply_1_10, m3, out, u)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_helm_apply_1_10 - 1, 1) + 1
                return nothing
            end
            i_helm_apply_c1 = 1 + (__tid - 1)
            out[i_helm_apply_c1] = __inl_helm_apply_1_1 * m3[i_helm_apply_c1] * u[i_helm_apply_c1]
            return nothing
        end
end

function cuda_kernel_root_op_2!(__inl_helm_apply_1_2, __inl_helm_apply_1_9, area3, c2v3, gx3, gy3, out, u)
    @inbounds begin
            __tid = ((blockIdx()).x - 1) * (blockDim()).x + (threadIdx()).x
            if __tid > div(__inl_helm_apply_1_9 - 1, 1) + 1
                return nothing
            end
            c_helm_apply_c1 = 1 + (__tid - 1)
            n1_helm_apply_c1 = c2v3[c_helm_apply_c1, 1]
            n2_helm_apply_c1 = c2v3[c_helm_apply_c1, 2]
            n3_helm_apply_c1 = c2v3[c_helm_apply_c1, 3]
            ux_helm_apply_c1 = gx3[c_helm_apply_c1, 1] * u[n1_helm_apply_c1] + gx3[c_helm_apply_c1, 2] * u[n2_helm_apply_c1] + gx3[c_helm_apply_c1, 3] * u[n3_helm_apply_c1]
            uy_helm_apply_c1 = gy3[c_helm_apply_c1, 1] * u[n1_helm_apply_c1] + gy3[c_helm_apply_c1, 2] * u[n2_helm_apply_c1] + gy3[c_helm_apply_c1, 3] * u[n3_helm_apply_c1]
            w_helm_apply_c1 = __inl_helm_apply_1_2 * area3[c_helm_apply_c1]
            __stade_wa_add!(out, n1_helm_apply_c1, w_helm_apply_c1 * (gx3[c_helm_apply_c1, 1] * ux_helm_apply_c1 + gy3[c_helm_apply_c1, 1] * uy_helm_apply_c1))
            __stade_wa_add!(out, n2_helm_apply_c1, w_helm_apply_c1 * (gx3[c_helm_apply_c1, 2] * ux_helm_apply_c1 + gy3[c_helm_apply_c1, 2] * uy_helm_apply_c1))
            __stade_wa_add!(out, n3_helm_apply_c1, w_helm_apply_c1 * (gx3[c_helm_apply_c1, 3] * ux_helm_apply_c1 + gy3[c_helm_apply_c1, 3] * uy_helm_apply_c1))
            return nothing
        end
end

function initstacks_root_op_b_cuda()
    ux_helm_apply_c1_stack = Vector{Float64}()
    uy_helm_apply_c1_stack = Vector{Float64}()
    w_helm_apply_c1_stack = Vector{Float64}()
    return (ux_helm_apply_c1_stack, uy_helm_apply_c1_stack, w_helm_apply_c1_stack)
end

function root_op_b_cuda(ab, abb, u, ub, c2v3, area3, area3b, gx3, gx3b, gy3, gy3b, m3, m3b, out, outb, ux_helm_apply_c1_stack, uy_helm_apply_c1_stack, w_helm_apply_c1_stack)
    __inl_helm_apply_1_1 = CuArray([0.0])
    __inl_helm_apply_1_2b = CuArray([0.0])
    __inl_helm_apply_1_1b = CuArray([0.0])
    nthread_per_block = 256
    begin
        __inl_helm_apply_1_2 = 0.0
        ux_helm_apply_c1 = 0.0
        uy_helm_apply_c1 = 0.0
        w_helm_apply_c1 = 0.0
        ux_helm_apply_c1b = 0.0
        uy_helm_apply_c1b = 0.0
        w_helm_apply_c1b = 0.0
        __inl_helm_apply_1_9 = 29056
        __inl_helm_apply_1_10 = 14904
        @cuda threads = 1 blocks = 1 cuda_glue_root_op_b_1!(__inl_helm_apply_1_1, __inl_helm_apply_1_1b, __inl_helm_apply_1_2b, ab)
        CUDA.@allowscalar begin
                __inl_helm_apply_1_2 = ab[2]
            end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_helm_apply_1_10 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_op_b_1!(__inl_helm_apply_1_1, __inl_helm_apply_1_10, m3, out, u)
    for c_helm_apply_c1 = 1:__inl_helm_apply_1_9
        begin
            CUDA.@allowscalar begin
                    n1_helm_apply_c1 = c2v3[c_helm_apply_c1, 1]
                    n2_helm_apply_c1 = c2v3[c_helm_apply_c1, 2]
                    n3_helm_apply_c1 = c2v3[c_helm_apply_c1, 3]
                end
        end
        push!(ux_helm_apply_c1_stack, ux_helm_apply_c1)
        begin
            CUDA.@allowscalar begin
                    ux_helm_apply_c1 = gx3[c_helm_apply_c1, 1] * u[n1_helm_apply_c1] + gx3[c_helm_apply_c1, 2] * u[n2_helm_apply_c1] + gx3[c_helm_apply_c1, 3] * u[n3_helm_apply_c1]
                end
        end
        push!(uy_helm_apply_c1_stack, uy_helm_apply_c1)
        begin
            CUDA.@allowscalar begin
                    uy_helm_apply_c1 = gy3[c_helm_apply_c1, 1] * u[n1_helm_apply_c1] + gy3[c_helm_apply_c1, 2] * u[n2_helm_apply_c1] + gy3[c_helm_apply_c1, 3] * u[n3_helm_apply_c1]
                end
        end
        push!(w_helm_apply_c1_stack, w_helm_apply_c1)
        begin
            CUDA.@allowscalar begin
                    w_helm_apply_c1 = __inl_helm_apply_1_2 * area3[c_helm_apply_c1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_op_b_2!(n1_helm_apply_c1, c_helm_apply_c1, ux_helm_apply_c1, gy3, gx3, uy_helm_apply_c1, out, w_helm_apply_c1, n2_helm_apply_c1, n3_helm_apply_c1)
        end
    end
    push!(ux_helm_apply_c1_stack, ux_helm_apply_c1)
    push!(uy_helm_apply_c1_stack, uy_helm_apply_c1)
    push!(w_helm_apply_c1_stack, w_helm_apply_c1)
    ux_helm_apply_c1 = pop!(ux_helm_apply_c1_stack)
    uy_helm_apply_c1 = pop!(uy_helm_apply_c1_stack)
    w_helm_apply_c1 = pop!(w_helm_apply_c1_stack)
    __inl_helm_apply_1_9 = 29056
    __inl_helm_apply_1_10 = 14904
    for c_helm_apply_c1 = __inl_helm_apply_1_9:-1:1
        begin
            CUDA.@allowscalar begin
                    n1_helm_apply_c1 = c2v3[c_helm_apply_c1, 1]
                    n2_helm_apply_c1 = c2v3[c_helm_apply_c1, 2]
                    n3_helm_apply_c1 = c2v3[c_helm_apply_c1, 3]
                    __cse_0 = gx3[c_helm_apply_c1, 3]
                    __cse_1 = gy3[c_helm_apply_c1, 3]
                    __cse_2 = outb[n3_helm_apply_c1]
                    w_helm_apply_c1b = w_helm_apply_c1b + (__cse_0 * ux_helm_apply_c1 + __cse_1 * uy_helm_apply_c1) * __cse_2
                    __cse_3 = w_helm_apply_c1 * __cse_2
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_op_b_3!(gx3b, ux_helm_apply_c1, __cse_3, c_helm_apply_c1)
            begin
                ux_helm_apply_c1b = ux_helm_apply_c1b + __cse_0 * __cse_3
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_op_b_4!(uy_helm_apply_c1, __cse_3, gy3b, c_helm_apply_c1)
            CUDA.@allowscalar begin
                    uy_helm_apply_c1b = uy_helm_apply_c1b + __cse_1 * __cse_3
                    __cse_4 = gx3[c_helm_apply_c1, 2]
                    __cse_5 = gy3[c_helm_apply_c1, 2]
                    __cse_6 = outb[n2_helm_apply_c1]
                    w_helm_apply_c1b = w_helm_apply_c1b + (__cse_4 * ux_helm_apply_c1 + __cse_5 * uy_helm_apply_c1) * __cse_6
                    __cse_7 = w_helm_apply_c1 * __cse_6
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_op_b_5!(gx3b, ux_helm_apply_c1, __cse_7, c_helm_apply_c1)
            begin
                ux_helm_apply_c1b = ux_helm_apply_c1b + __cse_4 * __cse_7
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_op_b_6!(__cse_7, uy_helm_apply_c1, gy3b, c_helm_apply_c1)
            CUDA.@allowscalar begin
                    uy_helm_apply_c1b = uy_helm_apply_c1b + __cse_5 * __cse_7
                    __cse_8 = gx3[c_helm_apply_c1, 1]
                    __cse_9 = gy3[c_helm_apply_c1, 1]
                    __cse_10 = outb[n1_helm_apply_c1]
                    w_helm_apply_c1b = w_helm_apply_c1b + (__cse_8 * ux_helm_apply_c1 + __cse_9 * uy_helm_apply_c1) * __cse_10
                    __cse_11 = w_helm_apply_c1 * __cse_10
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_op_b_7!(gx3b, ux_helm_apply_c1, __cse_11, c_helm_apply_c1)
            begin
                ux_helm_apply_c1b = ux_helm_apply_c1b + __cse_8 * __cse_11
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_op_b_8!(uy_helm_apply_c1, __cse_11, gy3b, c_helm_apply_c1)
            begin
                uy_helm_apply_c1b = uy_helm_apply_c1b + __cse_9 * __cse_11
                w_helm_apply_c1 = pop!(w_helm_apply_c1_stack)
                __oldb_1 = w_helm_apply_c1b
                w_helm_apply_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_op_b_9!(__inl_helm_apply_1_2b, __oldb_1, area3, c_helm_apply_c1, area3b, __inl_helm_apply_1_2)
            CUDA.@allowscalar begin
                    uy_helm_apply_c1 = pop!(uy_helm_apply_c1_stack)
                    __oldb_1 = uy_helm_apply_c1b
                    uy_helm_apply_c1b = 0.0
                    __cse_12 = u[n1_helm_apply_c1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_op_b_10!(__cse_12, __oldb_1, gy3b, c_helm_apply_c1, ub, n1_helm_apply_c1, __cse_9)
            CUDA.@allowscalar begin
                    __cse_13 = u[n2_helm_apply_c1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_op_b_11!(__cse_13, __oldb_1, gy3b, c_helm_apply_c1, ub, __cse_5, n2_helm_apply_c1)
            CUDA.@allowscalar begin
                    __cse_14 = u[n3_helm_apply_c1]
                end
            @cuda threads = 1 blocks = 1 cuda_glue_root_op_b_12!(__oldb_1, gy3b, __cse_14, c_helm_apply_c1, ub, n3_helm_apply_c1, __cse_1)
            begin
                ux_helm_apply_c1 = pop!(ux_helm_apply_c1_stack)
                __oldb_1 = ux_helm_apply_c1b
                ux_helm_apply_c1b = 0.0
            end
            @cuda threads = 1 blocks = 1 cuda_glue_root_op_b_13!(__cse_12, gx3b, __oldb_1, c_helm_apply_c1, ub, n1_helm_apply_c1, __cse_8, __cse_13, __cse_4, n2_helm_apply_c1, __cse_14, n3_helm_apply_c1, __cse_0)
        end
    end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(1 - __inl_helm_apply_1_10, -1) + 1, nthread_per_block)) cuda_kernel_root_op_b_2!(__inl_helm_apply_1_1, __inl_helm_apply_1_10, __inl_helm_apply_1_1b, m3, m3b, outb, u, ub)
    begin
        @cuda threads = 1 blocks = 1 cuda_glue_root_op_b_14!(__inl_helm_apply_1_2b, abb, __inl_helm_apply_1_1b)
    end
    return nothing
end

function root_op_cuda(ab, u, c2v3, area3, gx3, gy3, m3, out)
    nthread_per_block = 256
    CUDA.@allowscalar begin
            __inl_helm_apply_1_1 = ab[1]
            __inl_helm_apply_1_2 = ab[2]
            __inl_helm_apply_1_9 = 29056
            __inl_helm_apply_1_10 = 14904
        end
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_helm_apply_1_10 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_op_1!(__inl_helm_apply_1_1, __inl_helm_apply_1_10, m3, out, u)
    @cuda threads = nthread_per_block blocks = max(1, Base.cld(div(__inl_helm_apply_1_9 - 1, 1) + 1, nthread_per_block)) cuda_kernel_root_op_2!(__inl_helm_apply_1_2, __inl_helm_apply_1_9, area3, c2v3, gx3, gy3, out, u)
    return nothing
end
