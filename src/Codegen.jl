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
    self = match(r"^function (\w+)\("m, root)
    todo = filter(n -> self === nothing || n != self.captures[1], called_kernels(root, lib))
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
# nv, nc: sizes of the levels (literal in the text). The lengths nb0 ... nbF of the Dirichlet lists are arguments,
# so that one solver serves the velocity and the pressure correction.
function gen_mg_solve(name, nv::Vector{Int}, nc::Vector{Int}; coarse::Symbol = :dense, fp::Bool = false)
    L = length(nv)
    # fp = true writes the solver for STADE's fixed-point reverse (see gen_root_step): sizes and eigenvalue bounds are named scalars
    # assigned once before the cycles, the initial residual is computed from a copy of the first guess in scratch fields (uq, rq),
    # and the Dirichlet values are restored from that copy at the start of every cycle.
    NV(k) = fp ? "nvl$(k)" : string(nv[k+1])
    NC(k) = fp ? "ncl$(k)" : string(nc[k+1])
    LM(k) = fp ? "lmv$(k)" : "lmax[$(k+1)]"
    F = L - 1
    io = IOBuffer()
    args = ["a", "b", "cdeg", "cratio", "cdeg0", "cratio0", "nu1", "nu2", "ncs", "rtol", "atol", "maxit", "lmax"]
    coarse == :dense && push!(args, "ainv0")
    append!(args, ["nb$(k)" for k in 0:F])
    for k in 0:F
        append!(args, lvl_arrays(k))
    end
    append!(args, fp ? ["uq", "rq", "rnv", "niter"] : ["rnv", "niter"])
    println(io, "# $(name)(", join(args, ", "), ")")
    println(io, "#")
    println(io, "# Multigrid V-cycles for (a M + b K) u = f with Dirichlet vertices. The cycles repeat in a counted loop")
    println(io, "# with a guard, until the squared residual at the finest level is at most rtol^2 times the squared norm of f plus atol^2.")
    println(io, "# Level 0 is the coarsest level and level $(F) is the finest. The finest u holds the first guess and the result.")
    println(io, "#")
    println(io, "# a, b: weights of the mass and the stiffness term")
    println(io, "# cdeg, cratio: degree of the Chebyshev smoother and the ratio of its damped interval; lmax: upper eigenvalue bound of each level")
    println(io, coarse == :dense ? "# ainv0: inverse of the coarsest matrix with unit rows at the Dirichlet vertices (cdeg0, cratio0 and ncs are not used)" : "# cdeg0, cratio0: the same for the coarsest level, where the Chebyshev polynomial damps the whole spectrum; ncs: its applications")
    println(io, "# nu1, nu2: smoother applications before and after the coarse correction")
    println(io, "# rtol, atol: relative and absolute tolerance on the 2-norm of the residual; maxit: cap on the cycles")
    println(io, "# nb0 ... nbF: lengths of the Dirichlet lists of the levels")
    println(io, "# c2v, area, gx, gy, m, kd: geometry of each level; par: parents of the vertices of each level above 0")
    println(io, "# dg, r, e: scratch arrays of each level; lst: Dirichlet vertices of each level")
    println(io, "# u, f: solution and right-hand side of each level (only the finest ones are used on entry)")
    println(io, "# rnv: length-1 scratch for the norms; niter: length-1 output, number of cycles done")
    println(io, "function $(name)(", join(args, ", "), ")")
    if fp
        println(io, "    # sizes of the levels, named so that the solve loop has no literal argument")
        for k in 0:F
            println(io, "    nvl$(k) = $(nv[k+1])")
            println(io, "    ncl$(k) = $(nc[k+1])")
        end
        println(io, "    # eigenvalue bounds, read once before the cycles")
        for k in 0:F
            println(io, "    lmv$(k) = lmax[$(k+1)]")
        end
    end
    println(io, "    # diagonal of the matrix on every level")
    for k in 0:F
        println(io, "    diag_set(a, b, m$(k), kd$(k), $(NV(k)), dg$(k))")
    end
    println(io, "    # the right-hand side has no meaning at a Dirichlet vertex")
    println(io, "    zero_at(f$(F), lst$(F), nb$(F))")
    println(io, "    sqnorm_set(f$(F), $(NV(F)), rnv)")
    println(io, "    tolsq = rtol * rtol * rnv[1] + atol * atol")
    if fp
        println(io, "    # the initial residual only decides whether to run the cycles: it is computed from a copy of the first guess")
        println(io, "    # in scratch fields that the cycles do not overwrite")
        println(io, "    copy_to(u$(F), $(NV(F)), uq)")
        println(io, "    residual_set(a, b, uq, f$(F), c2v$(F), area$(F), gx$(F), gy$(F), m$(F), lst$(F), nb$(F), $(NC(F)), $(NV(F)), rq)")
        println(io, "    sqnorm_set(rq, $(NV(F)), rnv)")
    else
        println(io, "    residual_set(a, b, u$(F), f$(F), c2v$(F), area$(F), gx$(F), gy$(F), m$(F), lst$(F), nb$(F), $(NC(F)), $(NV(F)), r$(F))")
        println(io, "    sqnorm_set(r$(F), $(NV(F)), rnv)")
    end
    println(io, "    rn = rnv[1]")
    println(io, "    niter[1] = 0.0")
    println(io, "    for kk = 1:maxit")
    println(io, "        if rn > tolsq")
    if fp
        println(io, "            # the Dirichlet values are restored from the copy of the first guess, not carried over from the last cycle")
        println(io, "            copy_at(u$(F), lst$(F), uq, nb$(F))")
    end
    cnt = 0
    nxt() = (cnt += 1; cnt)
    sweep(k) = k == 0 ? "cheb_sweep(a, b, $(LM(0)), cratio0, cdeg0, u0, f0, r0, e0, dg0, c2v0, area0, gx0, gy0, m0, lst0, nb0, $(NC(0)), $(NV(0)))" : "cheb_sweep(a, b, $(LM(k)), cratio, cdeg, u$(k), f$(k), r$(k), e$(k), dg$(k), c2v$(k), area$(k), gx$(k), gy$(k), m$(k), lst$(k), nb$(k), $(NC(k)), $(NV(k)))"
    # down leg
    for k in F:-1:1
        println(io, "            # level $(k): pre-smooth, residual, restrict to level $(k-1)")
        println(io, "            for sa$(nxt()) = 1:nu1")
        println(io, "                ", sweep(k))
        println(io, "            end")
        println(io, "            residual_set(a, b, u$(k), f$(k), c2v$(k), area$(k), gx$(k), gy$(k), m$(k), lst$(k), nb$(k), $(NC(k)), $(NV(k)), r$(k))")
        println(io, "            restrict_to(r$(k), par$(k), $(NV(k)), $(NV(k-1)), f$(k-1))")
        println(io, "            zero_at(f$(k-1), lst$(k-1), nb$(k-1))")
        println(io, "            fill_zero(u$(k-1), $(NV(k-1)))")
    end
    if coarse == :dense
        println(io, "            # coarsest level: dense inverse")
        println(io, "            dense_solve(ainv0, f0, u0, $(NV(0)))")
    else
        println(io, "            # coarsest level: Chebyshev polynomial of high degree")
        println(io, "            for sb$(nxt()) = 1:ncs")
        println(io, "                ", sweep(0))
        println(io, "            end")
    end
    # up leg
    for k in 1:F
        println(io, "            # level $(k): prolong the correction, post-smooth")
        println(io, "            prolong_set(u$(k-1), par$(k), $(NV(k)), e$(k))")
        println(io, "            zero_at(e$(k), lst$(k), nb$(k))")
        println(io, "            add_to(u$(k), e$(k), $(NV(k)))")
        println(io, "            for sc$(nxt()) = 1:nu2")
        println(io, "                ", sweep(k))
        println(io, "            end")
    end
    println(io, "            # residual at the finest level and its squared norm")
    println(io, "            residual_set(a, b, u$(F), f$(F), c2v$(F), area$(F), gx$(F), gy$(F), m$(F), lst$(F), nb$(F), $(NC(F)), $(NV(F)), r$(F))")
    println(io, "            sqnorm_set(r$(F), $(NV(F)), rnv)")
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

