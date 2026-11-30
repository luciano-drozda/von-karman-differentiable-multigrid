# make_gpu_job.jl: build the payload of a single-GPU job that runs the STADE-generated CUDA roots of a case on the A30 and
# compares them with the CPU, which is run here.
# Usage: julia --project=. tools/make_gpu_job.jl CONFIG NLEV GENDIR OUT.json forward|adjoint|geoadjoint
# GENDIR holds the files written by tools/make_gpu.jl (with "adjoint") for the same CONFIG and NLEV.
#   forward: geometry, 60 checked steps, 100 timed steps, a timing split by stage.
#   adjoint: geometry, 10 checked steps, the adjoint of step 11 (pre, mid, post, op and three solves) against the CPU, adjoint timing.
#   geoadjoint: geometry and the geometry adjoint alone, seeded with the finest-level shadows of the CPU step adjoint.
# The modes are separate jobs because the JIT compile of all generated kernels exceeds the 15-minute limit of one job.
using VKDMG, LinearAlgebra, Base64, JSON3, Random
cfg, nlev, gendir, outjson, mode = ARGS[1], parse(Int, ARGS[2]), ARGS[3], ARGS[4], ARGS[5]
@assert mode in ("forward", "adjoint", "geoadjoint")
H = 0.41
c = setup_case(cfg; nlev = nlev, vel_markers = (1, 3, 4, 10), p_markers = (2,), inflow = (x, y) -> 4 * y * (H - y) / H^2, name = "gpujob")
F = c.h.L - 1
D = c.D
ctl = default_controls()
ncheck, ntime = (mode == "forward" ? 60 : 10), 100
nu, dt, tramp = 1e-3, 5e-4, 0.1
ampf(t) = t >= tramp ? 1.5 : 1.5 * (3 * (t / tramp)^2 - 2 * (t / tramp)^3)
nst = ncheck + ntime
prms = zeros(11, nst)
n = c.h.nv[end]
Random.seed!(2026)
seeds = (randn(n), randn(n), randn(n))
refs = Dict{Int,Vector{Float64}}(); cyc = Dict{Int,Vector{Float64}}()
refadj = Float64[]
geoshadows = Dict{String,Any}()
init_state!(c; amp = 0.0)
t = 0.0
for k in 1:nst
    global t += dt
    prms[:, k] = make_prm(; nu = nu, dt = dt, amp = ampf(t), first = k == 1)
end
function summary(D)
    return [sum(D["ux"]), sum(D["uy"]), sum(D["p"]), norm(D["ux"]), norm(D["uy"]), norm(D["p"])]
end
for k in 1:(mode == "forward" ? nst : ncheck + 1)
    if mode != "forward" && k == ncheck + 1
        # CPU adjoint of step ncheck+1 at the state after ncheck steps
        SA = load_step_adjoint(c); GA = load_geometry_adjoint(c)
        sh = step_adjoint!(SA, c, copy(prms[:, k]), ctl; seeds = Dict("unxb" => seeds[1], "unyb" => seeds[2], "pnb" => seeds[3]))
        geoseeds = Dict{String,Any}(kk => v for (kk, v) in sh if startswith(kk, "area") || startswith(kk, "gx") || startswith(kk, "gy") || (startswith(kk, "m") && length(kk) > 1 && isdigit(kk[2])))
        gs = geometry_adjoint!(GA, c; seeds = geoseeds)
        global refadj = vcat(sh["prmb"], [norm(sh[kk]) for kk in ("uxb", "uyb", "pb", "uxob", "uyob", "area$(F)b", "gx$(F)b", "gy$(F)b", "m$(F)b")], norm(gs["x0b"]), norm(gs["y0b"]))
        println("CPU adjoint reference: ", refadj)
        global geoshadows = geoseeds
    end
    k > ncheck && mode != "forward" && break
    step_call!(c, prms[:, k], ctl)
    rotate_state!(c)
    if k == ncheck || (mode == "forward" && k == nst)
        refs[k] = summary(D); cyc[k] = [D["nitx"][1], D["nity"][1], D["nitp"][1]]
    end
