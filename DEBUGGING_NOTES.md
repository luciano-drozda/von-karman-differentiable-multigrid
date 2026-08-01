# NS solver debugging session — summary

## Files in this package
- `mg_driver.jl`, `ns_driver.jl`, `ns_postprocess.jl`, `make_test_flow_cases.jl` —
  fixed versions, with inline comments at every change explaining what was
  wrong and how it was verified. `ns_kernels.jl`, `mg_kernels.jl` are
  **unchanged** (see "Open issue" below for why one of them probably
  shouldn't stay that way).
- `poiseuille_test.yaml`, `taylor_green_test.yaml` — new writer.py configs
  (gridsplit mesh type, no meshpy/Triangle needed) used in place of the
  missing `make_test_mesh.jl` stand-in. Generate with
  `python3 writer.py poiseuille_test.yaml` etc.

## Environment
meshpy installed cleanly from PyPI — writer.py's real mesh generation path
works as-is, no workaround needed. Julia 1.10.11 + HDF5.jl installed and
used to actually run every fix described below.

## Confirmed and fixed (3 bugs, all in the mesh-reading/driver layer)

1. **HDF5.jl axis-order reversal.** `read(fid, name)` on a multi-dimensional
   dataset comes back with dimensions AND indices fully reversed relative
   to how h5py/numpy wrote it (verified element-by-element against a real
   writer.py file: a `(407,3)` file dataset reads back as Julia size
   `(3,407)`; only `permutedims(raw, reverse(1:ndims))` recovers the
   correct correspondence). This silently truncated every real mesh to 3
   points/3 cells in `read_mesh`, and would `BoundsError` on
   `cell_vertex_normal` in `read_mesh_ns` for any real mesh. Fixed via new
   `h5read_c`/`h5write_c` helpers in `mg_driver.jl`, used everywhere the
   codebase touches HDF5.

2. **Wrong-sign pressure Poisson RHS.** `pressure_correction!` solved
   `A·p = +div(u*)/dt`, but `A` represents `-Laplace` (verified against a
   manufactured solution, 0.2% L2 error), and the target equation
   `Laplace(p) = div(u*)/dt` requires `A·p = -div(u*)/dt`. The old sign
   made the projection add divergence instead of removing it.

3. **Factor-of-2 mismatch in `cell_vertex_normal`.** writer.py's
   `_cell_vertex_normals` exports the full rotated-edge vector; every
   kernel in `ns_kernels.jl` that consumes it documents and requires the
   genuine median-dual face vector, which is half that (standard
   median-dual identity). Verified directly: feeding `p=x` through
   `gradient_from_scalar` and `u=(x,0)` through `divergence_from_velocity`
   both returned `2.0` instead of the exact `1.0` before the fix, exactly
   `1.0` after. Fixed by halving `cell_vertex_normal` when it's built in
   `read_mesh_ns` — a mesh-reading-layer fix, `ns_kernels.jl` untouched.

With all three fixed, the Poiseuille/Taylor-Green validation cases run to
completion with finite errors instead of diverging to NaN within a few
steps (previously: exponential blowup regardless of `dt`, ruling out an
ordinary CFL/stability explanation).

## Open issue — NOT fixed, needs your input

Poiseuille L2 error is ~0.79 and does not improve with more integration
time (identical at t=8, 24, 60 — a genuine wrong steady state, not an
under-resolved transient) or meaningfully with 2x mesh refinement
(0.79→0.76, far short of the ~4x reduction normal discretization error
would give).

Isolated as follows:
- Not convection: a Stokes-only variant (convective term forced to zero)
  reproduces the identical failure.
- Not the multigrid/pressure solver itself: a mixed Neumann/Dirichlet
  manufactured-solution test (same outflow-only-Dirichlet convention as
  the real pressure system) converges properly under refinement (8.5% →
  0.38% error, coarse to fine).
- Traced to `gradient_from_scalar`/`divergence_from_velocity`'s
  cell-averaging scheme (`p_avg` = mean of a cell's 3 nodal values,
  scattered by each `S_k`). This reconstruction is exact at interior
  vertices on this structured mesh (confirmed against both linear and
  quadratic manufactured fields) but has large, non-vanishing error at
  **boundary vertices**, which have fewer surrounding cells and so don't
  get the same cancellation. Hand-verified one such vertex by direct
  arithmetic against the kernel's own output — not an indexing bug, a
  real accuracy limitation of the scheme at boundaries, which then
  contaminates the whole domain through the elliptic pressure solve.

This lives in `ns_kernels.jl`'s numerical design, so per your instructions
I stopped and flagged it rather than changing the kernels myself. It
likely needs a decision on whether boundary vertices should get a
different (higher-order/nodal, rather than cell-averaged) gradient and
divergence treatment.

## Not yet done
- Von Kármán end-to-end run: deliberately held off — with the boundary
  accuracy issue live, Strouhal/Cd/Cl numbers from that run wouldn't be
  trustworthy.
- `make_test_mesh.jl` was referenced by `make_test_flow_cases.jl` but
  never uploaded; worked around by generating real writer.py `gridsplit`
  meshes instead (see the two new `.yaml` configs), which the task's own
  wording suggested as an acceptable substitute. The `write_ns_test_mesh`
  path in `make_test_flow_cases.jl` that depends on it is left in place
  (and fixed for the HDF5 axis issue) but untested.
- Obstacle-normal sign convention (flagged in `ns_driver.jl`'s own
  comments) not yet checked against a reference Cd/Cl — blocked on the
  above.