# The time step is split into three differentiable roots (pre, mid, post) and three linear solves. The solves are
# not differentiated by STADE: their adjoint is another solve with the same matrix (implicit function theorem),
# composed on the host (see Adjoint.jl). prm = [nu, dt, bd0, bd1, bd2, ex1, ex2, amp, chi, cstab, epsv].
# nbv: length of the velocity Dirichlet list of the finest level.

const PRM_DOC = ["# prm: [nu, dt, bd0, bd1, bd2, ex1, ex2, amp, chi, cstab, epsv] with the viscosity, the time step, the BDF2 weights,",
                 "#      the extrapolation weights, the inflow amplitude, the rotational switch (0 or 1), the streamline weight and a small number"]
const PRM_UNPACK = ["    nu = prm[1]", "    dt = prm[2]", "    bd0 = prm[3]", "    bd1 = prm[4]", "    bd2 = prm[5]", "    ex1 = prm[6]", "    ex2 = prm[7]",
                    "    amp = prm[8]", "    chi = prm[9]", "    cstab = prm[10]", "    epsv = prm[11]"]

# Stage 1: right-hand sides of the tentative velocity and the first guesses (with the Dirichlet values).
function gen_root_pre(nv, nc, nbv; name = "root_pre", named::Bool = false)
    F = length(nv) - 1; n = nv[F+1]; ncf = nc[F+1]
    SZ = named ? "nnc, nn" : "$(ncf), $(n)"
    NB = named ? "nnb" : "$(nbv[F+1])"
    args = ["prm", "c2v$(F)", "area$(F)", "gx$(F)", "gy$(F)", "m$(F)", "lv$(F)", "vbx", "vby", "ux", "uy", "p", "uxo", "uyo",
            "fx", "fy", "sx", "sy", "wx", "wy", "cvx", "cvy", "gpx", "gpy"]
    io = IOBuffer()
    println(io, "# $(name)(", join(args, ", "), ")")
    println(io, "#")
    println(io, "# First stage of one time step of the incompressible Navier-Stokes equations (incremental pressure correction, BDF2,")
    println(io, "# extrapolated skew-symmetric convection, P1 elements): right-hand sides fx, fy of the tentative velocity and its first")
    println(io, "# guesses sx, sy, which carry the Dirichlet values.")
    println(io, "#")
    foreach(l -> println(io, l), PRM_DOC)
    println(io, "# c2v, area, gx, gy, m: geometry of the finest level; lv: velocity Dirichlet vertices; vbx, vby: unit-amplitude Dirichlet values")
    println(io, "# ux, uy, p: state at step n; uxo, uyo: velocity at step n-1")
    println(io, "# fx, fy, sx, sy: outputs; wx, wy, cvx, cvy, gpx, gpy: scratch")
    println(io, "function $(name)(", join(args, ", "), ")")
    foreach(l -> println(io, l), PRM_UNPACK)
    named && (println(io, "    nn = $(n)"); println(io, "    nnc = $(ncf)"); println(io, "    nnb = $(nbv[F+1])"))
    println(io, "    # extrapolated convecting velocity")
    println(io, "    for i1 = 1:$(n)")
    println(io, "        wx[i1] = ex1 * ux[i1] + ex2 * uxo[i1]")
    println(io, "        wy[i1] = ex1 * uy[i1] + ex2 * uyo[i1]")
    println(io, "    end")
    println(io, "    conv_apply(wx, wy, ux, uy, c2v$(F), area$(F), gx$(F), gy$(F), cstab, epsv, $(SZ), cvx, cvy)")
    println(io, "    grad_apply(p, c2v$(F), area$(F), gx$(F), gy$(F), $(SZ), gpx, gpy)")
    println(io, "    for i2 = 1:$(n)")
    println(io, "        fx[i2] = m$(F)[i2] / dt * (bd1 * ux[i2] + bd2 * uxo[i2]) - cvx[i2] - gpx[i2]")
    println(io, "        fy[i2] = m$(F)[i2] / dt * (bd1 * uy[i2] + bd2 * uyo[i2]) - cvy[i2] - gpy[i2]")
    println(io, "        sx[i2] = ux[i2]")
    println(io, "        sy[i2] = uy[i2]")
    println(io, "    end")
    println(io, "    set_at(sx, lv$(F), vbx, amp, $(NB))")
    println(io, "    set_at(sy, lv$(F), vby, amp, $(NB))")
    println(io, "    return nothing")
    println(io, "end")
    return String(take!(io)), args
