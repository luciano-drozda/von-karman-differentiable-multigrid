# Run all phase tests. The full run takes several minutes on one CPU core.
using Test
for f in ("test_phase12.jl", "test_phase3.jl", "test_phase4.jl", "test_phase6.jl", "test_phase6b.jl", "test_phase7.jl")
    @testset "$f" begin
        include(joinpath(@__DIR__, f))
    end
end
