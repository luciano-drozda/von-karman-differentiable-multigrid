# Loader.jl: read a Writer hierarchy into plain arrays, one set for each level.

struct Hier
    L::Int                          # number of levels
    nv::Vector{Int}                 # vertices of each level (index 1 is level 0, the coarsest)
    nc::Vector{Int}                 # cells of each level
    x::Vector{Vector{Float64}}
    y::Vector{Vector{Float64}}
    c2v::Vector{Matrix{Int64}}      # cell vertices, 1-based, positive orientation
    par::Vector{Matrix{Int64}}      # parents of each vertex (level 0: the vertex itself, twice)
    mk::Vector{Vector{Int64}}       # vertex markers
    box::Vector{Float64}
end

# Read the levels of a hierarchy. nlev > 0 keeps the first nlev levels only (the coarsest ones).
function load_hier(yaml::AbstractString; nlev::Int = 0)
    lv = Writer.load_hierarchy(yaml)
    L = nlev > 0 ? min(nlev, length(lv)) : length(lv)
    nv = Int[]; nc = Int[]
    x = Vector{Float64}[]; y = Vector{Float64}[]
    c2v = Matrix{Int64}[]; par = Matrix{Int64}[]; mk = Vector{Int64}[]
    for k in 1:L
        m = lv[k]
        push!(nv, size(m.pts, 1)); push!(nc, size(m.cells, 1))
        push!(x, Vector{Float64}(m.pts[:, 1])); push!(y, Vector{Float64}(m.pts[:, 2]))
        push!(c2v, Matrix{Int64}(m.cells))
        push!(mk, Vector{Int64}(m.ptMk))
        if k == 1
            push!(par, repeat(collect(1:size(m.pts, 1)), 1, 2))
        else
            push!(par, Matrix{Int64}(m.hierarchy.vertexParents))
        end
    end
    return Hier(L, nv, nc, x, y, c2v, par, mk, Vector{Float64}(lv[1].boxLength[1:2]))
end

# Vertices of level index k (1 = coarsest) whose marker is in a set.
marker_list(h::Hier, k::Int, markers) = Vector{Int64}(findall(m -> m in markers, h.mk[k]))

# Case: the hierarchy, the Dirichlet lists, the generated code and every array that the kernels need.
mutable struct Case
    h::Hier
    mod::Module
    texts::Any
    D::Dict{String,Any}             # arrays by argument name
    lv::Vector{Vector{Int64}}       # velocity Dirichlet vertices of each level
    lp::Vector{Vector{Int64}}       # pressure-correction Dirichlet vertices of each level
    cyl::Vector{Int64}              # cylinder vertices of the finest level (empty if none)
    cache::Dict{Any,Any}            # coarsest-level inverses by (list, a, b); emptied when the geometry changes
end

# Build the case: generate the code, evaluate it in a new module and allocate the arrays.
function setup_case(yaml::AbstractString; nlev::Int = 0, vel_markers = (1, 3, 4, 10), p_markers = (2,),
                    inflow_markers = (4,), inflow = (x, y) -> 0.0, cyl_marker = 10, name = "case")
    h = load_hier(yaml; nlev = nlev)
    L = h.L
    lv = [marker_list(h, k, vel_markers) for k in 1:L]
    lp = [marker_list(h, k, p_markers) for k in 1:L]
    texts = gen_case_texts(h.nv, h.nc, length.(lv), length.(lp))
    mod = Module(Symbol("Gen_", name))
    Base.include_string(mod, texts.geometry, "geometry.jl")
    for (nm, txt) in texts.roots
        Base.include_string(mod, txt, nm * ".jl")
    end
    Base.include_string(mod, texts.mg_solve, "mg_solve.jl")
    Base.include_string(mod, assemble(texts.lib["force_cyl"], texts.lib), "forces.jl")
    D = Dict{String,Any}()
    for k in 0:L-1
        n = h.nv[k+1]; c = h.nc[k+1]
        D["x$(k)"] = copy(h.x[k+1]); D["y$(k)"] = copy(h.y[k+1])
        D["c2v$(k)"] = h.c2v[k+1]; D["par$(k)"] = h.par[k+1]
        D["area$(k)"] = zeros(c); D["gx$(k)"] = zeros(c, 3); D["gy$(k)"] = zeros(c, 3)
        for s in ("m", "kd", "dg", "r", "e", "u", "f")
            D["$(s)$(k)"] = zeros(n)
        end
        D["lv$(k)"] = lv[k+1]; D["lp$(k)"] = lp[k+1]
    end
    F = L - 1
    n = h.nv[L]
    for s in ("ux", "uy", "p", "uxo", "uyo", "unx", "uny", "pn", "wx", "wy", "cvx", "cvy", "gpx", "gpy", "fx", "fy", "sx", "sy", "dv", "phi", "fp", "qx", "qy")
        D[s] = zeros(n)
    end
    for sname in ("kx", "ky")
        D[sname] = zeros(n)
    end
    D["fout"] = zeros(2)
    D["uq"] = zeros(h.nv[end]); D["rq"] = zeros(h.nv[end])
    D["rnv"] = zeros(1); D["nitx"] = zeros(1); D["nity"] = zeros(1); D["nitp"] = zeros(1)
    # unit-amplitude Dirichlet values of the velocity on the finest list
    vbx = zeros(length(lv[L])); vby = zeros(length(lv[L]))
    for (j, v) in enumerate(lv[L])
        if h.mk[L][v] in inflow_markers
            vbx[j] = inflow(h.x[L][v], h.y[L][v])
        end
    end
    D["vbx"] = vbx; D["vby"] = vby
    cyl = marker_list(h, L, (cyl_marker,))
    c = Case(h, mod, texts, D, lv, lp, cyl, Dict{Any,Any}())
    geometry!(c)
    estimate_lmax!(c)
    return c
