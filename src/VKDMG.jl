# VKDMG: differentiable GPU-ready geometric multigrid solver for 2D incompressible flow on triangle hierarchies.
module VKDMG
using LinearAlgebra
using Writer
include("Codegen.jl")
include("DenseCoarse.jl")
include("Loader.jl")
include("Driver.jl")
include("Adjoint.jl")
export load_force_adjoint, force_adjoint!, unsteady_adjoint!, load_geometry_adjoint, geometry_adjoint!, GeometryAdjoint, load_step_adjoint, step_adjoint!, load_step_fp_adjoint, step_fp_adjoint!, StepAdjoint, cyl_force, locate, interp, init_state!, advance!, make_prm, rotate_state!, bdf_weights, Hier, Case, load_hier, setup_case, geometry!, step_call!, solve!, residual_norm, default_controls, estimate_lmax!, gen_case_texts, kernel_library
end
