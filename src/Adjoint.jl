# Adjoint.jl: adjoint of the time step, with a fixed-point (implicit-function) adjoint for the linear solves.
#
# The step is pre -> solve x, solve y -> mid -> solve p -> post. The roots pre, mid and post (and op, the operator apply)
# are differentiated by STADE. The solves are not: for a converged solve of A u = f with Dirichlet values g,
#     u_f = A_ff^-1 (f_f - A_fD g),   u_D = g,
# the adjoint of a seed ub is
#     lam = A_ff^-1 ub_f        (one more solve with the same matrix, zero Dirichlet values)
#     fb  = lam                 (shadow of the right-hand side)
#     gb  = ub_D - (A lam)_D    (shadow of the Dirichlet values of the first guess)
#     (ab, bb, geometry) += adjoint of  out = A(a, b, geometry) u  with the seed -lam.
# The result does not depend on the number of cycles that the forward solve used.
#
# STADE writes root_x_b(args with shadows..., stacks...). The call is built from the signature: a name that is a primal
# argument takes its value, a name "xb" whose base "x" is a primal argument is a shadow, and a name that ends in "_stack"
# takes the next stack of initstacks_root_x_b().

using STADE

mutable struct AdjRoot
    mod::Module
    root::String
    names::Vector{String}          # names in the signature of root_b
    primal::Set{String}            # names of the primal arguments
    initargs::Vector{String}       # arguments of initstacks_root_b (the integers that size the stacks)
end

const GeometryAdjoint = AdjRoot

# Generate the adjoint of a root text with STADE (default keep_push_pop), load it and parse the signature.
function load_adjroot(text::AbstractString, root::AbstractString; dir = mktempdir(), keep_push_pop = true)
    fin = joinpath(dir, root * ".jl"); write(fin, text)
    fout = joinpath(dir, root * "_b.jl")
    stade_adjoint_file(fin, fout; keep_push_pop = keep_push_pop)
    txt = read(fout, String)
    mod = Module(Symbol("Adj_", root, "_", abs(hash(fout))))
    Base.include_string(mod, txt, fout)
    m = match(Regex("function " * root * "_b\\((.*?)\\)\\n"), txt)
    pm = match(Regex("function " * root * "\\((.*?)\\)\\n"), txt)
    im = match(Regex("function initstacks_" * root * "_b\\((.*?)\\)\n"), txt)
    initargs = im === nothing ? String[] : String.(filter(!isempty, strip.(split(im.captures[1], ","))))
    return AdjRoot(mod, String(root), String.(strip.(split(m.captures[1], ","))), Set(String.(strip.(split(pm.captures[1], ",")))), initargs)
end

# One forward and reverse sweep of a root. prim(name) gives the primal value of an argument. seeds maps the name of a
# shadow ("fxb", ...) to an array; the other shadows start at zero. Returns the shadows by name.
function call_adjroot(A::AdjRoot, prim, seeds = Dict{String,Any}())
    init = Symbol("initstacks_", A.root, "_b")
    stacks = isdefined(A.mod, init) ? Base.invokelatest(getfield(A.mod, init), [prim(nm) for nm in A.initargs]...) : ()
    ist = 0
    shadows = Dict{String,Any}()
    vals = Any[]
    for nm in A.names
        if endswith(nm, "_stack") || nm == "fp_info"
            ist += 1; push!(vals, stacks[ist])
            nm == "fp_info" && (shadows["fp_info"] = stacks[ist])
        elseif nm in A.primal
            push!(vals, prim(nm))
        else
            base = nm[1:end-1]
            @assert endswith(nm, "b") && base in A.primal "unknown argument $nm"
            pb = prim(base)
            sh = pb isa Number ? 0.0 : haskey(seeds, nm) ? Float64.(copy(seeds[nm])) : zeros(size(pb))
            shadows[nm] = sh; push!(vals, sh)
        end
    end
    Base.invokelatest(getfield(A.mod, Symbol(A.root * "_b")), vals...)
    return shadows
