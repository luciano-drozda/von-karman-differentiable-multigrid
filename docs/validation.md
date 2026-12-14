# Validation record

This file records what was measured and where the result differs from the plan. Every number comes from a run in this repository.

## Linear solvers (phases 1 to 3)

| Check | Result |
|---|---|
| Galerkin coarse operator against rediscretized operator | equal to 1e-12 (the plan said 1e-13; the two area formulas differ in rounding) |
| Poisson on the unit square with a hole, P1 order | 2.00 |
| V-cycle factor, velocity operator `a M + b K` | 0.05 to 0.2 |
| Smoother | Chebyshev, one application on each side. The plan proposed Jacobi, which gave factors 0.38 to 0.55. Degree 3 was used up to phase 7; degree 4 with ratio 16 is the default now (see the coarsest-level section). |

## Coarsest-level conditioning (phase 5) and dense coarse solve (phase 7)

The Writer hierarchies are frozen, so the cylinder polygon of level 0 stays on all levels. Level 0 must therefore contain cells of 0.008 near the cylinder. The pure Poisson operator on level 0 then has a large condition number (about 1e5). A Chebyshev coarse solve of degree 60 and ratio 800 made the pressure V-cycle stall at a factor of about 0.97 per cycle.

Phase 5 fix: the background mesh is coarse (mesh size 0.20, grading 0.6, 5 levels; level 0 has 274 vertices) and the coarsest Chebyshev had degree 120 and ratio 4000. The pressure V-cycle then needed 10 to 14 cycles for 1e-10.

Phase 7 replacement: the level-0 matrix (274 vertices) is assembled densely, inverted by Cholesky with unit Dirichlet rows and columns (`src/DenseCoarse.jl`), and applied by the kernel `dense_solve` (`kernels/transfer.jl`). The inverse is cached per operator (list, a, b) and cleared when the geometry changes. `assemble_dense` agrees with `helm_apply` to 1e-14. With the coarse solve exact, the pressure V-cycle was smoother-limited (factor about 0.19). A scan of the smoother gave degree 4, ratio 16, one sweep on each side. Cycles for 1e-10 are now about 5 (velocity) and 9 to 10 (pressure) against 6 and 10 to 17 before. The coarsest level costs 1 kernel instead of 120 sweeps.

The inverse is a host-side input of the solve. Its dependence on the geometry and on a, b is not differentiated by STADE. The fixed-point adjoint below does not need it to be (the adjoint solve uses the same operator, and the operator parameters enter through `root_op`).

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

## Adjoint with STADE (phases 6 and 7)

### What STADE does and does not accept

STADE v0.6.0 generates the adjoint of `root_geometry` and, in phase 6, of one monolithic `root_step` (8309 lines for a 2-level case) from the kernel files that `src/Codegen.jl` writes.

- With the default `keep_push_pop = true` STADE accepts the monolithic step and uses the unrolled reverse. The adjoint is then the derivative of the iterations that ran, not of the converged limit.
- STADE refuses the fixed-point reverse for the whole step: the loops nest deeper than 2 and states are read before a solve loop overwrites them. `keep_push_pop = false` also fails, because STADE cannot size the stacks from `lmax[...]`, `prm[...]` and `rnv[1]`. This is the 0.6.0 behaviour. See the 0.9.0 section below for what changed.
- `checkpoint = true` was not tried.

### STADE 0.9.0: fixed-point reverse of the whole step (2026-12-10)

STADE 0.9.0 (main) lifts the nest-depth limit of the fixed-point reverse (now 4). With four changes to the generated kernel text it takes the fixed-point reverse for the whole step as one root. `gen_root_step` writes that root: `root_pre`, the two velocity solves, `root_mid`, the pressure solve, `root_post`. Its adjoint is generated with `keep_push_pop = false` and called by `step_fp_adjoint!` (`src/Adjoint.jl`).

What had to change in the kernel text (all in the `fp = true` variants `mg_solve_fp`, `root_pre_n`, `root_mid_n`, `root_post_n`; the texts used by the forward step and by the GPU runs are unchanged, byte for byte):
- **Literal arguments in calls became named scalars.** The inliner makes a temporary for each literal argument. Inside the solve loop it counted as "a loop bound is assigned inside the body". The level sizes are now `nvlK`, `nclK`, assigned once before the loop.
- **`lmax[k]` is read once before the loop** (`lmvK`), for the same reason.
- **The initial residual that decides whether to run any cycle is computed from a copy of the first guess** (`uq`, `rq`). Reading the first guess `u` in a statement that STADE would differentiate, before the loop overwrites it, is refused ("state read before overwritten").
- **The Dirichlet values of the iterate are restored from that copy at the start of each cycle** (`copy_at`). Without it STADE accepts the kernel, but the reverse sweeps never settle: the iterate keeps its Dirichlet entries from one cycle to the next, so the adjoint of those entries is carried over unchanged and does not decay. STADE then stops with "the reverse sweeps did not settle the state adjoint".

