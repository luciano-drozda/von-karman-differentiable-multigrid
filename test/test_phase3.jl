using Test, LinearAlgebra
using VKDMG

const ROOT = joinpath(@__DIR__, "..")
cfg(n) = joinpath(ROOT, "configs", n * ".yaml")

# V-cycle residual reduction per cycle, from a random start. maxit = 1 gives exactly one cycle per call.
function cycle_factor(c, a, b, f, ncyc; ctl = default_controls())
    n = length(f)
    u = zeros(n)
    u .= 0.0
    # random start with zero at Dirichlet vertices
    u .= sin.(1:n) .* 0.3
    u[c.D["lp$(c.h.L-1)"]] .= 0.0
    ctl1 = merge(ctl, (maxit = 1, rtol = 1e-30))
    r0 = residual_norm(c, :p, a, b, u, f)
    hist = Float64[r0]
    for _ in 1:ncyc
        solve!(c, :p, a, b, u, f, ctl1)
        push!(hist, residual_norm(c, :p, a, b, u, f))
    end
    # factor from the last cycles, where the start vector has no more effect
    return (hist[end] / hist[end-4])^(1 / 4), hist
end

@testset "phase 3: multigrid" begin
    @testset "Galerkin product equals the rediscretized Laplace operator" begin
        c = setup_case(cfg("dfg_channel"); nlev = 2, name = "t3g")
        # P from the parents, dense for the small levels
        D = c.D
        nc, nf = c.h.nv[1], c.h.nv[2]
        P = zeros(nf, nc)
        for i in 1:nf
            P[i, D["par1"][i, 1]] += 0.5
            P[i, D["par1"][i, 2]] += 0.5
        end
        function dense(k)
            n = c.h.nv[k+1]
            A = zeros(n, n)
            e = zeros(n); y = zeros(n)
            for j in 1:n
                e .= 0.0; e[j] = 1.0
                Base.invokelatest(c.mod.helm_apply, 0.0, 1.0, e, D["c2v$(k)"], D["area$(k)"], D["gx$(k)"], D["gy$(k)"], D["m$(k)"], c.h.nc[k+1], n, y)
                A[:, j] .= y
            end
            return A
        end
        Ac, Af = dense(0), dense(1)
        G = P' * Af * P
        @test maximum(abs.(G .- Ac)) < 1e-11 * maximum(abs.(Ac))
    end

    @testset "Poisson with a manufactured solution (order of convergence)" begin
        Lx, Ly = 2.0, 0.5
        errs = Float64[]
        for nlev in 2:4
            c = setup_case(cfg("poiseuille"); nlev = nlev, p_markers = (1, 2, 3, 4), name = "t3p$(nlev)")
            F = c.h.L - 1
            x, y = c.D["x$(F)"], c.D["y$(F)"]
            uex = sin.(pi .* x ./ Lx) .* sin.(pi .* y ./ Ly)
            f = (pi^2 / Lx^2 + pi^2 / Ly^2) .* uex .* c.D["m$(F)"]
            u = zeros(length(x))
            nit = solve!(c, :p, 0.0, 1.0, u, f)
            push!(errs, sqrt(sum(c.D["m$(F)"] .* (u .- uex) .^ 2)))
            @test nit < 60
            @test residual_norm(c, :p, 0.0, 1.0, u, f) < 1e-8 * norm(f)
        end
        orders = log2.(errs[1:end-1] ./ errs[2:end])
        println("Poisson L2 errors ", errs, " orders ", orders)
        @test all(orders .> 1.8)
    end

    @testset "V-cycle factor" begin
        for (name, nlev, markers) in (("poisson_square", 4, (1, 2, 3, 4, 10)), ("dfg_channel", 4, (1, 2, 3, 4, 10)), ("poiseuille", 4, (1, 2, 3, 4)))
            c = setup_case(cfg(name); nlev = nlev, p_markers = markers, name = "t3f_" * name)
            F = c.h.L - 1
            f = ones(c.h.nv[end]) .* c.D["m$(F)"]
            f[c.D["lp$(F)"]] .= 0.0
            fac, _ = cycle_factor(c, 0.0, 1.0, f, 14)
            println(name, " V-cycle factor (Chebyshev smoother of the default controls, one application each side): ", round(fac, digits = 3))
            @test fac < 0.35
            # the Helmholtz system of a velocity step: a = c0/dt with dt = 2.5e-4
            fac2, _ = cycle_factor(c, 1.5 / 2.5e-4, 1e-3, f, 8)
            println("   Helmholtz factor: ", round(fac2, digits = 4))
            @test fac2 < 0.35
        end
    end
end
