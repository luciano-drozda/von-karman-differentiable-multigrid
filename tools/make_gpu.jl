# make_gpu.jl: write the stage-1 texts of a case, inline the callees into the root kernel with STADE, and port to a GPU backend.
# Usage: julia --project=. tools/make_gpu.jl CONFIG NLEV OUTDIR [cuda|jacc] [adjoint]
# With "adjoint" the adjoint bundle (keep_push_pop = true) is ported as well.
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
for (nm, txt) in (("geometry", c.texts.geometry), ("step", c.texts.step))
    fin = joinpath(outdir, "root_$(nm).jl"); write(fin, txt)
    # inlined primal
    kernels = STADE.io_read_kernel_corpus(fin)
    entry = STADE.io_corpus_entry_name(fin, kernels)
    inl = STADE.inl_inline_calls(kernels)
    fin2 = joinpath(outdir, "root_$(nm)_inlined.jl")
    STADE.io_write_kernel_corpus_file(fin2, Dict(entry => inl[entry]), Dict(entry => Expr[]))
    try_("$(nm) $(backend)", () -> port(fin2, joinpath(outdir, "root_$(nm)_$(backend).jl")))
    if do_adj
        fb = joinpath(outdir, "root_$(nm)_b.jl")
        try_("$(nm) adjoint", () -> stade_adjoint_file(fin, fb))
        try_("$(nm) adjoint $(backend)", () -> port(fb, joinpath(outdir, "root_$(nm)_b_$(backend).jl")))
    end
end
