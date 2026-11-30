# Phase 6: adjoint of the time step (fixed-point adjoint of the linear solves) against central finite differences.
using Test, LinearAlgebra, Random
using VKDMG

const ROOT = joinpath(@__DIR__, "..")
const H = 0.5
parab(x, y) = 4 * y * (H - y) / H^2
ramp(t, T) = t >= T ? 1.0 : sin(0.5 * pi * t / T)^2

# the step is differentiated at a state that has evolved for a few steps, so that every term is active
function prepared(nlev)
    c = setup_case(joinpath(ROOT, "configs", "poiseuille.yaml"); nlev = nlev, vel_markers = (1, 3, 4), p_markers = (2,), inflow = parab, name = "t6_$(nlev)")
    init_state!(c; amp = 0.0)
    advance!(c, 12; nu = 0.1, dt = 0.01, amp_of = t -> ramp(t, 0.2), cstab = 0.05)
    # a perturbation of the state in the interior makes the state non-smooth, which exercises the convection
    Random.seed!(7)
    F = c.h.L - 1
    for v in 1:c.h.nv[end]
        c.D["ux"][v] += 1e-2 * randn() * (1 - c.D["x$(F)"][v] / 2.0); c.D["uy"][v] += 1e-2 * randn()
    end
    for v in c.D["lv$(F)"]   # keep the Dirichlet values
        c.D["ux"][v] = c.D["uxo"][v]; c.D["uy"][v] = c.D["uyo"][v]
    end
    return c
end

function objective(c, prm, ctl, wx, wy, wp)
    step_call!(c, prm, ctl)
    return dot(wx, c.D["unx"]) + dot(wy, c.D["uny"]) + dot(wp, c.D["pn"])
end

@testset "phase 6: step adjoint against finite differences" begin
    c = prepared(2)
    ctl = merge(default_controls(), (rtol = 1e-14, atol = 1e-16, maxit = 400))
    n = c.h.nv[end]
    Random.seed!(11)
    wx, wy, wp = randn(n), randn(n), randn(n)
    prm0 = make_prm(; nu = 0.1, dt = 0.01, amp = 1.0, cstab = 0.05)
    A = load_step_adjoint(c)
    sh = step_adjoint!(A, c, copy(prm0), ctl; seeds = Dict("unxb" => wx, "unyb" => wy, "pnb" => wp))
    println("adjoint of the step: prmb = ", sh["prmb"])
    # parameters: nu (1), dt (2), amp (8), cstab (10)
    for (k, name, h) in ((1, "nu", 1e-5), (2, "dt", 1e-7), (8, "amp", 1e-5), (10, "cstab", 1e-5))
        pp = copy(prm0); pp[k] += h; pm = copy(prm0); pm[k] -= h
        fd = (objective(c, pp, ctl, wx, wy, wp) - objective(c, pm, ctl, wx, wy, wp)) / (2h)
        ad = sh["prmb"][k]
        println("  d/d$(name): adjoint ", ad, "  finite difference ", fd, "  relative difference ", abs(ad - fd) / abs(fd))
        @test abs(ad - fd) <= 1e-5 * abs(fd) + 1e-9
    end
    # state: random direction in ux, uy, p
    for (nm, bnm) in (("ux", "uxb"), ("uy", "uyb"), ("p", "pb"), ("uxo", "uxob"))
        d = randn(n); h = 1e-6
        x0 = copy(c.D[nm])
        c.D[nm] .= x0 .+ h .* d; jp = objective(c, copy(prm0), ctl, wx, wy, wp)
        c.D[nm] .= x0 .- h .* d; jm = objective(c, copy(prm0), ctl, wx, wy, wp)
        c.D[nm] .= x0
        fd = (jp - jm) / (2h); ad = dot(sh[bnm], d)
        println("  direction in $(nm): adjoint ", ad, "  finite difference ", fd, "  relative difference ", abs(ad - fd) / abs(fd))
        @test abs(ad - fd) <= 1e-5 * abs(fd) + 1e-9
    end
end

@testset "phase 6: shape sensitivity through the geometry root" begin
    c = prepared(2)
    ctl = merge(default_controls(), (rtol = 1e-14, atol = 1e-16, maxit = 400))
    n = c.h.nv[end]
    Random.seed!(21)
    wx, wy, wp = randn(n), randn(n), randn(n)
    prm0 = make_prm(; nu = 0.1, dt = 0.01, amp = 1.0, cstab = 0.05)
    A = load_step_adjoint(c); G = load_geometry_adjoint(c)
    sh = step_adjoint!(A, c, copy(prm0), ctl; seeds = Dict("unxb" => wx, "unyb" => wy, "pnb" => wp))
    seeds = Dict{String,Any}(k => v for (k, v) in sh if startswith(k, "area") || startswith(k, "gx") || startswith(k, "gy") || startswith(k, "m") && !startswith(k, "maxit") || startswith(k, "kd"))
    gs = geometry_adjoint!(G, c; seeds = seeds)
    x0 = copy(c.D["x0"]); y0 = copy(c.D["y0"])
    # smooth displacement of the coarse mesh that leaves the boundary lines in place: scales the interior only
    Lx = 2.0; Hh = 0.5
    dx = 0.05 .* sin.(pi .* x0 ./ Lx) .* sin.(2pi .* y0 ./ Hh) .* (y0 .> 1e-9) .* (y0 .< Hh - 1e-9) .* (x0 .> 1e-9) .* (x0 .< Lx - 1e-9)
    dy = 0.03 .* sin.(2pi .* x0 ./ Lx) .* sin.(pi .* y0 ./ Hh) .* (y0 .> 1e-9) .* (y0 .< Hh - 1e-9) .* (x0 .> 1e-9) .* (x0 .< Lx - 1e-9)
    function Jof(h)
        c.D["x0"] .= x0 .+ h .* dx; c.D["y0"] .= y0 .+ h .* dy
        geometry!(c)
        return objective(c, copy(prm0), ctl, wx, wy, wp)
    end
    for h in (1e-4, 1e-5)
        fd = (Jof(h) - Jof(-h)) / (2h)
        ad = dot(gs["x0b"], dx) + dot(gs["y0b"], dy)
        println("  shape direction, h = $h: adjoint ", ad, "  finite difference ", fd, "  relative difference ", abs(ad - fd) / abs(fd))
        @test abs(ad - fd) <= 1e-5 * abs(fd) + 1e-9
    end
    c.D["x0"] .= x0; c.D["y0"] .= y0; geometry!(c)