end

# Compute the geometry of all levels from the level 0 coordinates in c.D["x0"], c.D["y0"].
function geometry!(c::Case)
    args = geo_argnames(c.h.L)
    Base.invokelatest(c.mod.root_geometry, (c.D[a] for a in args)...)
    empty!(c.cache)
    return nothing
end

# Call a root of the step with the arrays of the case. prm is the parameter vector; ab the pair [a, b] of the operator root.
function call_root!(c::Case, root::String, prm)
    D = c.D
    vals = [a == "prm" ? prm : D[a] for a in c.texts.rootargs[root]]
    Base.invokelatest(getfield(c.mod, Symbol(root)), vals...)
    return nothing
end

# One time step. The arrays ux, uy, p, uxo, uyo are the state. The result goes to unx, uny, pn.
# s holds the solver controls (see default_controls). Three stages and three linear solves:
# pre, solve for the x- and y-velocity, mid, solve for the pressure correction, post.
function step_call!(c::Case, prm::Vector{Float64}, s)
    D = c.D
    call_root!(c, "root_pre", prm)
    a_v = prm[3] / prm[2]; b_v = prm[1]
    D["nitx"][1] = solve!(c, :v, a_v, b_v, D["sx"], D["fx"], s)
    D["nity"][1] = solve!(c, :v, a_v, b_v, D["sy"], D["fy"], s)
    call_root!(c, "root_mid", prm)
    D["nitp"][1] = solve!(c, :p, 0.0, 1.0, D["phi"], D["fp"], s)
    call_root!(c, "root_post", prm)
    return nothing
end

# Solver controls. cdeg, cratio: degree and interval ratio of the Chebyshev smoother. nu1, nu2: smoother applications
# before and after the coarse correction. cdeg0, cratio0, ncs: Chebyshev solve on the coarsest level (not used: the coarsest solve is a dense inverse).
# ncs: its applications. rtol, atol: relative and absolute tolerance on the residual 2-norm.
# maxit: cap on the cycles.
default_controls() = (cdeg = 4, cratio = 16.0, cdeg0 = 120, cratio0 = 4000.0, nu1 = 1, nu2 = 1, ncs = 1, rtol = 1.0e-10, atol = 1.0e-13, maxit = 200)

# Inverse of the coarsest matrix a M + b K with unit rows at the Dirichlet vertices, cached until a, b or the geometry change.
function coarse_inverse!(c::Case, which::Symbol, a, b)
    key = (which, Float64(a), Float64(b))
    haskey(c.cache, key) && return c.cache[key]
    D = c.D
    lst = which == :v ? D["lv0"] : D["lp0"]
    inv0 = coarse_inverse(Float64(a), Float64(b), D["c2v0"], D["area0"], D["gx0"], D["gy0"], D["m0"], lst)
    length(c.cache) > 8 && empty!(c.cache)
    c.cache[key] = inv0
    return inv0
end

# Solve (a M + b K) u = f at the finest level with the velocity lists (which = :v) or the pressure lists (:p).
# u holds the first guess, with the Dirichlet values already set. Returns the number of cycles.
function solve!(c::Case, which::Symbol, a, b, u, f, s = default_controls())
    F = c.h.L - 1
    D = c.D
    args = Any[Float64(a), Float64(b), s.cdeg, s.cratio, s.cdeg0, s.cratio0, s.nu1, s.nu2, s.ncs, s.rtol, s.atol, s.maxit, D["lmax"]]
    c.texts.coarse == :dense && push!(args, coarse_inverse!(c, which, a, b))
    append!(args, [length(which == :v ? D["lv$(k)"] : D["lp$(k)"]) for k in 0:F])
    for k in 0:F, nm in lvl_arrays(k)
        if nm == "lst$(k)"
            push!(args, which == :v ? D["lv$(k)"] : D["lp$(k)"])
        elseif k == F && nm == "u$(k)"
            push!(args, u)
        elseif k == F && nm == "f$(k)"
            push!(args, f)
        else
            push!(args, D[nm])
        end
    end
    nit = zeros(1)
    push!(args, D["rnv"], nit)
    Base.invokelatest(c.mod.mg_solve, args...)
    return Int(nit[1])
