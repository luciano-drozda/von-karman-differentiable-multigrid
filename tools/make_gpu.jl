# make_gpu.jl: write the stage-1 texts of a case, inline the callees into each root with STADE, and port the roots to a GPU backend.
# Roots: root_geometry, root_pre, root_mid, root_post (the step) and mg_solve (the solver for the velocity and the pressure correction, dense coarse solve).
# Usage: julia --project=. tools/make_gpu.jl CONFIG NLEV OUTDIR [cuda|jacc] [adjoint]
# With "adjoint" the adjoints of geometry, pre, mid, post and op (keep_push_pop = true) are generated and ported as well.
using VKDMG, STADE
cfg, nlev, outdir = ARGS[1], parse(Int, ARGS[2]), ARGS[3]
backend = length(ARGS) >= 4 ? ARGS[4] : "cuda"
do_adj = "adjoint" in ARGS[5:end]
mkpath(outdir)
c = setup_case(cfg; nlev = nlev, vel_markers = (1, 3, 4, 10), p_markers = (2,), name = "gpu")
port = backend == "cuda" ? stade_cuda_file : stade_jacc_file
function try_(label, f)
    t0 = time()
    try
        f(); println(label, ": ok, ", round(time() - t0, digits = 1), " s")
    catch e
        println(label, ": FAILED: ", sprint(showerror, e)[1:min(end, 1500)])
    end
end
roots = Dict{String,String}("root_geometry" => c.texts.geometry, "mg_solve" => c.texts.mg_solve)
merge!(roots, c.texts.roots)
for nm in sort(collect(keys(roots)))
    nm == "root_op" && !do_adj && continue
    fin = joinpath(outdir, "$(nm).jl"); write(fin, roots[nm])
    kernels = STADE.io_read_kernel_corpus(fin)
    entry = STADE.io_corpus_entry_name(fin, kernels)
    inl = STADE.inl_inline_calls(kernels)
    fin2 = joinpath(outdir, "$(nm)_inlined.jl")
    STADE.io_write_kernel_corpus_file(fin2, Dict(entry => inl[entry]), Dict(entry => Expr[]))
    nm != "root_op" && try_("$(nm) $(backend)", () -> port(fin2, joinpath(outdir, "$(nm)_$(backend).jl")))
    if do_adj && nm in ("root_geometry", "root_pre", "root_mid", "root_post", "root_op")
        fb = joinpath(outdir, "$(nm)_b.jl")
        try_("$(nm) adjoint", () -> stade_adjoint_file(fin, fb))
        try_("$(nm) adjoint $(backend)", () -> port(fb, joinpath(outdir, "$(nm)_b_$(backend).jl")))
    end
end