end

struct StepAdjoint
    pre::AdjRoot
    mid::AdjRoot
    post::AdjRoot
    op::AdjRoot
end

# Generate and load the adjoints of the roots of the step.
function load_step_adjoint(c::Case; dir = mktempdir())
    r = c.texts.roots
    return StepAdjoint(load_adjroot(r["root_pre"], "root_pre"; dir = dir), load_adjroot(r["root_mid"], "root_mid"; dir = dir),
                       load_adjroot(r["root_post"], "root_post"; dir = dir), load_adjroot(r["root_op"], "root_op"; dir = dir))
end

# Adjoint of one linear solve of the finest level. u is the converged solution (Dirichlet values included), ubar its seed.
# Returns lam (shadow of the right-hand side), gbar (shadow of the first guess, nonzero at the Dirichlet vertices only)
# and the shadows of the operator root (abb, geometry).
function solve_adjoint!(c::Case, A::StepAdjoint, which::Symbol, a, b, u, ubar, s)
    D = c.D; F = c.h.L - 1; n = c.h.nv[end]
    lst = which == :v ? D["lv$(F)"] : D["lp$(F)"]
    rhs = copy(ubar); rhs[lst] .= 0.0
    lam = zeros(n)
    solve!(c, which, a, b, lam, rhs, s)
    prim(nm) = nm == "ab" ? [Float64(a), Float64(b)] : nm == "u" ? u : nm == "out" ? zeros(n) : D[nm]
    sh = call_adjroot(A.op, prim, Dict{String,Any}("outb" => -lam))
    Al = zeros(n)
    Base.invokelatest(c.mod.helm_apply, Float64(a), Float64(b), lam, D["c2v$(F)"], D["area$(F)"], D["gx$(F)"], D["gy$(F)"], D["m$(F)"], c.h.nc[end], n, Al)
    gbar = zeros(n); gbar[lst] .= ubar[lst] .- Al[lst]
    return lam, gbar, sh
end

# Forward step and reverse sweep. seeds maps "unxb", "unyb", "pnb" to arrays (the adjoint of the objective with respect to
# the outputs). Returns the shadows of the inputs: "uxb", "uyb", "pb", "uxob", "uyob", "prmb" and the finest-level geometry
# ("areaFb", "gxFb", "gyFb", "mFb").
function step_adjoint!(A::StepAdjoint, c::Case, prm::Vector{Float64}, s; seeds = Dict{String,Vector{Float64}}())
    D = c.D; F = c.h.L - 1
    step_call!(c, prm, s)                       # forward step; sx, sy, phi, dv stay in D
    prim(nm) = nm == "prm" ? prm : D[nm]
    a_v = prm[3] / prm[2]; b_v = prm[1]
    geonames = ["area$(F)b", "gx$(F)b", "gy$(F)b", "m$(F)b"]
    geo = Dict(nm => zeros(size(D[nm[1:end-1]])) for nm in geonames)
    addgeo!(sh) = for nm in geonames
        haskey(sh, nm) && (geo[nm] .+= sh[nm])
    end
    post = call_adjroot(A.post, prim, Dict{String,Any}("unxb" => seeds["unxb"], "unyb" => seeds["unyb"], "pnb" => seeds["pnb"]))
    addgeo!(post)
    lamp, _, opp = solve_adjoint!(c, A, :p, 0.0, 1.0, D["phi"], post["phib"], s)
    addgeo!(opp)
    mid = call_adjroot(A.mid, prim, Dict{String,Any}("fpb" => lamp, "dvb" => post["dvb"]))
    addgeo!(mid)
    lamx, gx, opx = solve_adjoint!(c, A, :v, a_v, b_v, D["sx"], post["sxb"] .+ mid["sxb"], s)
    lamy, gy, opy = solve_adjoint!(c, A, :v, a_v, b_v, D["sy"], post["syb"] .+ mid["syb"], s)
    addgeo!(opx); addgeo!(opy)
    pre = call_adjroot(A.pre, prim, Dict{String,Any}("fxb" => lamx, "fyb" => lamy, "sxb" => gx, "syb" => gy))
    addgeo!(pre)
    prmb = pre["prmb"] .+ mid["prmb"] .+ post["prmb"]
    abar = opx["abb"][1] + opy["abb"][1]; bbar = opx["abb"][2] + opy["abb"][2]
    prmb[3] += abar / prm[2]; prmb[2] -= abar * prm[3] / prm[2]^2; prmb[1] += bbar
    out = Dict{String,Any}("uxb" => pre["uxb"], "uyb" => pre["uyb"], "pb" => pre["pb"] .+ post["pb"], "uxob" => pre["uxob"], "uyob" => pre["uyob"], "prmb" => prmb)
    merge!(out, geo)
    return out