Validation (`test/test_phase7.jl`, 32 checks, STADE 0.9.0):

| Check | Result |
|---|---|
| Poiseuille, 2 levels, solves at rtol 1e-12: fixed-point adjoint against the host-composed adjoint, parameters | 7e-14 |
| same, state shadows ux, uy, p, uxo, uyo | 9e-14 to 9e-13 |
| same, finest-level geometry shadows | 1.3e-13 to 9e-12 |
| coarse-level geometry shadows | exactly 0 |
| fixed-point reverse: forward iterations of the three solves, most sweeps in one reverse | 29, 11 (worst final over first norm 1.6e-23) |
| gradient at rtol 1e-8 (19 iterations) against rtol 1e-12 (29 iterations) | change of 6.9e-10 in the parameter gradient |
| finite differences: nu, dt, amplitude | 8e-11, 1.5e-10, 9e-13 |
| finite differences: cstab | 9.6e-7 (as for the host-composed adjoint) |
| finite differences: directions in ux, p | 6.6e-10, 4.8e-9 |
| DFG cylinder, 3 levels, one step: against the host-composed adjoint, parameters, state, finest geometry | 3e-12 to 2e-11 |

Remarks:
- The fixed-point reverse needs converged solves. At rtol 1e-14 the pressure solve stagnates at the rounding floor and stops on its cap (400 cycles); the generated adjoint then raises "the loop stopped on its cap". Use rtol 1e-12 or looser (the production default is 1e-10).
- The generated adjoint re-executes the whole step, so it does not need the forward state of the solves. It does not scale to many steps by itself: the multi-step driver still stores the state of every step.
- The coarsest inverse `ainv0` is a host input. STADE does not differentiate it, and the result is still exact, because at the converged solution the residual is zero and the derivative of the preconditioner does not enter.

Other findings on 0.9.0:
- All tests pass: 185 checks (on 0.9.0 and on 0.10.1) (`test/runtests.jl` on 0.6.0 passes 153 and skips `test_phase7.jl`).
- `tools/make_gpu.jl` runs on 0.9.0, but its CUDA text differs from `generated/dfg4/`. `generated/` is therefore still the 0.6.0 output that ran on the A30. With the `fpstep` option the adjoint of `root_step` is generated and ported to CUDA (52 412 lines, about 150 s of STADE time). It has not been run on the GPU.
- The stale-state rule is still there in general. The `monolithic` case of `tools/stade_repro.jl` is still refused. Moving the first-guess read to a copy, as above, is the workaround.
- 0.9.0 and 0.10.0 reject the `__inl_…` names that their own inliner builds when a kernel passes an expression or literal argument to another kernel and is inlined into a root (case `nested_inline` of `tools/stade_repro.jl`). `force_cyl` and the `*_n` roots pass named variables to avoid it. **Fixed in STADE 0.10.1**: the case passes, and the original `force_cyl` with literal arguments also works again. The named variables are harmless and stay.
- The committed `Project.toml` allows STADE `0.6, 0.9, 0.10`, and `Manifest.toml` stays at 0.6.0, because Writer's own compat is `STADE = "0.6"`. To run phase 7, bump that line in Writer, then `Pkg.update("STADE")`.

### Fixed-point adjoint by splitting the step (phase 7, STADE 0.6.0)

The step is now five calls: `root_pre` (extrapolation, convection, pressure gradient, right-hand sides, first guesses with boundary values), a velocity solve for x and y, `root_mid` (divergence and pressure right-hand side), a pressure solve, `root_post` (projection, pressure update, boundary values). The solves are one root `mg_solve` used for velocity and pressure. For the converged solve A u = f with Dirichlet values g, the adjoint of the solve is composed on the host (`src/Adjoint.jl`):

- lambda = A_ff^-1 ubar_f (one more multigrid solve with zero Dirichlet values);
- fbar = lambda; gbar at Dirichlet vertices = ubar_D - (A lambda)_D;
- the derivatives with respect to a, b and the geometry come from the STADE adjoint of `root_op` (out = (a M + b K) u, u fixed at the solution) seeded with -lambda;
- the sweep runs post, pressure-solve adjoint, mid, velocity-solve adjoint, pre. Each adjoint root re-executes its primal, so the order matters for arrays that are overwritten.

The result does not depend on the number of cycles of the solves, and the memory does not grow with it. The CPU adjoint of one step is about 1.5 times faster than the unrolled one.

### Finite-difference checks

Poiseuille channel, 2 levels, rtol 1e-14, central differences (`test/test_phase6.jl`):