end
all(isfinite, refs[ncheck]) || error("CPU reference is not finite")
println("CPU reference at step $ncheck: ", refs[ncheck], " cycles ", cyc[ncheck])
geo_ref = [sum(D["m$(F)"]), sum(D["area$(F)"]), sum(D["gx$(F)"] .^ 2), sum(D["kd$(F)"]), sum(D["m0"]), sum(D["kd0"])]

io = IOBuffer()
function putarr(name, a)
    write(io, UInt8(length(name))); write(io, codeunits(name))
    write(io, UInt8(eltype(a) == Float64 ? 1 : 2)); write(io, UInt8(ndims(a)))
    for d in size(a); write(io, Int64(d)); end
    write(io, a)
end
for k in 0:F
    putarr("c2v$(k)", Matrix{Int64}(D["c2v$(k)"]))
    k > 0 && putarr("par$(k)", Matrix{Int64}(D["par$(k)"]))
    putarr("lv$(k)", Vector{Int64}(D["lv$(k)"])); putarr("lp$(k)", Vector{Int64}(D["lp$(k)"]))
end
putarr("x0", Vector{Float64}(D["x0"])); putarr("y0", Vector{Float64}(D["y0"]))
putarr("vbx", Vector{Float64}(D["vbx"])); putarr("vby", Vector{Float64}(D["vby"])); putarr("lmax", Vector{Float64}(D["lmax"]))
putarr("prms", prms); putarr("geo_ref", geo_ref)
putarr("ref$(ncheck)", refs[ncheck]); putarr("cyc$(ncheck)", cyc[ncheck])
if mode == "forward"
    putarr("ref$(nst)", refs[nst])
else
    putarr("seedx", seeds[1]); putarr("seedy", seeds[2]); putarr("seedp", seeds[3]); putarr("refadj", refadj)
    for (kk, v) in geoshadows
        putarr("geoseed_" * kk, Array{Float64}(v))
    end
end
blob = base64encode(take!(io))

sig(txt, fname) = String.(strip.(split(match(Regex("function " * fname * "\\((.*?)\\)\\n"), txt).captures[1], ",")))
readgen(f) = read(joinpath(gendir, f), String)
mgtxt = mode == "geoadjoint" ? "" : readgen("mg_solve_cuda.jl")
mgargs = mode == "geoadjoint" ? String[] : sig(mgtxt, "mg_solve_cuda")
rootargs = Dict(c.texts.rootargs); rootargs["root_geometry"] = VKDMG.geo_argnames(c.h.L)
adjnames = Dict{String,Vector{String}}()
adjroots = mode == "adjoint" ? ("root_pre", "root_mid", "root_post", "root_op") : mode == "geoadjoint" ? ("root_geometry",) : ()
for r in adjroots
    adjnames[r] = sig(readgen("$(r)_b_cuda.jl"), "$(r)_b_cuda")