end

# Adjoint of the whole step root (root_step) with STADE's fixed-point reverse of its three solve loops. The generated adjoint
# re-executes the step, so c is left unchanged. seeds as for step_adjoint!. Returns the same shadows ("uxb", "uyb", "pb", "uxob", "uyob",
# "prmb", finest-level geometry) and the shadows of the coarse-level geometry ("area0b", ...) in the same Dict.
function load_step_fp_adjoint(c::Case; dir = mktempdir())
    return load_adjroot(c.texts.roots["root_step"], "root_step"; dir = dir, keep_push_pop = false)
end

function step_fp_adjoint!(A::AdjRoot, c::Case, prm::Vector{Float64}, s; seeds = Dict{String,Vector{Float64}}())
    D = c.D
    a_v = prm[3] / prm[2]; b_v = prm[1]
    ctl = Dict{String,Any}("cdeg" => s.cdeg, "cratio" => s.cratio, "cdeg0" => s.cdeg0, "cratio0" => s.cratio0, "nu1" => s.nu1, "nu2" => s.nu2,
                           "ncs" => s.ncs, "rtol" => s.rtol, "atol" => s.atol, "maxit" => s.maxit)
    function prim(nm)
        nm == "prm" && return copy(prm)
        haskey(ctl, nm) && return ctl[nm]
        nm == "ainvv" && return coarse_inverse!(c, :v, a_v, b_v)
        nm == "ainvp" && return coarse_inverse!(c, :p, 0.0, 1.0)
        m = match(r"^nb([vp])(\d+)$", nm)
        m === nothing || return length(D[(m[1] == "v" ? "lv" : "lp") * m[2]])
        nm == "niter" && return zeros(1)
        return copy(D[nm])
    end
    sh = call_adjroot(A, prim, Dict{String,Any}("unxb" => seeds["unxb"], "unyb" => seeds["unyb"], "pnb" => seeds["pnb"]))
    STADE.agen_adjoint_fixedpoint_check(sh["fp_info"])
    return sh
end

# Adjoint of the geometry root: the shadows of the coordinates of level 0 (x0b, y0b) from the shadows of
# area, gx, gy, m and kd of the levels in seeds (the missing ones are zero).
load_geometry_adjoint(c::Case; dir = mktempdir()) = load_adjroot(c.texts.geometry, "root_geometry"; dir = dir)
geometry_adjoint!(A::AdjRoot, c::Case; seeds = Dict{String,Any}()) = call_adjroot(A, nm -> c.D[nm], seeds)