end

# Stage 2: right-hand side of the pressure correction from the tentative velocity.
function gen_root_mid(nv, nc; name = "root_mid", named::Bool = false)
    F = length(nv) - 1; n = nv[F+1]; ncf = nc[F+1]
    SZ = named ? "nnc, nn" : "$(ncf), $(n)"
    args = ["prm", "c2v$(F)", "area$(F)", "gx$(F)", "gy$(F)", "sx", "sy", "dv", "fp", "phi"]
    io = IOBuffer()
    println(io, "# $(name)(", join(args, ", "), ")")
    println(io, "#")
    println(io, "# Second stage of the time step: divergence dv of the tentative velocity, right-hand side fp of the pressure correction,")
    println(io, "# and the first guess phi = 0 of the pressure correction.")
    println(io, "#")
    foreach(l -> println(io, l), PRM_DOC)
    println(io, "# c2v, area, gx, gy: geometry of the finest level; sx, sy: tentative velocity; dv, fp, phi: outputs")
    println(io, "function $(name)(", join(args, ", "), ")")
    foreach(l -> println(io, l), PRM_UNPACK)
    named && (println(io, "    nn = $(n)"); println(io, "    nnc = $(ncf)"))
    println(io, "    div_apply(sx, sy, c2v$(F), area$(F), gx$(F), gy$(F), $(SZ), dv)")
    println(io, "    for i3 = 1:$(n)")
    println(io, "        fp[i3] = -bd0 / dt * dv[i3]")
    println(io, "        phi[i3] = 0.0")
    println(io, "    end")
    println(io, "    return nothing")
    println(io, "end")
    return String(take!(io)), args
