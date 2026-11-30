# Phase 6b: adjoint on the cylinder case (DFG channel, 3 levels): the drag after a few steps, its derivative with respect to
# the viscosity, the inflow amplitude and the shape of the cylinder (a smooth displacement of the level-0 mesh around it).
using Test, LinearAlgebra, Random
using VKDMG

const ROOT = joinpath(@__DIR__, "..")
const Hc = 0.41
ramp(t, T) = t >= T ? 1.0 : sin(0.5 * pi * t / T)^2

@testset "phase 6b: adjoint of the drag on the cylinder case" begin
    c = setup_case(joinpath(ROOT, "configs", "dfg_channel.yaml"); nlev = 3, inflow = (x, y) -> 4 * y * (Hc - y) / Hc^2, name = "t6b")
    # the cylinder cases need a smaller time step
    nu, dt = 1e-3, 5e-4
    init_state!(c; amp = 0.0)
    advance!(c, 30; nu = nu, dt = dt, amp_of = t -> 1.5 * ramp(t, 0.05))
    n = c.h.nv[end]
    names = ("ux", "uy", "p", "uxo", "uyo")
    s0 = Dict(nm => copy(c.D[nm]) for nm in names)
    ctl = merge(default_controls(), (rtol = 1e-13, atol = 1e-16, maxit = 300))
    N = 3
    mkprms(nu_, amp) = [make_prm(; nu = nu_, dt = dt, amp = amp, cstab = 0.0) for _ in 1:N]
    prms0 = mkprms(nu, 1.5)
    # objective: drag coefficient Cd = 20 Fx after N steps
    function J(prms, s0_)
        for nm in names
            copyto!(c.D[nm], s0_[nm])
        end
        for k in 1:N
            step_call!(c, prms[k], ctl); rotate_state!(c)
        end
        return 20 * cyl_force(c, prms[1][1])[1]
    end
    FA = load_force_adjoint(c); SA = load_step_adjoint(c); GA = load_geometry_adjoint(c)
    j0 = J(prms0, s0)
    fsh = force_adjoint!(FA, c, nu, (20.0, 0.0))     # c holds the final state
    seed = Dict("ux" => fsh["uxb"], "uy" => fsh["uyb"], "p" => fsh["pb"])
    for nm in names
        copyto!(c.D[nm], s0[nm])
    end
    lam, gprm, geo = unsteady_adjoint!(SA, c, prms0, ctl, seed)
    # the force depends on the geometry and on nu directly, too
    F = c.h.L - 1
    for nm in ("area$(F)b", "gx$(F)b", "gy$(F)b", "m$(F)b")
        geo[nm] = geo[nm] .+ fsh[nm]
    end
    println("  Cd after $N steps = ", j0)
    # viscosity (in the steps and in the force)
    h = 1e-7
    fd = (J(mkprms(nu + h, 1.5), s0) - J(mkprms(nu - h, 1.5), s0)) / (2h)
    ad = sum(g[1] for g in gprm) + fsh["nuvb"][1]
    println("  d Cd/d nu: adjoint ", ad, "  finite difference ", fd, "  relative difference ", abs(ad - fd) / abs(fd))
    @test abs(ad - fd) <= 1e-5 * abs(fd)
    # inflow amplitude, common to the steps
    h = 1e-6
    fd = (J(mkprms(nu, 1.5 + h), s0) - J(mkprms(nu, 1.5 - h), s0)) / (2h)
    ad = sum(g[8] for g in gprm)
    println("  d Cd/d amp: adjoint ", ad, "  finite difference ", fd, "  relative difference ", abs(ad - fd) / abs(fd))
    @test abs(ad - fd) <= 1e-5 * abs(fd)
    # initial state
    Random.seed!(3)
    for nm in ("ux", "p")
        d = randn(n); h = 1e-5; s1 = deepcopy(s0); s2 = deepcopy(s0)
        s1[nm] .+= h .* d; s2[nm] .-= h .* d
        fd = (J(prms0, s1) - J(prms0, s2)) / (2h); ad = dot(lam[nm], d)
        println("  d Cd/d initial $(nm), random direction: adjoint ", ad, "  finite difference ", fd, "  relative difference ", abs(ad - fd) / abs(fd))
        @test abs(ad - fd) <= 1e-5 * abs(fd) + 1e-9
    end
    # shape: smooth displacement of the level-0 mesh around the cylinder (zero beyond 0.19)
    x0 = copy(c.D["x0"]); y0 = copy(c.D["y0"])
    r = hypot.(x0 .- 0.2, y0 .- 0.2)
    bump = exp.(-(r ./ 0.07) .^ 2) .* max.(0.0, 1 .- (r ./ 0.19) .^ 2) .^ 2
    dx = 0.5 .* bump; dy = 0.3 .* bump
    gs = geometry_adjoint!(GA, c; seeds = Dict{String,Any}(k => v for (k, v) in geo))
    ad = dot(gs["x0b"], dx) + dot(gs["y0b"], dy)
    function Jshape(h)
        c.D["x0"] .= x0 .+ h .* dx; c.D["y0"] .= y0 .+ h .* dy
        geometry!(c)
        v = J(prms0, s0)
        return v
    end
    for h in (1e-3, 1e-4)
        fd = (Jshape(h) - Jshape(-h)) / (2h)
        println("  d Cd/d shape (cylinder displaced by ", 0.5h, " in x), h = $h: adjoint ", ad, "  finite difference ", fd, "  relative difference ", abs(ad - fd) / abs(fd))
        @test abs(ad - fd) <= 1e-4 * abs(fd)
    end
    c.D["x0"] .= x0; c.D["y0"] .= y0; geometry!(c)
end
