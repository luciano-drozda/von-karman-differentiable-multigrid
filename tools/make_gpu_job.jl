# make_gpu_job.jl: build the payload of a single-GPU job that runs the STADE-generated CUDA step of a case on the A30
# and compares it with a CPU run done here.
# Usage: julia --project=. tools/make_gpu_job.jl CONFIG NLEV GENDIR OUT.json
# GENDIR holds root_geometry_cuda.jl and root_step_cuda.jl written by tools/make_gpu.jl for the same CONFIG and NLEV.
using VKDMG, LinearAlgebra, Base64, JSON3
cfg, nlev, gendir, outjson = ARGS[1], parse(Int, ARGS[2]), ARGS[3], ARGS[4]
H = 0.41
c = setup_case(cfg; nlev = nlev, vel_markers = (1, 3, 4, 10), p_markers = (2,), inflow = (x, y) -> 4 * y * (H - y) / H^2, name = "gpujob")
F = c.h.L - 1
D = c.D
nsteps_check, nsteps_time = 60, 100
nu, dt, tramp = 1e-3, 5e-4, 0.1
ampf(t) = t >= tramp ? 1.5 : 1.5 * (3 * (t / tramp)^2 - 2 * (t / tramp)^3)
nst = nsteps_check + nsteps_time
prms = zeros(11, nst)
# CPU reference run
init_state!(c; amp = 0.0)
t = 0.0
refs = Dict{Int,Vector{Float64}}(); cyc = Dict{Int,Vector{Float64}}()
for n in 1:nst
    global t += dt
    prms[:, n] = make_prm(; nu = nu, dt = dt, amp = ampf(t), first = n == 1)
    step_call!(c, prms[:, n], default_controls())
    rotate_state!(c)
    if n == nsteps_check || n == nst
        refs[n] = [sum(D["ux"]), sum(D["uy"]), sum(D["p"]), norm(D["ux"]), norm(D["uy"]), norm(D["p"])]
        cyc[n] = [D["nitx"][1], D["nity"][1], D["nitp"][1]]
    end
end
all(isfinite, refs[nst]) || error("CPU reference is not finite")
println("CPU reference at step $nsteps_check: ", refs[nsteps_check], " cycles ", cyc[nsteps_check])
geo_ref = [sum(D["m$(F)"]), sum(D["area$(F)"]), sum(D["gx$(F)"] .^ 2), sum(D["kd$(F)"]), sum(D["m0"]), sum(D["kd0"])]

# binary blob of the arrays that the GPU job needs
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
putarr("vbx", Vector{Float64}(D["vbx"])); putarr("vby", Vector{Float64}(D["vby"]))
putarr("lmax", Vector{Float64}(D["lmax"]))
putarr("prms", prms)
putarr("geo_ref", geo_ref)
for n in (nsteps_check, nst)
    putarr("ref$(n)", refs[n]); putarr("cyc$(n)", cyc[n])
end
blob = base64encode(take!(io))

