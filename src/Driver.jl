# Driver.jl: time stepping on the host. The state arrays live in c.D.

# BDF2 and extrapolation weights. The first step is backward Euler with a constant extrapolation.
bdf_weights(first::Bool) = first ? (c0 = 1.0, c1 = 1.0, c2 = 0.0, e1 = 1.0, e2 = 0.0) : (c0 = 1.5, c1 = 2.0, c2 = -0.5, e1 = 2.0, e2 = -1.0)

# Fill the state with zero velocity and zero pressure. The Dirichlet vertices of the velocity get amp times the unit values.
function init_state!(c::Case; amp = 0.0)
    D = c.D
    for s in ("ux", "uy", "p", "uxo", "uyo", "unx", "uny", "pn")
        fill!(D[s], 0.0)
    end
    F = c.h.L - 1
    lst = D["lv$(F)"]
    for (j, v) in enumerate(lst)
        D["ux"][v] = amp * D["vbx"][j]; D["uxo"][v] = D["ux"][v]
        D["uy"][v] = amp * D["vby"][j]; D["uyo"][v] = D["uy"][v]
    end
    return nothing
end

# Parameter vector of the step kernel.
make_prm(; nu, dt, amp, chi = 0.0, cstab = 0.0, epsv = 1e-8, first = false) =
    (w = bdf_weights(first); [nu, dt, w.c0, w.c1, w.c2, w.e1, w.e2, amp, chi, cstab, epsv])

# Rotate the state: n-1 <- n, n <- n+1.
function rotate_state!(c::Case)
    D = c.D
    D["uxo"], D["ux"], D["unx"] = D["ux"], D["unx"], D["uxo"]
    D["uyo"], D["uy"], D["uny"] = D["uy"], D["uny"], D["uyo"]
    D["p"], D["pn"] = D["pn"], D["p"]
    return nothing
end

# Advance nsteps steps. amp_of(t) gives the inflow amplitude at time t. The first call after init_state! uses backward Euler.
# Returns the time reached and the largest number of cycles of any solve.
function advance!(c::Case, nsteps::Int; nu, dt, amp_of, t0 = 0.0, chi = 0.0, cstab = 0.0, ctl = default_controls(),
                  first = true, callback = nothing)
    t = t0
    maxcyc = 0
    for n in 1:nsteps
        t += dt
        prm = make_prm(; nu = nu, dt = dt, amp = amp_of(t), chi = chi, cstab = cstab, first = first && n == 1)
        step_call!(c, prm, ctl)
        maxcyc = max(maxcyc, Int(max(c.D["nitx"][1], c.D["nity"][1], c.D["nitp"][1])))
        rotate_state!(c)
        callback === nothing || callback(n, t, c)
    end
    return t, maxcyc
end
