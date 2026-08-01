# run_von_karman.jl
#
# Top-level entry point: reads run_von_karman.yaml (the FLOW run config —
# separate from von_karman.yaml, which only configures MESH generation via
# writer.py), runs the solve via ns_driver.jl's run_von_karman, then hands
# the result to ns_postprocess.jl's run_postprocessing (Strouhal estimate,
# literature validation, plots). Ordinary Julia orchestration, exempt from
# skill-jade like every file in this project except ns_kernels.jl.
#
# Usage: julia run_von_karman.jl [config.yaml]
#   (defaults to run_von_karman.yaml in the current directory)

using YAML
using Printf

include("ns_driver.jl")        # pulls in mg_driver.jl, mg_kernels.jl, ns_kernels.jl
include("ns_postprocess.jl")

# cfg[key] if present, else default. YAML.jl parses this file's keys as
# strings; YAML's `null` (used for snapshot_step's default) comes through
# as Julia's `nothing`.
function cfg_get(cfg, key, default)
    return haskey(cfg, key) ? cfg[key] : default
end

function main(config_path)
    cfg = YAML.load_file(config_path)

    mesh_file = cfg["mesh_file"]
    output_file = cfg_get(cfg, "output_file", "von_karman_output.h5")

    re = Float64(cfg["re"])
    u_inf = Float64(cfg["u_inf"])
    d = Float64(cfg["d"])

    wall_mode = Symbol(cfg_get(cfg, "wall_mode", "free_slip"))
    obstacle_marker = Int64(cfg_get(cfg, "obstacle_marker", 10))

    dt = Float64(cfg["dt"])
    n_steps = Int64(cfg["n_steps"])
    output_every = Int64(cfg_get(cfg, "output_every", 200))

    perturb_amplitude = Float64(cfg_get(cfg, "perturb_amplitude", 1.0e-3))

    nu1 = Int64(cfg_get(cfg, "nu1", 2))
    nu2 = Int64(cfg_get(cfg, "nu2", 2))
    gamma = Int64(cfg_get(cfg, "gamma", 1))
    n_vcycles = Int64(cfg_get(cfg, "n_vcycles", 2))
    min_coarse_size = Int64(cfg_get(cfg, "min_coarse_size", 30))
    omega = Float64(cfg_get(cfg, "omega", 2.0 / 3.0))
    max_levels = Int64(cfg_get(cfg, "max_levels", 30))

    t_start_frac = Float64(cfg_get(cfg, "t_start_frac", 0.5))
    snapshot_step = cfg_get(cfg, "snapshot_step", nothing)
    verbose = cfg_get(cfg, "verbose", true)

    ux, uy, p_full, xy, ctv, t_hist, cd_hist, cl_hist =
        run_von_karman(mesh_file, re, u_inf, d, dt, n_steps, output_every;
                       wall_mode = wall_mode, obstacle_marker = obstacle_marker,
                       output_file = output_file,
                       nu1 = nu1, nu2 = nu2, gamma = gamma, n_vcycles = n_vcycles,
                       min_coarse_size = min_coarse_size, omega = omega, max_levels = max_levels,
                       perturb_amplitude = perturb_amplitude, verbose = verbose)

    f_dominant, st, cd_mean, cl_amplitude, passed =
        run_postprocessing(output_file, t_hist, cd_hist, cl_hist, u_inf, d, re;
                           snapshot_step = snapshot_step, t_start_frac = t_start_frac, verbose = verbose)

    if verbose
        @printf("\nsummary: St = %.4f  Cd_mean = %.4f  Cl_amplitude = %.4f  validation %s\n",
               st, cd_mean, cl_amplitude, passed ? "PASSED" : "NEEDS CHECKING")
    end

    return ux, uy, p_full, xy, ctv, t_hist, cd_hist, cl_hist, f_dominant, st, cd_mean, cl_amplitude, passed
end

if abspath(PROGRAM_FILE) == @__FILE__
    config_path = length(ARGS) >= 1 ? ARGS[1] : "run_von_karman.yaml"
    main(config_path)
end
