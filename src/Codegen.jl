# Codegen.jl: write the STADE input files. The V-cycle, the geometry root and the step root are
# generated with literal level sizes, like Writer writes its mesh programs. Every loop then has a
# constant trip count, so STADE sizes its stacks in closed form.

const KERNEL_DIR = joinpath(@__DIR__, "..", "kernels")

# Split the kernel files into function blocks. A function ends with `end` in column 0.
function kernel_library()
    lib = Dict{String,String}()
    for f in sort(readdir(KERNEL_DIR; join = true))
        endswith(f, ".jl") || continue
        txt = read(f, String)
        for m in eachmatch(r"((?:^#[^\n]*\n)*)^function (\w+)\(.*?^end\n"ms, txt)
            lib[String(m.captures[2])] = String(m.match)
        end
    end
    return lib
end

# Names of the library functions that a text calls.
function called_kernels(txt::AbstractString, lib)
    names = String[]
    for n in keys(lib)
        occursin(Regex("\\b" * n * "\\("), txt) && push!(names, n)
    end
    return names
end

# The root text plus every kernel it needs, directly or not. The root comes last.
function assemble(root::AbstractString, lib)
    needed = Set{String}()
    todo = called_kernels(root, lib)
    while !isempty(todo)
        n = pop!(todo)
        n in needed && continue
        push!(needed, n)
        append!(todo, called_kernels(lib[n], lib))
    end
    return join([lib[n] for n in sort(collect(needed))], "\n") * "\n" * root
end

lvl_arrays(k; par = true) = vcat(["c2v$(k)", "area$(k)", "gx$(k)", "gy$(k)", "m$(k)", "kd$(k)", "dg$(k)", "lst$(k)", "r$(k)", "e$(k)", "u$(k)", "f$(k)"], (par && k > 0) ? ["par$(k)"] : String[])

