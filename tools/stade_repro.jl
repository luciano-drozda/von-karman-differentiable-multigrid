# Reproducers for STADE (observed on v0.6.0 and on v0.9.0, main of 2026-12-10).
#
#   julia --project=<env with STADE> tools/stade_repro.jl
#
# Case 1 `monolithic`: two solves in one kernel, the right-hand side of the second reads the first guess of its own unknown.
#   0.6.0 and 0.9.0: keeps the unrolled reverse ("the state `p` is read ... before a solve loop overwrites it").
#   The same three parts as separate kernels (part_*) take the fixed-point reverse.
# Case 2 `deep_nest`: a solve whose body nests three loops.
#   0.6.0: keeps the unrolled reverse ("nests loops deeper than 2"). 0.9.0: takes the fixed-point reverse (limit raised to 4).
# Case 3 `nested_inline` (appended below): a kernel passes an expression argument to another kernel and is inlined into a root.
#   0.9.0 and 0.10.0: stade_adjoint_file fails with "`__inl_inner_1_3_middle_c1` in `root` starts with `__`, which STADE reserves".
#   0.6.0 and 0.10.1 and later: works.
using STADE

solve1 = """
    rn = 1.0
    for k1 = 1:maxit
        if rn > tol
            rn = 0.0
            for i = 2:n + 1
                un = (f[i] + u[i - 1] + u[i + 1]) / (a[1] + 2.0)
                rn = rn + (un - u[i]) * (un - u[i])
                u[i] = un
            end
        end
    end
"""
solve2 = """
    rm = 1.0
    for k2 = 1:maxit
        if rm > tol
            rm = 0.0
            for j = 2:n + 1
                pn = (g[j] + p[j - 1] + p[j + 1]) / 2.0
                rm = rm + (pn - p[j]) * (pn - p[j])
                p[j] = pn
            end
        end
    end
"""
rhs = """
    for i2 = 2:n + 1
        g[i2] = u[i2 + 1] - u[i2 - 1] + p[i2] * u[i2]   # reads the old p, which solve 2 overwrites
    end
"""

kernels = Dict(
    # 1. solve 1, right-hand side that reads the first guess p, solve 2: all in one kernel
    "monolithic" => "function monolithic(a, f, u, p, g, tol, n, maxit)\n$solve1$rhs$solve2    return nothing\nend\n",
    # 2. the same three parts as separate kernels (roots)
    "part_solve1" => "function part_solve1(a, f, u, tol, n, maxit)\n$solve1    return nothing\nend\n",
    "part_rhs"    => "function part_rhs(u, p, g, n)\n$rhs    return nothing\nend\n",
    "part_solve2" => "function part_solve2(g, p, tol, n, maxit)\n$solve2    return nothing\nend\n",
    # 3. a single solve whose body nests three loops (levels x sweeps x points), as a V-cycle does
    "deep_nest" => """
function deep_nest(a, f, u, tol, n, nl, ns, maxit)
    rn = 1.0
    for k1 = 1:maxit
        if rn > tol
            rn = 0.0
            for l = 1:nl
                for s = 1:ns
                    for i = 2:n + 1
                        un = (f[i] + u[i - 1] + u[i + 1]) / (a[1] + 2.0)
                        rn = rn + (un - u[i]) * (un - u[i])
                        u[i] = un
                    end
                end
            end
        end
    end
    return nothing
end
""",
)

mktempdir() do dir
    for name in ["monolithic", "part_solve1", "part_rhs", "part_solve2", "deep_nest"]
        fin = joinpath(dir, name * ".jl")
        write(fin, kernels[name])
        println("== ", name)
        stade_adjoint_file(fin, joinpath(dir, name * "_b.jl"); keep_push_pop = false)
    end
end

# Case 3: the file must be named after its root kernel.
mktempdir() do dir
    fin = joinpath(dir, "root.jl")
    write(fin, """
function inner(x, y, s)
    for i = 1:3
        y[i] = s * x[i]
    end
    return nothing
end
function middle(x, y, c)
    inner(x, y, 2.0 * c)
    return nothing
end
function root(x, y, c)
    middle(x, y, c)
    return nothing
end
""")
    println("== nested_inline")
    try
        stade_adjoint_file(fin, joinpath(dir, "root_b.jl"))
        println("   ok")
    catch e
        println("   ERROR: ", first(split(sprint(showerror, e), "\n")))
    end
end
