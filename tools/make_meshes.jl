# make_meshes.jl: run Writer on every YAML file in configs/ and run each mesh program.
# Usage: julia --project=. tools/make_meshes.jl [config1.yaml ...]
using Writer
cfgdir = joinpath(@__DIR__, "..", "configs")
files = isempty(ARGS) ? sort(filter(f -> endswith(f, ".yaml"), readdir(cfgdir; join = true))) : ARGS
for f in files
    program = writer_file(f)
    run(`$(Base.julia_cmd()) --project=$(joinpath(@__DIR__, "..")) $program`)
end
