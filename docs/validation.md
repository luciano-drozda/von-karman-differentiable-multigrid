# Validation record

This file records what was measured and where the result differs from the plan. Every number comes from a run in this repository.

## Linear solvers (phases 1 to 3)

| Check | Result |
|---|---|
| Galerkin coarse operator against rediscretized operator | equal to 1e-12 (the plan said 1e-13; the two area formulas differ in rounding) |
| Poisson on the unit square with a hole, P1 order | 2.00 |
| V-cycle factor, velocity operator `a M + b K` | 0.05 to 0.2 |
| Smoother | Chebyshev, degree 3, one application on each side. The plan proposed Jacobi. Jacobi gave factors 0.38 to 0.55. |

## Coarsest-level conditioning (phase 5)

The Writer hierarchies are frozen, so the cylinder polygon of level 0 stays on all levels. Level 0 must therefore contain cells of 0.008 near the cylinder. The pure Poisson operator on level 0 then has a large condition number (about 1e5). A Chebyshev coarse solve of degree 60 and ratio 800 made the pressure V-cycle stall at a factor of about 0.97 per cycle.

Fix: the background mesh is coarse (mesh size 0.20, grading 0.6, 5 levels; level 0 has 274 vertices) and the coarsest Chebyshev has degree 120 and ratio 4000. The pressure V-cycle then needs 10 to 14 cycles for 1e-10, and the velocity solves need 6.

Open item: 120 sweeps on the coarsest level are many kernel launches on a GPU. A dense direct coarse solve is the alternative. It is not implemented.

## Incompressible Navier-Stokes (phase 4)

| Check | Result |
|---|---|
| Poiseuille, velocity error order | 1.67 and 1.72 (test asserts 1.5) |
| Poiseuille, pressure error order | 1.57 and 1.61 |
| Time order, velocity | 2.0 and 1.4 (tests assert 1.9 and 1.3) |
| Rotational form (`chi = 1`) | unstable in this implementation. The default is `chi = 0` (standard incremental form). |

## DFG 2D-2, Re = 100 (phase 5)

Setup: channel 2.2 x 0.41, cylinder D = 0.1 at (0.2, 0.2), parabolic inflow with mean 1.0, nu = 1e-3, smooth ramp of the inflow over 1 s, SBDF2, dt = 5e-4, no streamline diffusion. The cylinder is a 44-gon that captures 99.59 percent of the area. The force is the residual force on the cylinder vertices with the pressure term integrated by parts. (A first version used the strong-form pressure term and gave a drag that was too small by a factor of 5. That was a bug, now fixed.) Cd = 20 Fx and Cl = 20 Fy. Values are taken over the last periods of each run (`scripts/analyze_run.py`).

| Level | Vertices | St | max Cd | max Cl | Delta p range |
|---|---|---|---|---|---|
| 2 | 3 820 | 0.3143 | 3.397 | 1.320 | 2.67 to 2.84 |
| 3 | 14 904 | 0.3044 | 3.288 | 1.161 | 2.64 to 2.77 |
| 4 | 58 864 | 0.3051 | 3.264 | 1.088 (see note) | 2.47 to 2.59 |

Reference values from the FEATFLOW page for 2D-2 (finest level in its tables): St 0.302, max Cd 3.220, max Cl 0.986.

Findings:
- St, max Cd and Delta p converge toward the reference. On level 4 St is +1.0 percent and max Cd is +1.4 percent.
- max Cl is too high: +10 percent on level 4. It decreases with refinement (1.32, 1.18, about 1.1). The level-4 run started from the interpolated level-3 state and ran for 2 time units, so its amplitude may not be fully settled (maximum 1.088, minimum -1.136).
- Halving dt on level 3 changed max Cl by less than 0.2 percent. The splitting error in time is not the cause of the lift error.
- Level 2 is unstable at dt = 1e-3 and stable at dt = 5e-4.
- Delta p is the pressure difference between (0.15, 0.2) and (0.25, 0.2). The FEATFLOW page gives only a plot for it, so no reference number is stated here.

## Adjoint with STADE (phase 6)