end

@testset "phase 6: reverse sweep over several steps" begin
    c = prepared(2)
    ctl = merge(default_controls(), (rtol = 1e-14, atol = 1e-16, maxit = 400))
    n = c.h.nv[end]
    Random.seed!(31)
    wx, wy, wp = randn(n), randn(n), randn(n)
    N = 4
    prms = [make_prm(; nu = 0.1, dt = 0.01, amp = 1.0 + 0.1 * k, cstab = 0.05) for k in 1:N]
    names = ("ux", "uy", "p", "uxo", "uyo")
    s0 = Dict(nm => copy(c.D[nm]) for nm in names)
    function J(prms_, s0_)
        for nm in names
            copyto!(c.D[nm], s0_[nm])
        end
        for k in 1:N
            step_call!(c, prms_[k], ctl); rotate_state!(c)
        end
        return dot(wx, c.D["ux"]) + dot(wy, c.D["uy"]) + dot(wp, c.D["p"])
    end
    A = load_step_adjoint(c)
    for nm in names
        copyto!(c.D[nm], s0[nm])
    end
    lam, gprm, geo = unsteady_adjoint!(A, c, prms, ctl, Dict("ux" => wx, "uy" => wy, "p" => wp))
    # viscosity common to all steps
    h = 1e-5
    pp = [copy(p) for p in prms]; pm = [copy(p) for p in prms]
    for k in 1:N
        pp[k][1] += h; pm[k][1] -= h
    end
    fd = (J(pp, s0) - J(pm, s0)) / (2h); ad = sum(g[1] for g in gprm)
    println("  d/dnu over $N steps: adjoint ", ad, "  finite difference ", fd, "  relative difference ", abs(ad - fd) / abs(fd))
    @test abs(ad - fd) <= 1e-5 * abs(fd)
    # amplitude of the inflow at the first step only
    pp = [copy(p) for p in prms]; pm = [copy(p) for p in prms]
    pp[1][8] += h; pm[1][8] -= h
    fd = (J(pp, s0) - J(pm, s0)) / (2h); ad = gprm[1][8]
    println("  d/damp of step 1: adjoint ", ad, "  finite difference ", fd, "  relative difference ", abs(ad - fd) / abs(fd))
    @test abs(ad - fd) <= 1e-5 * abs(fd)
    # initial state
    Random.seed!(5)
    for nm in ("ux", "p", "uxo")
        d = randn(n); s1 = deepcopy(s0); s2 = deepcopy(s0)
        s1[nm] .+= h .* d; s2[nm] .-= h .* d
        fd = (J(prms, s1) - J(prms, s2)) / (2h); ad = dot(lam[nm], d)
        println("  initial state $(nm): adjoint ", ad, "  finite difference ", fd, "  relative difference ", abs(ad - fd) / abs(fd))
        @test abs(ad - fd) <= 1e-5 * abs(fd)
    end
end

@testset "phase 6: the gradient does not depend on the cycles of the solves" begin
    c = prepared(2)
    n = c.h.nv[end]
    Random.seed!(41)
    wx, wy, wp = randn(n), randn(n), randn(n)
    prm0 = make_prm(; nu = 0.1, dt = 0.01, amp = 1.0, cstab = 0.05)
    A = load_step_adjoint(c)
    grads = Dict()
    for (label, rtol) in (("tight", 1e-14), ("loose", 1e-7))
        ctl = merge(default_controls(), (rtol = rtol, atol = 1e-16, maxit = 400))
        sh = step_adjoint!(A, c, copy(prm0), ctl; seeds = Dict("unxb" => wx, "unyb" => wy, "pnb" => wp))
        grads[label] = (sh["prmb"], sh["uxb"], c.D["nitp"][1])
    end
    dprm = norm(grads["tight"][1] - grads["loose"][1]) / norm(grads["tight"][1])
    dux = norm(grads["tight"][2] - grads["loose"][2]) / norm(grads["tight"][2])
    println("  cycles of the pressure solve: tight ", Int(grads["tight"][3]), " loose ", Int(grads["loose"][3]))
    println("  relative change of the gradient between rtol 1e-14 and 1e-7: prmb ", dprm, ", uxb ", dux)
    @test dprm < 1e-5
    @test dux < 1e-5
end