# V-cycle solver for (a M + b K) u = f on all levels. Level 0 is the coarsest.
# nv, nc: sizes of the levels. nb: length of the Dirichlet list of each level.
function gen_mg_solve(name, nv::Vector{Int}, nc::Vector{Int}, nb::Vector{Int})
    L = length(nv)
    F = L - 1
    io = IOBuffer()
    args = ["a", "b", "omega", "nu1", "nu2", "ncs", "rtol", "maxit"]
    for k in 0:F
        append!(args, lvl_arrays(k))
    end
    append!(args, ["rnv", "niter"])
    println(io, "# $(name)(", join(args, ", "), ")")
    println(io, "#")
    println(io, "# Multigrid V-cycles for (a M + b K) u = f with Dirichlet vertices. The cycles repeat in a counted loop")
    println(io, "# with a guard, until the squared residual at the finest level is at most rtol^2 times the squared norm of f.")
    println(io, "# Level 0 is the coarsest level and level $(F) is the finest. The finest u holds the first guess and the result.")
    println(io, "#")
    println(io, "# a, b: weights of the mass and the stiffness term; omega: Jacobi weight")
    println(io, "# nu1, nu2: sweeps before and after the coarse correction; ncs: sweeps on the coarsest level")
    println(io, "# rtol: relative tolerance; maxit: cap on the cycles")
    println(io, "# c2v, area, gx, gy, m, kd: geometry of each level; par: parents of the vertices of each level above 0")
    println(io, "# dg, r, e: scratch arrays of each level; lst: Dirichlet vertices of each level")
    println(io, "# u, f: solution and right-hand side of each level (only the finest ones are used on entry)")
    println(io, "# rnv: length-1 scratch for the norms; niter: length-1 output, number of cycles done")
    println(io, "function $(name)(", join(args, ", "), ")")
    println(io, "    # diagonal of the matrix on every level")
    for k in 0:F
        println(io, "    diag_set(a, b, m$(k), kd$(k), $(nv[k+1]), dg$(k))")
    end
    println(io, "    # the right-hand side has no meaning at a Dirichlet vertex")
    println(io, "    zero_at(f$(F), lst$(F), $(nb[F+1]))")
    println(io, "    sqnorm_set(f$(F), $(nv[F+1]), rnv)")
    println(io, "    tolsq = rtol * rtol * rnv[1] + 1.0e-60")
    println(io, "    residual_set(a, b, u$(F), f$(F), c2v$(F), area$(F), gx$(F), gy$(F), m$(F), lst$(F), $(nb[F+1]), $(nc[F+1]), $(nv[F+1]), r$(F))")
    println(io, "    sqnorm_set(r$(F), $(nv[F+1]), rnv)")
    println(io, "    rn = rnv[1]")
    println(io, "    niter[1] = 0.0")
    println(io, "    for kk = 1:maxit")
    println(io, "        if rn > tolsq")
    cnt = 0
    nxt() = (cnt += 1; cnt)
    sweep(k) = "jacobi_sweep(a, b, omega, u$(k), f$(k), r$(k), dg$(k), c2v$(k), area$(k), gx$(k), gy$(k), m$(k), lst$(k), $(nb[k+1]), $(nc[k+1]), $(nv[k+1]))"
    # down leg
    for k in F:-1:1
        println(io, "            # level $(k): pre-smooth, residual, restrict to level $(k-1)")
        println(io, "            for sa$(nxt()) = 1:nu1")
        println(io, "                ", sweep(k))
        println(io, "            end")
        println(io, "            residual_set(a, b, u$(k), f$(k), c2v$(k), area$(k), gx$(k), gy$(k), m$(k), lst$(k), $(nb[k+1]), $(nc[k+1]), $(nv[k+1]), r$(k))")
        println(io, "            restrict_to(r$(k), par$(k), $(nv[k+1]), $(nv[k]), f$(k-1))")
        println(io, "            zero_at(f$(k-1), lst$(k-1), $(nb[k]))")
        println(io, "            fill_zero(u$(k-1), $(nv[k]))")
    end
    println(io, "            # coarsest level: fixed number of sweeps")
    println(io, "            for sb$(nxt()) = 1:ncs")
    println(io, "                ", sweep(0))
    println(io, "            end")
    # up leg
    for k in 1:F
        println(io, "            # level $(k): prolong the correction, post-smooth")
        println(io, "            prolong_set(u$(k-1), par$(k), $(nv[k+1]), e$(k))")
        println(io, "            zero_at(e$(k), lst$(k), $(nb[k+1]))")
        println(io, "            add_to(u$(k), e$(k), $(nv[k+1]))")
        println(io, "            for sc$(nxt()) = 1:nu2")
        println(io, "                ", sweep(k))
        println(io, "            end")
    end
    println(io, "            # residual at the finest level and its squared norm")
    println(io, "            residual_set(a, b, u$(F), f$(F), c2v$(F), area$(F), gx$(F), gy$(F), m$(F), lst$(F), $(nb[F+1]), $(nc[F+1]), $(nv[F+1]), r$(F))")
    println(io, "            sqnorm_set(r$(F), $(nv[F+1]), rnv)")
    println(io, "            rn = rnv[1]")
    println(io, "            niter[1] = niter[1] + 1.0")
    println(io, "        end")
    println(io, "    end")
    println(io, "    return nothing")
    println(io, "end")
    return String(take!(io))
end

# Argument names of the geometry root.
function geo_argnames(L)
    args = String[]
    for k in 0:L-1
        append!(args, ["x$(k)", "y$(k)", "c2v$(k)", "area$(k)", "gx$(k)", "gy$(k)", "m$(k)", "kd$(k)"])
        k > 0 && push!(args, "par$(k)")
    end
    return args
end

# Geometry of all levels from the coordinates of level 0.
function gen_root_geometry(nv::Vector{Int}, nc::Vector{Int}; name = "root_geometry")
    L = length(nv)
    args = String[]
    for k in 0:L-1
        append!(args, ["x$(k)", "y$(k)", "c2v$(k)", "area$(k)", "gx$(k)", "gy$(k)", "m$(k)", "kd$(k)"])
        k > 0 && push!(args, "par$(k)")
    end
    io = IOBuffer()
    println(io, "# $(name)(", join(args, ", "), ")")
    println(io, "#")
    println(io, "# Coordinates of the finer levels (midpoints), then area, basis gradients, lumped mass and stiffness diagonal of every level.")
    println(io, "# The coordinates x0 and y0 of the coarsest level are the active inputs.")
    println(io, "#")
    println(io, "# x, y: vertex coordinates of each level (level 0 is input, the others are output)")
    println(io, "# c2v: cell vertices of each level; par: parents of the vertices of each level above 0")
    println(io, "# area, gx, gy: cell area and basis gradients; m: lumped mass; kd: stiffness diagonal")
    println(io, "function $(name)(", join(args, ", "), ")")
    for k in 0:L-1
        if k > 0
            println(io, "    midpoints(x$(k-1), y$(k-1), par$(k), $(nv[k+1]), x$(k), y$(k))")
        end
        println(io, "    geom_cells(x$(k), y$(k), c2v$(k), $(nc[k+1]), area$(k), gx$(k), gy$(k))")
        println(io, "    lumped_mass(c2v$(k), area$(k), $(nc[k+1]), $(nv[k+1]), m$(k))")
        println(io, "    stiff_diag(c2v$(k), area$(k), gx$(k), gy$(k), $(nc[k+1]), $(nv[k+1]), kd$(k))")
    end
    println(io, "    return nothing")
    println(io, "end")
    return String(take!(io))