STADE v0.6.0 generated the adjoint of `root_geometry` (651 lines) and of `root_step` (8309 lines for a 2-level case) from the kernel files that `src/Codegen.jl` writes. The step has three solve loops (two velocity solves and one pressure solve) with a counted-guard form.

Findings on the STADE side:
- With the default `keep_push_pop = true` STADE accepts the step and uses the unrolled reverse. The adjoint is then the derivative of the iterations that ran, not of the converged limit. With rtol 1e-10 the two agree to about the solver tolerance.
- The fixed-point reverse is refused for the whole step. STADE gives two reasons: the loops nest deeper than 2, and the states `phi`, `r1`, `sx`, `sy` are read before a solve loop overwrites them. `keep_push_pop = false` also fails, because STADE cannot size the stacks from `lmax[...]`, `prm[...]` and `rnv[1]`. To use the fixed-point reverse, the solves must be separate root kernels with the linear-solve adjoint composed on the host. This is not done.
- `checkpoint = true` was not tried.
- The memory of the unrolled reverse grows with the number of cycles of the solves. The host driver (`unsteady_adjoint!`) stores the state before every step and recomputes each step in the reverse sweep. It does not store the stacks of all steps.

Finite-difference checks (`test/test_phase6.jl`, 2-level Poiseuille channel, rtol 1e-14, central differences):

| Derivative | Relative difference |
|---|---|
| one step, nu | 1.3e-10 |
| one step, dt | 6.9e-11 |
| one step, inflow amplitude | 7.5e-12 |
| one step, stabilisation `cstab` | 2.9e-7 |
| one step, directions in ux, uy, p, uxo | 1e-9 to 2.4e-9 |
| shape (level-0 coordinates, through `root_geometry` and `root_step`) | 5.4e-10 |
| 4 steps, nu | 4.4e-10 |
| 4 steps, amplitude of step 1 | 3.2e-11 |
| 4 steps, initial state ux, p, uxo | 1e-10 to 5.6e-9 |

Not tested: the adjoint on the cylinder case, and the adjoint of the force coefficients. The shape test moved the level-0 coordinates of the Poiseuille mesh in a smooth interior field. It did not move the cylinder.

## GPU: STADE-generated CUDA step on one A30 (phase 7, partial)

Case: DFG channel, 4 levels, 14 904 vertices, 29 056 cells. STADE inlined the callees into `root_geometry` and `root_step` (`tools/make_gpu.jl`) and ported them with `stade_cuda_file` (`generated/dfg4/`; the step has 382 generated kernels). The job (`tools/make_gpu_job.jl`) embedded the mesh hierarchy, the generated text and a CPU reference, and ran through the Slurm pipeline as a `single_gpu` job on `gpua30` (NVIDIA A30, driver 13.3.0, CUDA runtime 12.4.0). The raw result is in `docs/gpu_a30_step_result.json`.

| Check | Result |
|---|---|
| `root_geometry_cuda` against the CPU geometry (sums of m, area, gx^2, kd) | relative difference 0 to 2.5e-16 |
| 60 steps from rest against the CPU run (sums and norms of ux, uy, p) | relative difference 1.3e-16 to 3.0e-14 |
| solve cycles at step 60, GPU against CPU (x, y, pressure) | 6, 6, 17 on both |
| 160 steps against the CPU run | relative difference 0 to 3.4e-14 |
| time per step, steps 61 to 160 | 95.4 ms (mean cycles 5.1, 5.6, 16.3) |
| CPU time per step on the same mesh, one core | about 64 ms |

Findings:
- The generated CUDA code is correct on the A30 and reproduces the CPU solution to rounding.
- The GPU is not faster at this size. The step launches several thousand small kernels. About 16 pressure cycles each run 120 Chebyshev sweeps on the 274-vertex coarsest level, and each sweep is a few launches. This is the open concern from the plan. The launch count, not the arithmetic on the fine level, sets the time.
- Next steps, not done: a dense or otherwise fused coarsest solve; a larger mesh (58 864 vertices) where the fine-level work grows 4 times; a timing split by level. The adjoint and the force kernel were not run on the GPU.
- The job spent about 28 minutes in the queue or compiling before the result appeared. The first geometry call took 8.7 s (compilation), the second 20 ms.