end

# Stage 3: velocity and pressure update.
function gen_root_post(nv, nc, nbv; name = "root_post", named::Bool = false)
    F = length(nv) - 1; n = nv[F+1]; ncf = nc[F+1]
    SZ = named ? "nnc, nn" : "$(ncf), $(n)"
    NB = named ? "nnb" : "$(nbv[F+1])"
    args = ["prm", "c2v$(F)", "area$(F)", "gx$(F)", "gy$(F)", "m$(F)", "lv$(F)", "vbx", "vby", "sx", "sy", "phi", "dv", "p", "unx", "uny", "pn", "qx", "qy"]
    io = IOBuffer()
    println(io, "# $(name)(", join(args, ", "), ")")
    println(io, "#")
    println(io, "# Third stage of the time step: projection of the tentative velocity and update of the pressure.")
    println(io, "#")
    foreach(l -> println(io, l), PRM_DOC)
    println(io, "# c2v, area, gx, gy, m: geometry of the finest level; lv, vbx, vby: velocity Dirichlet vertices and unit values")
    println(io, "# sx, sy: tentative velocity; phi: pressure correction; dv: divergence of the tentative velocity; p: pressure at step n")
    println(io, "# unx, uny, pn: outputs, velocity and pressure at step n+1; qx, qy: scratch")
    println(io, "function $(name)(", join(args, ", "), ")")
    foreach(l -> println(io, l), PRM_UNPACK)
    named && (println(io, "    nn = $(n)"); println(io, "    nnc = $(ncf)"); println(io, "    nnb = $(nbv[F+1])"))
    println(io, "    grad_apply(phi, c2v$(F), area$(F), gx$(F), gy$(F), $(SZ), qx, qy)")
    println(io, "    for i4 = 1:$(n)")
    println(io, "        unx[i4] = sx[i4] - dt / bd0 * qx[i4] / m$(F)[i4]")
    println(io, "        uny[i4] = sy[i4] - dt / bd0 * qy[i4] / m$(F)[i4]")
    println(io, "        pn[i4] = p[i4] + phi[i4] - chi * nu * dv[i4] / m$(F)[i4]")
    println(io, "    end")
    println(io, "    set_at(unx, lv$(F), vbx, amp, $(NB))")
    println(io, "    set_at(uny, lv$(F), vby, amp, $(NB))")
    println(io, "    return nothing")
    println(io, "end")
    return String(take!(io)), args