end
dense_src = read(joinpath(@__DIR__, "..", "src", "DenseCoarse.jl"), String)
header = """
using CUDA, JSON3, Base64
const T0 = time()
const MODE = "$(mode)"
const BLOB = "$(blob)"
const L = $(c.h.L)
const NV = $(repr(c.h.nv))
const NC = $(repr(c.h.nc))
const ROOTARGS = $(repr(rootargs))
const MGARGS = $(repr(mgargs))
const ADJNAMES = $(repr(adjnames))
const CTL = Dict("cdeg" => $(ctl.cdeg), "cratio" => $(ctl.cratio), "cdeg0" => $(ctl.cdeg0), "cratio0" => $(ctl.cratio0), "nu1" => $(ctl.nu1), "nu2" => $(ctl.nu2), "ncs" => $(ctl.ncs), "rtol" => $(ctl.rtol), "atol" => $(ctl.atol), "maxit" => $(ctl.maxit))
const NCHECK = $(ncheck)
const NTIME = $(ntime)
"""
main = raw"""
function readblob(b64)
    io = IOBuffer(base64decode(b64)); D = Dict{String,Any}()
    while !eof(io)
        nl = read(io, UInt8); name = String(read(io, nl))
        tc = read(io, UInt8); nd = read(io, UInt8)
        dims = Tuple(Int(read(io, Int64)) for _ in 1:nd)
        a = tc == 1 ? Array{Float64}(undef, dims...) : Array{Int64}(undef, dims...)
        read!(io, a); D[name] = a
    end
    return D
end

function build_arrays(B)
    S = Dict{String,Any}()
    F = L - 1
    for k in 0:F
        S["c2v$(k)"] = CuArray(B["c2v$(k)"]); k > 0 && (S["par$(k)"] = CuArray(B["par$(k)"]))
        S["lv$(k)"] = CuArray(B["lv$(k)"]); S["lp$(k)"] = CuArray(B["lp$(k)"])
        S["area$(k)"] = CUDA.zeros(Float64, NC[k+1]); S["gx$(k)"] = CUDA.zeros(Float64, NC[k+1], 3); S["gy$(k)"] = CUDA.zeros(Float64, NC[k+1], 3)
        for s in ("m", "kd", "dg", "r", "e", "u", "f")
            S["$(s)$(k)"] = CUDA.zeros(Float64, NV[k+1])
        end
        if k == 0
            S["x0"] = CuArray(B["x0"]); S["y0"] = CuArray(B["y0"])
        else
            S["x$(k)"] = CUDA.zeros(Float64, NV[k+1]); S["y$(k)"] = CUDA.zeros(Float64, NV[k+1])
        end
    end
    n = NV[end]
    for s in ("ux", "uy", "p", "uxo", "uyo", "unx", "uny", "pn", "wx", "wy", "cvx", "cvy", "gpx", "gpy", "fx", "fy", "sx", "sy", "dv", "phi", "fp", "qx", "qy")
        S[s] = CUDA.zeros(Float64, n)
    end
    S["vbx"] = CuArray(B["vbx"]); S["vby"] = CuArray(B["vby"]); S["lmax"] = CuArray(B["lmax"])
    S["rnv"] = CUDA.zeros(Float64, 1); S["prm"] = CUDA.zeros(Float64, 11)
    return S
end

rotate!(S) = begin
    S["uxo"], S["ux"], S["unx"] = S["ux"], S["unx"], S["uxo"]
    S["uyo"], S["uy"], S["uny"] = S["uy"], S["uny"], S["uyo"]
    S["p"], S["pn"] = S["pn"], S["p"]
end

const INV = Dict{Any,Any}()
const NIT = Dict{String,Float64}("x" => 0.0, "y" => 0.0, "p" => 0.0)
function coarse_inv!(S, which, a, b)
    key = (which, Float64(a), Float64(b))
    haskey(INV, key) && return INV[key]
    lst = Array(S[which == :v ? "lv0" : "lp0"])
    INV[key] = CuArray(coarse_inverse(Float64(a), Float64(b), Array(S["c2v0"]), Array(S["area0"]), Array(S["gx0"]), Array(S["gy0"]), Array(S["m0"]), lst))
end

function gsolve!(S, B, which, a, b, u, f)
    F = L - 1
    vals = Any[]
    nit = CUDA.zeros(Float64, 1)
    for nm in MGARGS
        if nm == "a"; push!(vals, Float64(a))
        elseif nm == "b"; push!(vals, Float64(b))
        elseif haskey(CTL, nm); push!(vals, CTL[nm])
        elseif nm == "lmax"; push!(vals, S["lmax"])
        elseif nm == "ainv0"; push!(vals, coarse_inv!(S, which, a, b))
        elseif startswith(nm, "nb"); push!(vals, length(B[(which == :v ? "lv" : "lp") * nm[3:end]]))
        elseif startswith(nm, "lst"); push!(vals, S[(which == :v ? "lv" : "lp") * nm[4:end]])
        elseif nm == "u$(F)"; push!(vals, u)
        elseif nm == "f$(F)"; push!(vals, f)
        elseif nm == "rnv"; push!(vals, S["rnv"])
        elseif nm == "niter"; push!(vals, nit)
        else push!(vals, S[nm])
        end
    end
    Base.invokelatest(getfield(Main, :mg_solve_cuda), vals...)
    return Array(nit)[1]
end

croot!(S, root, prm = nothing) = Base.invokelatest(getfield(Main, Symbol(root * "_cuda")), (a == "prm" ? S["prm"] : S[a] for a in ROOTARGS[root])...)

function gstep!(S, B, prmv; times = nothing)
    copyto!(S["prm"], prmv)
    a_v = prmv[3] / prmv[2]; b_v = prmv[1]
    tm(f, key) = if times === nothing; f() else (t0 = time(); f(); CUDA.synchronize(); times[key] = get(times, key, 0.0) + time() - t0) end
    tm(() -> croot!(S, "root_pre"), "pre")
    tm(() -> (NIT["x"] = gsolve!(S, B, :v, a_v, b_v, S["sx"], S["fx"]); NIT["y"] = gsolve!(S, B, :v, a_v, b_v, S["sy"], S["fy"])), "solve_vel")
    tm(() -> croot!(S, "root_mid"), "mid")
    tm(() -> (NIT["p"] = gsolve!(S, B, :p, 0.0, 1.0, S["phi"], S["fp"])), "solve_prs")
    tm(() -> croot!(S, "root_post"), "post")
end

relerr(a, b) = abs(a - b) / max(abs(b), 1e-300)
function summary(S)
    ux, uy, p = Array(S["ux"]), Array(S["uy"]), Array(S["p"])
    return [sum(ux), sum(uy), sum(p), sqrt(sum(abs2, ux)), sqrt(sum(abs2, uy)), sqrt(sum(abs2, p))]
end

# generic call of a generated adjoint root
function gadj(S, root, prim, seeds)
    names = ADJNAMES[root]; primal = Set(ROOTARGS[root])
    stacks = Base.invokelatest(getfield(Main, Symbol("initstacks_", root, "_b_cuda")))
    ist = 0; sh = Dict{String,Any}(); vals = Any[]
    for nm in names
        if endswith(nm, "_stack"); ist += 1; push!(vals, stacks[ist])
        elseif nm in primal; push!(vals, prim(nm))
        else
            x = prim(nm[1:end-1])
            s = haskey(seeds, nm) ? copy(seeds[nm]) : CUDA.zeros(Float64, size(x)...)
            sh[nm] = s; push!(vals, s)
        end
    end
    Base.invokelatest(getfield(Main, Symbol(root, "_b_cuda")), vals...)
    return sh
end

function gstep_adjoint!(S, B, prmv, seeds)
    F = L - 1; n = NV[end]
    gstep!(S, B, prmv)
    prim(nm) = nm == "prm" ? S["prm"] : S[nm]
    a_v = prmv[3] / prmv[2]; b_v = prmv[1]
    geonames = ["area$(F)b", "gx$(F)b", "gy$(F)b", "m$(F)b"]
    geo = Dict(nm => CUDA.zeros(Float64, size(S[nm[1:end-1]])...) for nm in geonames)
    addgeo!(sh) = for nm in geonames; haskey(sh, nm) && (geo[nm] .+= sh[nm]); end
    function solve_adj(which, a, b, u, ubar)
        lst = S[(which == :v ? "lv" : "lp") * string(F)]
        rhs = copy(ubar); rhs[lst] .= 0.0
        lam = CUDA.zeros(Float64, n)
        gsolve!(S, B, which, a, b, lam, rhs)
        opprim(vec) = nm -> nm == "ab" ? CuArray([Float64(a), Float64(b)]) : nm == "u" ? vec : nm == "out" ? CUDA.zeros(Float64, n) : S[nm]
        sh = gadj(S, "root_op", opprim(u), Dict{String,Any}("outb" => -lam))
        # (A lam) from the primal part of a call with a zero seed
        outv = CUDA.zeros(Float64, n)
        gadj(S, "root_op", nm -> nm == "ab" ? CuArray([Float64(a), Float64(b)]) : nm == "u" ? lam : nm == "out" ? outv : S[nm], Dict{String,Any}())
        gbar = CUDA.zeros(Float64, n); gbar[lst] .= ubar[lst] .- outv[lst]
        return lam, gbar, sh
    end
    post = gadj(S, "root_post", prim, Dict{String,Any}("unxb" => seeds[1], "unyb" => seeds[2], "pnb" => seeds[3])); addgeo!(post)
    lamp, _, opp = solve_adj(:p, 0.0, 1.0, S["phi"], post["phib"]); addgeo!(opp)
    mid = gadj(S, "root_mid", prim, Dict{String,Any}("fpb" => lamp, "dvb" => post["dvb"])); addgeo!(mid)
    lamx, gx, opx = solve_adj(:v, a_v, b_v, S["sx"], post["sxb"] .+ mid["sxb"])
    lamy, gy, opy = solve_adj(:v, a_v, b_v, S["sy"], post["syb"] .+ mid["syb"])
    addgeo!(opx); addgeo!(opy)
    pre = gadj(S, "root_pre", prim, Dict{String,Any}("fxb" => lamx, "fyb" => lamy, "sxb" => gx, "syb" => gy)); addgeo!(pre)
    prmb = Array(pre["prmb"]) .+ Array(mid["prmb"]) .+ Array(post["prmb"])
    abb = Array(opx["abb"]) .+ Array(opy["abb"])
    prmb[3] += abb[1] / prmv[2]; prmb[2] -= abb[1] * prmv[3] / prmv[2]^2; prmb[1] += abb[2]
    out = Dict{String,Any}("uxb" => pre["uxb"], "uyb" => pre["uyb"], "pb" => pre["pb"] .+ post["pb"], "uxob" => pre["uxob"], "uyob" => pre["uyob"], "prmb" => prmb)
    merge!(out, geo)
    return out
end

nrm(x) = sqrt(sum(abs2, Array(x)))
result = Dict{String,Any}("mode" => MODE)
try
    result["gpu"] = CUDA.name(CUDA.device())
    result["driver"] = string(CUDA.driver_version()); result["runtime"] = string(CUDA.runtime_version())
    B = readblob(BLOB)
    S = build_arrays(B)
    tg = @elapsed (croot!(S, "root_geometry"); CUDA.synchronize())
    tg2 = @elapsed (croot!(S, "root_geometry"); CUDA.synchronize())
    F = L - 1
    g = [sum(Array(S["m$(F)"])), sum(Array(S["area$(F)"])), sum(Array(S["gx$(F)"]) .^ 2), sum(Array(S["kd$(F)"])), sum(Array(S["m0"])), sum(Array(S["kd0"]))]
    result["geometry"] = Dict("first_call_s" => tg, "second_call_s" => tg2, "relerr_vs_cpu" => [relerr(g[i], B["geo_ref"][i]) for i in 1:6])
    if MODE == "geoadjoint"
        gsd = Dict{String,Any}(k[9:end] => CuArray(v) for (k, v) in B if startswith(k, "geoseed_"))
        t0 = time()
        gs = gadj(S, "root_geometry", nm -> S[nm], gsd); CUDA.synchronize()
        tfirst = time() - t0
        t0 = time()
        gs = gadj(S, "root_geometry", nm -> S[nm], gsd); CUDA.synchronize()
        gv = [nrm(gs["x0b"]), nrm(gs["y0b"])]
        ra = B["refadj"][end-1:end]
        result["geoadjoint"] = Dict("relerr_vs_cpu" => [relerr(gv[i], ra[i]) for i in 1:2], "gpu" => gv, "cpu" => ra, "finite" => all(isfinite, gv),
            "first_call_s" => tfirst, "second_call_ms" => 1000 * (time() - t0), "seed_arrays" => collect(keys(gsd)))
        println(JSON3.write(result))
        exit(0)
    end
    P = B["prms"]
    tfirst = @elapsed (gstep!(S, B, P[:, 1]); CUDA.synchronize(); rotate!(S))
    for n in 2:NCHECK
        gstep!(S, B, P[:, n]); rotate!(S)
    end
    CUDA.synchronize()
    v = summary(S); ref = B["ref$(NCHECK)"]
    result["check"] = Dict("steps" => NCHECK, "relerr_vs_cpu" => [relerr(v[i], ref[i]) for i in 1:6], "values" => v, "cpu" => ref,
        "cycles_gpu" => [NIT["x"], NIT["y"], NIT["p"]], "cycles_cpu" => B["cyc$(NCHECK)"], "finite" => all(isfinite, v), "first_step_s" => tfirst)
    if MODE == "forward"
        cycs = zeros(3)
        t0 = time()
        for n in NCHECK+1:NCHECK+NTIME
            gstep!(S, B, P[:, n]); rotate!(S)
            cycs .+= [NIT["x"], NIT["y"], NIT["p"]]
        end
        CUDA.synchronize()
        tt = time() - t0
        v = summary(S); ref = B["ref$(NCHECK+NTIME)"]
        result["timing"] = Dict("steps" => NTIME, "ms_per_step" => 1000 * tt / NTIME, "mean_cycles_xyp" => cycs ./ NTIME,
            "relerr_vs_cpu_at_end" => [relerr(v[i], ref[i]) for i in 1:6], "vertices" => NV[end])
        times = Dict{String,Float64}()
        for n in 1:20
            gstep!(S, B, P[:, NCHECK+NTIME]; times = times); rotate!(S)
        end
        result["breakdown_ms_per_step"] = Dict(k => 1000 * v / 20 for (k, v) in times)
    else
        seeds = [CuArray(B["seedx"]), CuArray(B["seedy"]), CuArray(B["seedp"])]
        pr = P[:, NCHECK+1]
        result["elapsed_before_adjoint_s"] = time() - T0
        tcall = @elapsed (sh = gstep_adjoint!(S, B, pr, seeds); CUDA.synchronize())
        result["adjoint_first_call_s"] = tcall
        F = L - 1
        gv = vcat(Array(sh["prmb"]), [nrm(sh[k]) for k in ("uxb", "uyb", "pb", "uxob", "uyob", "area$(F)b", "gx$(F)b", "gy$(F)b", "m$(F)b")])
        ra = B["refadj"][1:length(gv)]
        result["adjoint"] = Dict("relerr_vs_cpu" => [relerr(gv[i], ra[i]) for i in eachindex(ra)], "gpu" => gv, "cpu" => ra, "finite" => all(isfinite, gv))
        # repeated calls, each timed, only while the time budget lasts
        calls = Float64[]
        for _ in 1:3
            time() - T0 > 600 && break
            push!(calls, @elapsed (gstep_adjoint!(S, B, pr, seeds); CUDA.synchronize()))
        end
        result["adjoint_repeat_calls_s"] = calls
        result["elapsed_total_s"] = time() - T0
    end
catch e
    result["error"] = sprint(showerror, e, catch_backtrace())[1:min(end, 3500)]
end
println(JSON3.write(result))
"""
roots = mode == "geoadjoint" ? ["root_geometry"] : ["root_geometry", "root_pre", "root_mid", "root_post"]
texts = [readgen("$(r)_cuda.jl") for r in roots]
mode != "geoadjoint" && push!(texts, mgtxt)
for r in adjroots
    push!(texts, readgen("$(r)_b_cuda.jl"))
end
script = header * "\n" * dense_src * "\n" * join(texts, "\n") * "\n" * main
Meta.parseall(script)
open(outjson, "w") do f
    JSON3.write(f, Dict("input" => Dict("_script" => script, "_topology" => "single_gpu")))
end
println("payload written: ", outjson, " (", round(filesize(outjson) / 1e6, digits = 2), " MB), mode ", mode)
