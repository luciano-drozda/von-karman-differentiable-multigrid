# VKDMG: differentiable GPU-ready geometric multigrid solver for 2D incompressible flow on triangle hierarchies.
module VKDMG
using LinearAlgebra
using Writer
include("Codegen.jl")
include("Loader.jl")
export Hier, Case, load_hier, setup_case, geometry!, step_call!, solve!, residual_norm, default_controls, gen_case_texts, kernel_library
end