| Derivative | Relative difference |
|---|---|
| one step, nu | 9.5e-11 |
| one step, dt | 1.1e-10 |
| one step, inflow amplitude | 2.7e-11 |
| one step, stabilisation `cstab` | 6.2e-7 |
| one step, directions in ux, uy, p, uxo | 1.0e-9 to 3.8e-9 |
| shape (level-0 coordinates, through `root_geometry` and the step roots), h = 1e-4 | 1.3e-10 |
| 4 steps, nu | 4.3e-10 |
| 4 steps, amplitude of step 1 | 9.1e-12 |
| 4 steps, initial state ux, p, uxo | 2.1e-10 to 9.9e-10 |
| gradient with solver tolerance 1e-14 against 1e-7 (pressure solve: 400 cycles against 7) | change of 1.9e-9 in the parameter gradient, 3.6e-8 in the state gradient |

DFG cylinder case, 3 steps from rest, drag as a force-coefficient functional through the force adjoint (`test/test_phase6b.jl`):

| Derivative of Cd | Relative difference |
|---|---|
| nu | 1.4e-9 |
| inflow amplitude | 1.3e-8 |
| initial ux, random direction | 1.3e-8 |
| initial p, random direction | 2.4e-7 |
| shape, cylinder displaced in x, h = 1e-3 | 4.3e-6 |
| shape, cylinder displaced in x, h = 1e-4 | 4.3e-8 |

The shape case moves the cylinder polygon on level 0, so the fine-level geometry changes through the frozen refinement. Only the finest-level geometry (area, gx, gy, m) needs shadows; the coarse-level operators are rebuilt inside the solve.

Still not done: an adjoint of the lift and drag over a long unsteady window, and any optimization loop. The 3-step window is a check of the adjoint, not of a shedding flow.

## GPU: STADE-generated CUDA step on one A30 (phase 7)

The job (`tools/make_gpu_job.jl`) embeds the mesh hierarchy, the generated text and a CPU reference, and runs through the Slurm pipeline as a `single_gpu` job on `gpua30` (NVIDIA A30, driver 13.3.0, CUDA runtime 12.4.0). STADE inlines the callees into each root (`tools/make_gpu.jl`) and `stade_cuda_file` ports them (`generated/dfg4/`, `generated/dfg5/`). Raw results: `docs/gpu_a30_forward4_result.json` (4 levels, 14 904 vertices), `docs/gpu_a30_forward5_result.json` (5 levels, 58 864 vertices). `docs/gpu_a30_step_result.json` is the phase 6 monolithic step with the Chebyshev coarse solve (95.4 ms per step) and is superseded.

| Check | 14 904 vertices | 58 864 vertices |
|---|---|---|
| geometry root against the CPU geometry | 0 to 2.5e-16 | 0 |
| 60 steps from rest against the CPU, norms and sums of ux, uy, p | 1.3e-16 to 3.2e-14 | 2.9e-16 to 1.1e-13 |
| solve cycles at step 60, GPU against CPU (x, y, p) | 5, 6, 10 on both | 5, 6, 10 on both |
| time per step, steps 61 to 160 | 21.0 ms | 30.6 ms |
| mean cycles (x, y, p) | 4.9, 5.3, 9.4 | 5.0, 5.7, 9.9 |
| CPU time per step on the same mesh, one core | 44 ms | 175 ms |
| ratio CPU / GPU | 2.1 | 5.7 |
| split: velocity solves, pressure solve, pre + mid + post | 9.1, 10.1, 0.4 ms | 13.0, 14.6, 0.5 ms |
| first step (JIT compile of the generated kernels) | 92 s | 104 s |

Findings:
- The generated CUDA code reproduces the CPU solution to rounding, with the same cycle counts.
- The phase 6 finding stands in a smaller form. Before: 95 ms per step against 64 ms on one CPU core. Now the GPU is 2.1 times faster at 14 904 vertices and 5.7 times faster at 58 864. The gain from the dense coarse solve and the better smoother is 4.5 times at the smaller size.
- The solves are still launch-bound. A V-cycle is about 100 kernel launches, about 1 ms at 14 904 vertices. Quadrupling the vertices raises the GPU time only by 46 percent, while the CPU time grows 4 times.
- Not done: fewer launches per cycle (fused Chebyshev sweeps, CUDA graphs), meshes above 58 864 vertices, the timing of the CPU on more than one core.
- The Slurm template limits a job to 15 minutes. The 92 to 104 s of JIT time per root set is paid in every job.

### Adjoint on the GPU: status

STADE ported the step roots and `root_op` adjoints (`generated/dfg4/*_b_cuda.jl`) and the geometry adjoint. A step-adjoint job (`slurm/adjoint4.json`) reached the execution of the GPU adjoint in one run, but no run returned a comparison with the CPU adjoint: one job failed on a bug in the job script (since fixed), a later one ended on the 15-minute limit without writing a result. No GPU adjoint number is claimed. The geometry-adjoint job (`slurm/geoadjoint4.json`) was never submitted. `tools/make_gpu_job.jl ... adjoint` and `... geoadjoint` rebuild the payloads; the step-adjoint job now records its time before the first adjoint call and stops repeating calls after 600 s.
