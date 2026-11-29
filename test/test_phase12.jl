using Test, LinearAlgebra, Writer
using VKDMG
import Writer: load_hierarchy

const ROOT = joinpath(@__DIR__, "..")
cfg(n) = joinpath(ROOT, "configs", n * ".yaml")

@testset "phase 1: data layer" begin
    for name in ("poiseuille", "dfg_channel", "poisson_square")
        h = load_hier(cfg(name))
        box = prod(h.box)
        obstacle = name == "poiseuille" ? 0.0 : (name == "dfg_channel" ? 0.00785398 : 0.0706858)
        c = setup_case(cfg(name); name = "t1_" * name)
        for k in 0:h.L-1
            # areas sum to the area of the domain (the polygon of the obstacle is a little smaller than the disk)
            A = sum(c.D["area$(k)"])
            @test isapprox(A, box - obstacle; rtol = 0.03)
            @test A ≈ sum(c.D["m$(k)"]) rtol = 1e-13
            # midpoint rule: fine coordinates are the means of the parents
            if k > 0
                p = h.par[k+1]
                xm = 0.5 .* (h.x[k][p[:, 1]] .+ h.x[k][p[:, 2]])
                @test maximum(abs.(xm .- h.x[k+1])) < 1e-14
            end
            @test length(unique(c.lv[k+1])) == length(c.lv[k+1])
            @test length(unique(c.lp[k+1])) == length(c.lp[k+1])
            @test !isempty(c.lp[k+1])
        end
        for k in 1:h.L-1
            @test h.nc[k+1] == 4 * h.nc[k]
        end
        # the area of the mesh does not change with the level (frozen boundary)
        @test all(isapprox.(sum(c.D["area0"]), [sum(c.D["area$(k)"]) for k in 0:h.L-1]; rtol = 1e-12))
    end
end

@testset "phase 2: geometry and operators" begin
    c = setup_case(cfg("dfg_channel"); nlev = 3, name = "t2")
    lv = load_hierarchy(cfg("dfg_channel"))
    for k in 0:2
        m = lv[k+1]
        # kernel geometry equals the arrays of Writer
        @test maximum(abs.(c.D["area$(k)"] .- m.cellVol) ./ m.cellVol) < 1e-12
        @test maximum(abs.(c.D["m$(k)"] .- m.vertexVol) ./ m.vertexVol) < 1e-12
        gxw = -m.cvn[:, :, 1] ./ (2 .* m.cellVol)
        gyw = -m.cvn[:, :, 2] ./ (2 .* m.cellVol)
        @test maximum(abs.(c.D["gx$(k)"] .- gxw) .* c.D["area$(k)"] .* 2) < 1e-12
        @test maximum(abs.(c.D["gy$(k)"] .- gyw) .* c.D["area$(k)"] .* 2) < 1e-12
    end
    # operators on the finest of the three levels
    k = 2
    D = c.D
    x, y = D["x$(k)"], D["y$(k)"]
    n = length(x); nc = c.h.nc[k+1]
    M = D["m$(k)"]
    interior = findall(==(0), c.h.mk[k+1])
    args = (D["c2v$(k)"], D["area$(k)"], D["gx$(k)"], D["gy$(k)"])
    kern(f, a...) = Base.invokelatest(getfield(c.mod, f), a...)
    # K of a linear field is zero at interior vertices
    u = 2 .* x .+ 3 .* y; r = zeros(n)
    kern(:helm_apply, 0.0, 1.0, u, args..., M, nc, n, r)
    @test maximum(abs.(r[interior])) < 1e-12
    # mass part
    kern(:helm_apply, 2.0, 0.0, u, args..., M, nc, n, r)
    @test r ≈ 2 .* M .* u
    # weak gradient of a linear field is m times the gradient
    qx = zeros(n); qy = zeros(n)
    kern(:grad_apply, x .+ 2 .* y, args..., nc, n, qx, qy)
    @test maximum(abs.(qx ./ M .- 1)) < 1e-12
    @test maximum(abs.(qy ./ M .- 2)) < 1e-12
    # weak divergence of a linear field
    dv = zeros(n)
    kern(:div_apply, 2 .* x .- y, x .+ 3 .* y, args..., nc, n, dv)
    @test maximum(abs.(dv ./ M .- 5)) < 1e-12
    # convection of a constant field is zero
    cx = zeros(n); cy = zeros(n)
    one_ = ones(n)
    kern(:conv_apply, one_, 0.5 .* one_, 2 .* one_, one_, args..., 0.0, 1e-12, nc, n, cx, cy)
    @test maximum(abs.(cx)) < 1e-12 && maximum(abs.(cy)) < 1e-12
    # convection of a linear field by a constant w is exact: (w . grad) u
    kern(:conv_apply, one_, 0.5 .* one_, x, y, args..., 0.0, 1e-12, nc, n, cx, cy)
    @test maximum(abs.(cx ./ M .- 1)) < 1e-12
    @test maximum(abs.(cy ./ M .- 0.5)) < 1e-12
end