end

# Operator apply out = (a M + b K) u at the finest level. Its adjoint gives the derivative of a linear solve with respect to
# a, b and the geometry. ab = [a, b] is an array so that STADE returns its shadow like any other array.
function gen_root_op(nv, nc; name = "root_op")
    F = length(nv) - 1; n = nv[F+1]; ncf = nc[F+1]
    args = ["ab", "u", "c2v$(F)", "area$(F)", "gx$(F)", "gy$(F)", "m$(F)", "out"]
    io = IOBuffer()
    println(io, "# $(name)(", join(args, ", "), ")")
    println(io, "#")
    println(io, "# out = (a M + b K) u at the finest level, with ab = [a, b].")
    println(io, "function $(name)(", join(args, ", "), ")")
    println(io, "    helm_apply(ab[1], ab[2], u, c2v$(F), area$(F), gx$(F), gy$(F), m$(F), $(ncf), $(n), out)")
    println(io, "    return nothing")
    println(io, "end")
    return String(take!(io)), args
end

# The whole time step as one root: pre, the two velocity solves, mid, the pressure solve, post. It exists to be differentiated
# by STADE with the fixed-point reverse of the three solve loops (src/Adjoint.jl, load_step_fp_adjoint). The forward step
# uses the separate roots. Dirichlet lists: lvK for the velocity, lpK for the pressure correction; ainvv, ainvp: coarsest inverses.
function gen_root_step(nv, nc, nbv, nbp; name = "root_step", coarse = :dense)
    F = length(nv) - 1
    args = ["prm", "cdeg", "cratio", "cdeg0", "cratio0", "nu1", "nu2", "ncs", "rtol", "atol", "maxit", "lmax", "ainvv", "ainvp"]
    append!(args, ["nbv$(k)" for k in 0:F]); append!(args, ["nbp$(k)" for k in 0:F])
    lvl(k, lst) = [nm == "lst$(k)" ? lst : nm for nm in lvl_arrays(k)]
    for k in 0:F
        append!(args, [nm for nm in lvl_arrays(k) if nm != "lst$(k)" && !(k == F && nm in ("u$(F)", "f$(F)"))])
        append!(args, ["lv$(k)", "lp$(k)"])
    end
    append!(args, ["vbx", "vby", "ux", "uy", "p", "uxo", "uyo", "fx", "fy", "sx", "sy", "wx", "wy", "cvx", "cvy", "gpx", "gpy", "dv", "fp", "phi",
                   "unx", "uny", "pn", "qx", "qy", "uq", "rq", "rnv", "niter"])
    call(which, u, f) = begin
        lst(k) = which == :v ? "lv$(k)" : "lp$(k)"
        nb = which == :v ? ["nbv$(k)" for k in 0:F] : ["nbp$(k)" for k in 0:F]
        a = which == :v ? ["av", "bv"] : ["apr", "bpr"]
        lv = String[]
        for k in 0:F
            for nm in lvl_arrays(k)
                push!(lv, nm == "lst$(k)" ? lst(k) : (k == F && nm == "u$(F)") ? u : (k == F && nm == "f$(F)") ? f : nm)
            end
        end
        "    mg_solve_fp(" * join(vcat(a, ["cdeg", "cratio", "cdeg0", "cratio0", "nu1", "nu2", "ncs", "rtol", "atol", "maxit", "lmax"],
                                    coarse == :dense ? [which == :v ? "ainvv" : "ainvp"] : String[], nb, lv, ["uq", "rq", "rnv", "niter"]), ", ") * ")"
    end
    io = IOBuffer()
    println(io, "# $(name)(", join(args, ", "), ")")
    println(io, "#")
    println(io, "# One time step as a single root: root_pre, velocity solves for x and y, root_mid, pressure solve, root_post.")
    println(io, "function $(name)(", join(args, ", "), ")")
    println(io, "    root_pre_n(prm, c2v$(F), area$(F), gx$(F), gy$(F), m$(F), lv$(F), vbx, vby, ux, uy, p, uxo, uyo, fx, fy, sx, sy, wx, wy, cvx, cvy, gpx, gpy)")
    println(io, "    av = prm[3] / prm[2]")
    println(io, "    bv = prm[1]")
    println(io, "    apr = 0.0")
    println(io, "    bpr = 1.0")
    println(io, call(:v, "sx", "fx"))
    println(io, call(:v, "sy", "fy"))
    println(io, "    root_mid_n(prm, c2v$(F), area$(F), gx$(F), gy$(F), sx, sy, dv, fp, phi)")
    println(io, call(:p, "phi", "fp"))
    println(io, "    root_post_n(prm, c2v$(F), area$(F), gx$(F), gy$(F), m$(F), lv$(F), vbx, vby, sx, sy, phi, dv, p, unx, uny, pn, qx, qy)")
    println(io, "    return nothing")
    println(io, "end")
    return String(take!(io)), args
