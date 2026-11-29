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