end

# 2-norm of the residual f - (a M + b K) u at the free vertices of the finest level.
function residual_norm(c::Case, which::Symbol, a, b, u, f)
    F = c.h.L - 1
    D = c.D
    r = zeros(c.h.nv[end])
    lst = which == :v ? D["lv$(F)"] : D["lp$(F)"]
    Base.invokelatest(c.mod.residual_set, Float64(a), Float64(b), u, f, D["c2v$(F)"], D["area$(F)"], D["gx$(F)"], D["gy$(F)"],
        D["m$(F)"], lst, length(lst), c.h.nc[end], c.h.nv[end], r)
    return norm(r)
end

# Upper bound of the eigenvalues of D^-1 K on every level (host code, not differentiated).
# Two estimates: the Gershgorin bound (always safe) and a power iteration with a safety factor.
# The smaller one is used. The bound is safe for D^-1 (a M + b K) too, because the mass term has eigenvalue 1.
function estimate_lmax!(c::Case; iters = 200, safety = 1.25)
    L = c.h.L
    lmax = ones(L)
    D = c.D
    for k in 0:L-1
        n = c.h.nv[k+1]
        # Gershgorin: largest ratio of the absolute row sum to the diagonal
        rs = zeros(n)
        c2v = D["c2v$(k)"]; area = D["area$(k)"]; gx = D["gx$(k)"]; gy = D["gy$(k)"]
        for e in 1:c.h.nc[k+1], i in 1:3, j in 1:3
            rs[c2v[e, i]] += area[e] * abs(gx[e, i] * gx[e, j] + gy[e, i] * gy[e, j])
        end
        gersh = maximum(rs ./ D["kd$(k)"])
        # power iteration
        v = [sin(1.7 * i) + 0.3 for i in 1:n]
        y = zeros(n)
        lam = 1.0
        for _ in 1:iters
            Base.invokelatest(c.mod.helm_apply, 0.0, 1.0, v, c2v, area, gx, gy, D["m$(k)"], c.h.nc[k+1], n, y)
            y ./= D["kd$(k)"]
            lam = norm(y) / norm(v)
            v .= y ./ norm(y)
        end
        lmax[k+1] = max(1.0, min(gersh, safety * lam))
    end
    D["lmax"] = lmax
    return lmax
end

# Force of the fluid on the cylinder (marker cyl_marker) for the current state, per unit density.
function cyl_force(c::Case, nu)
    D = c.D
    F = c.h.L - 1
    Base.invokelatest(c.mod.force_cyl, D["ux"], D["uy"], D["p"], Float64(nu), D["c2v$(F)"], D["area$(F)"], D["gx$(F)"], D["gy$(F)"],
        D["m$(F)"], c.cyl, length(c.cyl), c.h.nc[end], c.h.nv[end], D["kx"], D["ky"], D["gpx"], D["gpy"], D["cvx"], D["cvy"], D["fout"])
    return (D["fout"][1], D["fout"][2])
end

# P1 interpolation weights at a point: the containing cell of the finest level (host search) and the barycentric weights.
function locate(c::Case, px, py)
    F = c.h.L
    x, y, c2v = c.h.x[F], c.h.y[F], c.h.c2v[F]
    for e in 1:size(c2v, 1)
        a, b, d = c2v[e, 1], c2v[e, 2], c2v[e, 3]
        det = (x[b] - x[a]) * (y[d] - y[a]) - (x[d] - x[a]) * (y[b] - y[a])
        l2 = ((px - x[a]) * (y[d] - y[a]) - (x[d] - x[a]) * (py - y[a])) / det
        l3 = ((x[b] - x[a]) * (py - y[a]) - (px - x[a]) * (y[b] - y[a])) / det
        l1 = 1 - l2 - l3
        if l1 >= -1e-12 && l2 >= -1e-12 && l3 >= -1e-12
            return (cell = e, verts = (a, b, d), w = (l1, l2, l3))
        end
    end
    error("point not in the mesh")
end
interp(loc, f) = loc.w[1] * f[loc.verts[1]] + loc.w[2] * f[loc.verts[2]] + loc.w[3] * f[loc.verts[3]]