end

# Stage-1 texts of one case: the kernels, the two solvers, the geometry root and the step roots.
function gen_case_texts(nv, nc, nbv, nbp; coarse = :dense)
    lib = copy(kernel_library())
    mg = gen_mg_solve("mg_solve", nv, nc; coarse = coarse)
    lib["mg_solve"] = mg
    geo = gen_root_geometry(nv, nc)
    pre, prearg = gen_root_pre(nv, nc, nbv)
    mid, midarg = gen_root_mid(nv, nc)
    post, postarg = gen_root_post(nv, nc, nbv)
    op, oparg = gen_root_op(nv, nc)
    # the whole step as one root for STADE's fixed-point reverse: fp variants of the solver and of the stages
    lib["mg_solve_fp"] = gen_mg_solve("mg_solve_fp", nv, nc; coarse = coarse, fp = true)
    lib["root_pre_n"] = gen_root_pre(nv, nc, nbv; name = "root_pre_n", named = true)[1]
    lib["root_mid_n"] = gen_root_mid(nv, nc; name = "root_mid_n", named = true)[1]
    lib["root_post_n"] = gen_root_post(nv, nc, nbv; name = "root_post_n", named = true)[1]
    stp, steparg = gen_root_step(nv, nc, nbv, nbp; coarse = coarse)
    roots = Dict("root_pre" => assemble(pre, lib), "root_mid" => assemble(mid, lib), "root_post" => assemble(post, lib), "root_op" => assemble(op, lib),
                 "root_step" => assemble(stp, lib))
    rootargs = Dict("root_step" => steparg, "root_pre" => prearg, "root_mid" => midarg, "root_post" => postarg, "root_op" => oparg)
    return (geometry = assemble(geo, lib), roots = roots, rootargs = rootargs, coarse = coarse,
            mg_solve = assemble(mg, lib), lib = lib)
end