# Reverse sweep over nsteps time steps. The forward sweep stores the state before every step (full checkpointing);
# the reverse sweep restores each state and runs the step adjoint, which recomputes the step.
# prms: parameter vector of each step. seed: adjoint of the objective with respect to the final state,
# a Dict with the keys "ux", "uy", "p", "uxo", "uyo" (missing keys are zero).
# The state of c is the initial state on entry and the final state on exit.
# Returns (lam0, gprm, geo): the adjoint of the initial state, the adjoint of each parameter vector, and the sum over
# the steps of the shadows of the geometry arrays (seeds for geometry_adjoint!).
function unsteady_adjoint!(A::StepAdjoint, c::Case, prms::Vector{Vector{Float64}}, s, seed)
    D = c.D
    names = ("ux", "uy", "p", "uxo", "uyo")
    n = length(D["ux"])
    saved = Vector{Dict{String,Vector{Float64}}}()
    for k in eachindex(prms)
        push!(saved, Dict(nm => copy(D[nm]) for nm in names))
        step_call!(c, prms[k], s)
        rotate_state!(c)
    end
    lam = Dict(nm => haskey(seed, nm) ? copy(seed[nm]) : zeros(n) for nm in names)
    gprm = Vector{Vector{Float64}}(undef, length(prms))
    geo = Dict{String,Any}()
    for k in length(prms):-1:1
        for nm in names
            copyto!(D[nm], saved[k][nm])
        end
        sh = step_adjoint!(A, c, copy(prms[k]), s; seeds = Dict("unxb" => lam["ux"], "unyb" => lam["uy"], "pnb" => lam["p"]))
        gprm[k] = sh["prmb"]
        for (nm, v) in sh
            if startswith(nm, "area") || startswith(nm, "gx") || startswith(nm, "gy") || startswith(nm, "kd") || (startswith(nm, "m") && !startswith(nm, "maxit"))
                geo[nm] = haskey(geo, nm) ? geo[nm] .+ v : copy(v)
            end
        end
        lam = Dict("ux" => sh["uxb"] .+ lam["uxo"], "uy" => sh["uyb"] .+ lam["uyo"], "p" => sh["pb"],
                   "uxo" => sh["uxob"], "uyo" => sh["uyob"])
    end
    # leave the final state in c
    for nm in names
        copyto!(D[nm], saved[1][nm])
    end
    for k in eachindex(prms)
        step_call!(c, prms[k], s); rotate_state!(c)
    end
    return lam, gprm, geo
end

# Adjoint of the force on the cylinder, F = (Fx, Fy) per unit density, at the state (ux, uy, p).
# The root wraps force_cyl with literal sizes and the viscosity in an array so that STADE returns its shadow like any array.
function load_force_adjoint(c::Case; dir = mktempdir())
    F = c.h.L - 1
    args = ["nuv", "ux", "uy", "p", "c2v$(F)", "area$(F)", "gx$(F)", "gy$(F)", "m$(F)", "cyl", "kx", "ky", "qx", "qy", "cx", "cy", "fout"]
    txt = "function root_force(" * join(args, ", ") * ")\n" *
          "    force_cyl(ux, uy, p, nuv[1], c2v$(F), area$(F), gx$(F), gy$(F), m$(F), cyl, $(length(c.cyl)), $(c.h.nc[end]), $(c.h.nv[end]), kx, ky, qx, qy, cx, cy, fout)\n" *
          "    return nothing\nend\n"
    return load_adjroot(assemble(txt, c.texts.lib), "root_force"; dir = dir)
end

# Seeds wf = (wx, wy): the adjoint of the objective wx Fx + wy Fy. Returns the shadows "uxb", "uyb", "pb", "nuvb" and the
# finest-level geometry ("areaFb", "gxFb", "gyFb", "mFb").
function force_adjoint!(A::AdjRoot, c::Case, nu, wf)
    D = c.D
    prim(nm) = nm == "nuv" ? [Float64(nu)] : nm == "cyl" ? c.cyl : nm == "cx" ? D["cvx"] : nm == "cy" ? D["cvy"] : D[nm]
    sh = call_adjroot(A, prim, Dict{String,Any}("foutb" => [wf[1], wf[2]]))
    return sh
end