end

# One time step. prm = [nu, dt, c0, c1, c2, e1, e2, amp, chi, cstab, epsv].
# nbv, nbp: lengths of the velocity and pressure Dirichlet lists of each level.
function gen_root_step(nv::Vector{Int}, nc::Vector{Int}, nbv::Vector{Int}, nbp::Vector{Int}; name = "root_step")
    L = length(nv)
    F = L - 1
    levargs = String[]
    for k in 0:F
        append!(levargs, ["c2v$(k)", "area$(k)", "gx$(k)", "gy$(k)", "m$(k)", "kd$(k)", "dg$(k)", "lv$(k)", "lp$(k)", "r$(k)", "e$(k)"])
        # the finest u and f are the arrays sx, fx, phi, fp of the step
        k < F && append!(levargs, ["u$(k)", "f$(k)"])
        k > 0 && push!(levargs, "par$(k)")
    end
    args = vcat(["prm", "omega", "nu1", "nu2", "ncs", "rtol", "maxit"], levargs,
        ["vbx", "vby", "ux", "uy", "p", "uxo", "uyo", "unx", "uny", "pn",
         "wx", "wy", "cvx", "cvy", "gpx", "gpy", "fx", "fy", "sx", "sy", "dv", "phi", "fp", "qx", "qy", "rnv", "niter"])
    # the arguments of a call to the solver. The finest u and f are replaced by the arrays of the field.
    function mgcall(mgname, which, ufield, ffield, nit)
        a = String[]
        for k in 0:F
            for s in lvl_arrays(k)
                s2 = s
                if s == "lst$(k)"
                    s2 = which == :v ? "lv$(k)" : "lp$(k)"
                elseif k == F && s == "u$(k)"
                    s2 = ufield
                elseif k == F && s == "f$(k)"
                    s2 = ffield
                end
                push!(a, s2)
            end
        end
        return "$(mgname)(" * join(vcat(which == :v ? ["a_v", "b_v"] : ["0.0", "1.0"], ["omega", "nu1", "nu2", "ncs", "rtol", "maxit"], a, ["rnv", nit]), ", ") * ")"
    end
    io = IOBuffer()
    println(io, "# $(name)(", join(args, ", "), ")")
    println(io, "#")
    println(io, "# One time step of the incompressible Navier-Stokes equations with the incremental pressure-correction method:")
    println(io, "# BDF2 in time, extrapolated skew-symmetric convection, P1 elements, multigrid solves for the velocity and the pressure correction.")
    println(io, "# The coefficients of the first step (backward Euler) are inputs, so no branch on the step number is needed.")
    println(io, "#")
    println(io, "# prm: [nu, dt, c0, c1, c2, e1, e2, amp, chi, cstab, epsv] with the viscosity, the time step, the BDF2 weights,")
    println(io, "#      the extrapolation weights, the inflow amplitude, the rotational switch (0 or 1), the streamline weight and a small number")
    println(io, "# omega, nu1, nu2, ncs, rtol, maxit: controls of the multigrid solver")
    println(io, "# c2v, area, gx, gy, m, kd, par: geometry of each level (outputs of root_geometry)")
    println(io, "# dg, r, e, u, f: scratch arrays of each level; lv, lp: Dirichlet vertices for the velocity and the pressure correction")
    println(io, "# vbx, vby: unit-amplitude Dirichlet values of the velocity at the vertices of the list lv of the finest level")
    println(io, "# ux, uy, p: velocity and pressure at step n; uxo, uyo: velocity at step n-1")
    println(io, "# unx, uny, pn: outputs, velocity and pressure at step n+1")
    println(io, "# wx ... qy: scratch arrays of the finest level; rnv: length-1 scratch; niter: length-2 output, cycles of the solves")
    println(io, "function $(name)(", join(args, ", "), ")")
    println(io, "    nu = prm[1]")
    println(io, "    dt = prm[2]")
    println(io, "    c0 = prm[3]")
    println(io, "    c1 = prm[4]")
    println(io, "    c2 = prm[5]")
    println(io, "    e1 = prm[6]")
    println(io, "    e2 = prm[7]")
    println(io, "    amp = prm[8]")
    println(io, "    chi = prm[9]")
    println(io, "    cstab = prm[10]")
    println(io, "    epsv = prm[11]")
    println(io, "    a_v = c0 / dt")
    println(io, "    b_v = nu")
    n = nv[F+1]
    println(io, "    # extrapolated convecting velocity")
    println(io, "    for i1 = 1:$(n)")
    println(io, "        wx[i1] = e1 * ux[i1] + e2 * uxo[i1]")
    println(io, "        wy[i1] = e1 * uy[i1] + e2 * uyo[i1]")
    println(io, "    end")
    println(io, "    conv_apply(wx, wy, ux, uy, c2v$(F), area$(F), gx$(F), gy$(F), cstab, epsv, $(nc[F+1]), $(n), cvx, cvy)")
    println(io, "    grad_apply(p, c2v$(F), area$(F), gx$(F), gy$(F), $(nc[F+1]), $(n), gpx, gpy)")
    println(io, "    # right-hand side of the tentative velocity and its first guess")
    println(io, "    for i2 = 1:$(n)")
    println(io, "        fx[i2] = m$(F)[i2] / dt * (c1 * ux[i2] + c2 * uxo[i2]) - cvx[i2] - gpx[i2]")
    println(io, "        fy[i2] = m$(F)[i2] / dt * (c1 * uy[i2] + c2 * uyo[i2]) - cvy[i2] - gpy[i2]")
    println(io, "        sx[i2] = ux[i2]")
    println(io, "        sy[i2] = uy[i2]")
    println(io, "    end")
    println(io, "    set_at(sx, lv$(F), vbx, amp, $(nbv[F+1]))")
    println(io, "    set_at(sy, lv$(F), vby, amp, $(nbv[F+1]))")
    println(io, "    # tentative velocity: one multigrid solve for each component")
    println(io, "    ", mgcall("mg_vel", :v, "sx", "fx", "niter[1]"))
    println(io, "    ", mgcall("mg_vel", :v, "sy", "fy", "niter[1]"))
    println(io, "    # pressure correction")
    println(io, "    div_apply(sx, sy, c2v$(F), area$(F), gx$(F), gy$(F), $(nc[F+1]), $(n), dv)")
    println(io, "    for i3 = 1:$(n)")
    println(io, "        fp[i3] = -c0 / dt * dv[i3]")
    println(io, "        phi[i3] = 0.0")
    println(io, "    end")
    println(io, "    ", mgcall("mg_prs", :p, "phi", "fp", "niter[2]"))
    println(io, "    grad_apply(phi, c2v$(F), area$(F), gx$(F), gy$(F), $(nc[F+1]), $(n), qx, qy)")
    println(io, "    # velocity and pressure update")
    println(io, "    for i4 = 1:$(n)")
    println(io, "        unx[i4] = sx[i4] - dt / c0 * qx[i4] / m$(F)[i4]")
    println(io, "        uny[i4] = sy[i4] - dt / c0 * qy[i4] / m$(F)[i4]")
    println(io, "        pn[i4] = p[i4] + phi[i4] - chi * nu * dv[i4] / m$(F)[i4]")
    println(io, "    end")
    println(io, "    set_at(unx, lv$(F), vbx, amp, $(nbv[F+1]))")
    println(io, "    set_at(uny, lv$(F), vby, amp, $(nbv[F+1]))")
    println(io, "    return nothing")
    println(io, "end")
    return String(take!(io)), args
end

# Stage-1 texts of one case: the kernels, the two solvers, the geometry root and the step root.
function gen_case_texts(nv, nc, nbv, nbp)
    lib = copy(kernel_library())
    mgv = gen_mg_solve("mg_vel", nv, nc, nbv)
    mgp = gen_mg_solve("mg_prs", nv, nc, nbp)
    lib["mg_vel"] = mgv
    lib["mg_prs"] = mgp
    geo = gen_root_geometry(nv, nc)
    stp, steparg = gen_root_step(nv, nc, nbv, nbp)
    return (geometry = assemble(geo, lib), step = assemble(stp, lib), steparg = steparg,
            mg_vel = assemble(mgv, lib), mg_prs = assemble(mgp, lib), lib = lib)
end
