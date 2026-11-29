# Adjoint.jl: run the STADE adjoint of the step kernel from the host.
#
# STADE writes root_step_b(args with shadows..., stacks...). The call is built from the signature:
# a name that is a primal argument takes its value, a name "xb" whose base "x" is a primal argument is a shadow,
# and a name that ends in "_stack" takes the next stack of initstacks_root_step_b().

using STADE

mutable struct StepAdjoint
    mod::Module
    names::Vector{String}          # names in the signature of root_step_b
    primal::Set{String}            # names of the primal arguments (root_step)
    file::String
end

# Generate the adjoint of the step kernel of case c, load it and parse the signature.
function load_step_adjoint(c::Case; keep_push_pop::Bool = true, dir = mktempdir())
    fin = joinpath(dir, "root_step.jl"); write(fin, c.texts.step)
    fout = joinpath(dir, "root_step_b.jl")
    stade_adjoint_file(fin, fout; keep_push_pop = keep_push_pop)
    txt = read(fout, String)
    mod = Module(Symbol("Adj_", abs(hash(fout))))
    Base.include_string(mod, txt, fout)
    m = match(r"function root_step_b\((.*?)\)\n", txt)
    names = String.(strip.(split(m.captures[1], ",")))
    pm = match(r"function root_step\((.*?)\)\n", txt)
    primal = Set(String.(strip.(split(pm.captures[1], ","))))
    return StepAdjoint(mod, names, primal, fout)
end

# One forward and reverse sweep. seeds maps the name of an output shadow ("unxb", "uynb", "pnb", ...) to an array.
# Returns (shadows, scalars): the shadows by name and the tuple of scalar adjoints returned by value.
function step_adjoint!(A::StepAdjoint, c::Case, prm::Vector{Float64}, s; seeds = Dict{String,Vector{Float64}}())
    D = c.D
    stacks = Base.invokelatest(getfield(A.mod, :initstacks_root_step_b))
    ist = 0
    shadows = Dict{String,Any}()
    prmb = zeros(length(prm)); shadows["prmb"] = prmb
    vals = Any[]
    for nm in A.names
        if endswith(nm, "_stack")
            ist += 1; push!(vals, stacks[ist])
        elseif nm in A.primal
            if nm == "prm"
                push!(vals, prm)
            elseif nm in ("cdeg", "cratio", "cdeg0", "cratio0", "nu1", "nu2", "ncs", "rtol", "atol", "maxit")
                push!(vals, s[Symbol(nm)])
            else
                push!(vals, D[nm])
            end
        else
            base = nm[1:end-1]
            @assert endswith(nm, "b") && base in A.primal "unknown argument $nm"
            if base == "prm"
                push!(vals, prmb)
            elseif haskey(D, base)
                sh = haskey(seeds, nm) ? copy(seeds[nm]) : zeros(size(D[base]))
                shadows[nm] = sh; push!(vals, sh)
            else
                push!(vals, 0.0)   # shadow of a scalar control
            end
        end
    end
    scalars = Base.invokelatest(getfield(A.mod, :root_step_b), vals...)
    return shadows, scalars
end

# Adjoint of the geometry root: the shadows of the coordinates of level 0 (x0b, y0b) from the shadows of
# area, gx, gy, m and kd of every level. The seeds are the shadows returned by step_adjoint!.
mutable struct GeometryAdjoint
    mod::Module
    names::Vector{String}
    primal::Set{String}
end

function load_geometry_adjoint(c::Case; dir = mktempdir())
    fin = joinpath(dir, "root_geometry.jl"); write(fin, c.texts.geometry)
    fout = joinpath(dir, "root_geometry_b.jl")
    stade_adjoint_file(fin, fout; keep_push_pop = true)
    txt = read(fout, String)
    mod = Module(Symbol("AdjG_", abs(hash(fout))))
    Base.include_string(mod, txt, fout)
    m = match(r"function root_geometry_b\((.*?)\)\n", txt)
    pm = match(r"function root_geometry\((.*?)\)\n", txt)
    return GeometryAdjoint(mod, String.(strip.(split(m.captures[1], ","))), Set(String.(strip.(split(pm.captures[1], ",")))))
end

function geometry_adjoint!(A::GeometryAdjoint, c::Case; seeds = Dict{String,Any}())
    D = c.D
    stacks = isdefined(A.mod, :initstacks_root_geometry_b) ? Base.invokelatest(getfield(A.mod, :initstacks_root_geometry_b)) : ()
    ist = 0
    shadows = Dict{String,Any}()
    vals = Any[]
    for nm in A.names
        if endswith(nm, "_stack")
            ist += 1; push!(vals, stacks[ist])
        elseif nm in A.primal
            push!(vals, D[nm])
        else
            base = nm[1:end-1]
            sh = haskey(seeds, nm) ? copy(seeds[nm]) : zeros(size(D[base]))
            shadows[nm] = sh; push!(vals, sh)
        end
    end
    Base.invokelatest(getfield(A.mod, :root_geometry_b), vals...)
    return shadows
end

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
        sh, _ = step_adjoint!(A, c, copy(prms[k]), s; seeds = Dict("unxb" => lam["ux"], "unyb" => lam["uy"], "pnb" => lam["p"]))
        gprm[k] = sh["prmb"]
        for (nm, v) in sh
            if startswith(nm, "area") || startswith(nm, "gx") || startswith(nm, "gy") || startswith(nm, "kd") || (startswith(nm, "m") && !startswith(nm, "maxit"))
                geo[nm] = haskey(geo, nm) ? geo[nm] .+ v : copy(v)
            end
        end
        newlam = Dict("ux" => sh["uxb"] .+ lam["uxo"], "uy" => sh["uyb"] .+ lam["uyo"], "p" => sh["pb"],
                      "uxo" => sh["uxob"], "uyo" => sh["uyob"])
        lam = newlam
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
