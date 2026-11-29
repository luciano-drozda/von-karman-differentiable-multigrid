# refine_state.jl: P1-prolong a saved state to the next finer level of the same hierarchy.
# Usage: julia --project=. scripts/refine_state.jl TAG_IN NLEV_OUT TAG_OUT
using VKDMG, Serialization
ROOT = joinpath(@__DIR__, "..")
tagin, nlev, tagout = ARGS[1], parse(Int, ARGS[2]), ARGS[3]
H = 0.41
c = setup_case(joinpath(ROOT, "configs", "dfg_channel.yaml"); nlev = nlev, inflow = (x, y) -> 4 * y * (H - y) / H^2, name = "refine")
par = c.h.par[end]
st = deserialize(joinpath(ROOT, "runs", tagin * ".state"))
fine(v) = [0.5 * (v[par[i, 1]] + v[par[i, 2]]) for i in 1:size(par, 1)]
out = Dict{String,Any}(s => fine(st[s]) for s in ("ux", "uy", "p", "uxo", "uyo"))
out["t"] = st["t"]; out["step"] = st["step"]
serialize(joinpath(ROOT, "runs", tagout * ".state"), out)
write(joinpath(ROOT, "runs", tagout * ".csv"), "t,Cd,Cl,dp,cycles\n")
println("refined t = ", st["t"], " to ", length(out["ux"]), " vertices")
