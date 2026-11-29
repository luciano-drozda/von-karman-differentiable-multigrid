# run_dfg.jl: DFG 2D-2 (Re = 100) run, restartable.
# Usage: julia --project=. scripts/run_dfg.jl NLEV DT TEND WALL_SECONDS TAG [CSTAB]
# The state is saved in runs/TAG.state (Serialization). The log is runs/TAG.csv: t, Cd, Cl, dp, max cycles.
using VKDMG, Serialization, Printf
ROOT = joinpath(@__DIR__, "..")
nlev = parse(Int, ARGS[1]); dt = parse(Float64, ARGS[2]); tend = parse(Float64, ARGS[3])
wall = parse(Float64, ARGS[4]); tag = ARGS[5]
cstab = length(ARGS) >= 6 ? parse(Float64, ARGS[6]) : 0.0
H = 0.41; nu = 1e-3
inflow(x, y) = 4 * y * (H - y) / H^2
tramp = 1.0
ampf(t) = t >= tramp ? 1.5 : 1.5 * (3 * (t / tramp)^2 - 2 * (t / tramp)^3)
c = setup_case(joinpath(ROOT, "configs", "dfg_channel.yaml"); nlev = nlev, inflow = inflow, name = "run_" * tag)
statef = joinpath(ROOT, "runs", tag * ".state"); logf = joinpath(ROOT, "runs", tag * ".csv")
t0 = 0.0; step0 = 0
if isfile(statef)
    st = deserialize(statef)
    for s in ("ux", "uy", "p", "uxo", "uyo")
        copyto!(c.D[s], st[s])
    end
    t0 = st["t"]; step0 = st["step"]
    println("resumed at t = $t0 (step $step0)")
else
    init_state!(c; amp = 0.0)
    open(logf, "w") do io
        println(io, "t,Cd,Cl,dp,cycles")
    end
end
function main(c, t0, step0, nsteps, wall, dt, nu, cstab, ampf, logf, statef)
    la = locate(c, 0.15, 0.2); lb = locate(c, 0.25, 0.2)
    tstart = time(); done = 0; t = t0
    io = open(logf, "a")
    while done < nsteps && time() - tstart < wall
        nb = min(20, nsteps - done)
        t, mc = advance!(c, nb; nu = nu, dt = dt, amp_of = ampf, t0 = t, cstab = cstab, first = (step0 + done == 0))
        done += nb
        fx, fy = cyl_force(c, nu)
        dp = interp(la, c.D["p"]) - interp(lb, c.D["p"])
        @printf(io, "%.6f,%.8f,%.8f,%.8f,%d\n", t, 20 * fx, 20 * fy, dp, mc)
        flush(io)
        (!isfinite(fx) || abs(fx) > 1e3) && (println("BLOW-UP at t = $t"); break)
    end
    close(io)
    serialize(statef, Dict("ux" => copy(c.D["ux"]), "uy" => copy(c.D["uy"]), "p" => copy(c.D["p"]),
        "uxo" => copy(c.D["uxo"]), "uyo" => copy(c.D["uyo"]), "t" => t, "step" => step0 + done))
    println("stopped at t = $(round(t, digits=4)) after $done steps in $(round(time() - tstart, digits=1)) s")
end
main(c, t0, step0, round(Int, (tend - t0) / dt), wall, dt, nu, cstab, ampf, logf, statef)
