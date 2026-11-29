# make_adjoint.jl: write the stage-1 texts of a case and run STADE on them.
# Usage: julia --project=. tools/make_adjoint.jl CONFIG NLEV OUTDIR [geometry|step|both] [checkpoint] [fixedpoint]
# fixedpoint: keep_push_pop = false, so that STADE may use the fixed-point reverse for the counted-guard solve loops.
using VKDMG, STADE
cfg, nlev, outdir = ARGS[1], parse(Int, ARGS[2]), ARGS[3]
which = length(ARGS) >= 4 ? ARGS[4] : "both"
ckpt = "checkpoint" in ARGS[5:end]
fp = "fixedpoint" in ARGS[5:end]
mkpath(outdir)
nlines(f) = length(readlines(f))
c = setup_case(cfg; nlev = nlev, name = "adj")
for (nm, txt) in (("geometry", c.texts.geometry), ("step", c.texts.step))
    (which == "both" || which == nm) || continue
    fin = joinpath(outdir, "root_$(nm).jl"); write(fin, txt)
    fout = joinpath(outdir, "root_$(nm)_b" * (fp ? "_fp" : "") * ".jl")
    t0 = time()
    try
        stade_adjoint_file(fin, fout; checkpoint = ckpt, keep_push_pop = !fp)
        println(nm, ": adjoint written, ", nlines(fout), " lines, ", round(time() - t0, digits = 1), " s")
    catch e
        println(nm, ": FAILED after ", round(time() - t0, digits = 1), " s: ", sprint(showerror, e)[1:min(end, 1500)])
    end
end
