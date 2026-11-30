# von-karman-differentiable-multigrid

Differentiable GPU-accelerated Multigrid solver of the 2D Incompressible Navier-Stokes equations on Triangular grids simulating Von Karman vortex streets.

This branch (`claude`) is built from scratch with [STADE](https://github.com/cerfacs/STADE.jl) and [Writer](https://github.com/luciano-drozda/unstructured-mesh-writer). It does not use the code of `main`. `docs/validation.md` records what was measured and where the result differs from the plan.

## Method

- P1/P1 finite elements on the same triangular mesh, lumped mass.
- SBDF2 in time: BDF2 with a second-order extrapolation of the convecting velocity. The first step is backward Euler.
- Incremental pressure correction (standard form). The rotational form is unstable here.
- Skew-symmetric convection with optional streamline diffusion (`cstab`).
- Geometric multigrid on the Writer hierarchies (red refinement, frozen boundary). Chebyshev smoother, Chebyshev solve on the coarsest level, rediscretized coarse operators.
- Force on the cylinder by the residual method.
- The kernels in `kernels/` follow the STADE rules. `src/Codegen.jl` writes the V-cycle, the geometry root and the step root with literal level sizes. STADE then differentiates them (`stade_adjoint_file`) and ports them (`stade_cuda_file`).

## Layout

| Path | Content |
|---|---|
| `configs/` | Writer YAML files: `dfg_channel` (DFG 2D-2), `poiseuille`, `poisson_square`. The meshes (`*.h5`) are not stored. |
| `kernels/` | Differentiable kernels (geometry, operators, transfer, smoother, forces). |
| `src/` | Code generator, loader, time driver, adjoint driver. |
| `tools/` | `make_meshes.jl`, `make_adjoint.jl`, `make_gpu.jl`, `make_gpu_job.jl`. |
| `scripts/` | `run_dfg.jl` (restartable cylinder run), `refine_state.jl`, `analyze_run.py`. |
| `runs/` | CSV logs of the cylinder runs. |
| `test/` | Tests of each phase. `test/runtests.jl` runs all of them (several minutes). |
| `generated/` | STADE output for the 4-level DFG case (inlined step, CUDA text). |
| `slurm/` | Payload of the single-GPU A30 job. |

## Use

```bash
julia --project=. -e 'import Pkg; Pkg.instantiate()'
julia --project=. tools/make_meshes.jl            # writes the meshes in configs/
julia --project=. test/runtests.jl
julia --project=. scripts/run_dfg.jl 4 5e-4 12.0 540 mytag   # NLEV DT TEND WALL_SECONDS TAG; run again to resume
python3 scripts/analyze_run.py runs/mytag.csv 8.0
```

## State of the work

Validated: linear solvers, Poiseuille accuracy, DFG 2D-2 (St and max Cd within about 1 percent of the reference on the finest level run; max Cl about 10 percent high), the adjoint of the step, of the geometry and of a multi-step sweep against finite differences (1e-7 or better). See `docs/validation.md`.

GPU: the STADE-generated CUDA step runs on one A30 and matches the CPU to about 3e-14, but at 14 904 vertices it is slower than one CPU core (95 ms against 64 ms per step) because of kernel launches on the coarse levels.

Not done or not validated: the adjoint on the cylinder case, the adjoint and the force kernel on the GPU, the fixed-point reverse (STADE refuses it for the whole step), an adjoint of the force coefficients, a dense coarse solve, and any shape optimization.