geoargs = VKDMG.geo_argnames(c.h.L)
stepargs = c.texts.steparg
ctl = default_controls()
sizes = (nv = c.h.nv, nc = c.h.nc)
header = """
using CUDA, JSON3, Base64
const BLOB = "$(blob)"
const L = $(c.h.L)
const NV = $(repr(c.h.nv))
const NC = $(repr(c.h.nc))
const GEOARGS = $(repr(geoargs))
const STEPARGS = $(repr(stepargs))
const CTL = Dict("cdeg" => $(ctl.cdeg), "cratio" => $(ctl.cratio), "cdeg0" => $(ctl.cdeg0), "cratio0" => $(ctl.cratio0), "nu1" => $(ctl.nu1), "nu2" => $(ctl.nu2), "ncs" => $(ctl.ncs), "rtol" => $(ctl.rtol), "atol" => $(ctl.atol), "maxit" => $(ctl.maxit))
const NCHECK = $(nsteps_check)
const NTIME = $(nsteps_time)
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
    S["rnv"] = CUDA.zeros(Float64, 1); S["nitx"] = CUDA.zeros(Float64, 1); S["nity"] = CUDA.zeros(Float64, 1); S["nitp"] = CUDA.zeros(Float64, 1)
    S["prm"] = CUDA.zeros(Float64, 11)
    return S
end

function rotate!(S)
    S["uxo"], S["ux"], S["unx"] = S["ux"], S["unx"], S["uxo"]
    S["uyo"], S["uy"], S["uny"] = S["uy"], S["uny"], S["uyo"]
    S["p"], S["pn"] = S["pn"], S["p"]
end

stepcall(S) = root_step_cuda((a == "prm" ? S["prm"] : haskey(CTL, a) ? CTL[a] : S[a] for a in STEPARGS)...)

relerr(a, b) = abs(a - b) / max(abs(b), 1e-300)

result = Dict{String,Any}()
try
    result["gpu"] = CUDA.name(CUDA.device())
    result["driver"] = string(CUDA.driver_version()); result["runtime"] = string(CUDA.runtime_version())
    B = readblob(BLOB)
    S = build_arrays(B)
    # geometry
    tg = @elapsed (root_geometry_cuda((S[a] for a in GEOARGS)...); CUDA.synchronize())
    tg2 = @elapsed (root_geometry_cuda((S[a] for a in GEOARGS)...); CUDA.synchronize())
    F = L - 1
    g = [sum(Array(S["m$(F)"])), sum(Array(S["area$(F)"])), sum(Array(S["gx$(F)"]) .^ 2), sum(Array(S["kd$(F)"])), sum(Array(S["m0"])), sum(Array(S["kd0"]))]
    result["geometry"] = Dict("first_call_s" => tg, "second_call_s" => tg2, "relerr_vs_cpu" => [relerr(g[i], B["geo_ref"][i]) for i in 1:6])
    # verification steps
    P = B["prms"]
    for n in 1:NCHECK
        copyto!(S["prm"], P[:, n]); stepcall(S); rotate!(S)
    end
    CUDA.synchronize()
    ux, uy, p = Array(S["ux"]), Array(S["uy"]), Array(S["p"])
    v = [sum(ux), sum(uy), sum(p), sqrt(sum(abs2, ux)), sqrt(sum(abs2, uy)), sqrt(sum(abs2, p))]
    ref = B["ref$(NCHECK)"]
    result["check"] = Dict("steps" => NCHECK, "relerr_vs_cpu" => [relerr(v[i], ref[i]) for i in 1:6], "values" => v, "cpu" => ref,
        "cycles_gpu" => [Array(S["nitx"])[1], Array(S["nity"])[1], Array(S["nitp"])[1]], "cycles_cpu" => B["cyc$(NCHECK)"],
        "finite" => all(isfinite, v))
    # timing
    cycs = zeros(3); tt = 0.0
    t0 = time()
    for n in NCHECK+1:NCHECK+NTIME
        copyto!(S["prm"], P[:, n]); stepcall(S); rotate!(S)
        cycs .+= [Array(S["nitx"])[1], Array(S["nity"])[1], Array(S["nitp"])[1]]
    end
    CUDA.synchronize()
    tt = time() - t0
    ux, uy, p = Array(S["ux"]), Array(S["uy"]), Array(S["p"])
    v = [sum(ux), sum(uy), sum(p), sqrt(sum(abs2, ux)), sqrt(sum(abs2, uy)), sqrt(sum(abs2, p))]
    ref = B["ref$(NCHECK+NTIME)"]
    result["timing"] = Dict("steps" => NTIME, "ms_per_step" => 1000 * tt / NTIME, "mean_cycles_xyp" => cycs ./ NTIME,
        "relerr_vs_cpu_at_end" => [relerr(v[i], ref[i]) for i in 1:6], "vertices" => NV[end])
catch e
    result["error"] = sprint(showerror, e, catch_backtrace())[1:min(end, 3000)]
end
println(JSON3.write(result))
"""
script = header * "\n" * read(joinpath(gendir, "root_geometry_cuda.jl"), String) * "\n" * read(joinpath(gendir, "root_step_cuda.jl"), String) * "\n" * main
# the generated texts must parse as one program
Meta.parseall(script)
open(outjson, "w") do f
    JSON3.write(f, Dict("input" => Dict("_script" => script, "_topology" => "single_gpu")))
end
println("payload written: ", outjson, " (", round(filesize(outjson) / 1e6, digits = 2), " MB), script ", round(length(script) / 1e6, digits = 2), " MB")
