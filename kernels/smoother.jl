# diag_set(a, b, m, kd, nv, dg)
#
# Diagonal of the matrix a M + b K.
#
# a: weight of the mass term
# b: weight of the stiffness term
# m: lumped mass of each vertex
# kd: stiffness diagonal of each vertex
# nv: number of vertices
# dg: output, diagonal
function diag_set(a, b, m, kd, nv, dg)
    for i = 1:nv
        dg[i] = a * m[i] + b * kd[i]
    end
    return nothing
end

# residual_set(a, b, u, f, c2v, area, gx, gy, m, lst, nb, nc, nv, r)
#
# Residual r = f - (a M + b K) u. It is zero at the vertices of the Dirichlet list.
#
# a: weight of the mass term
# b: weight of the stiffness term
# u: current field
# f: right-hand side
# c2v: vertices of each cell, shape (nc, 3)
# area: area of each cell
# gx: x-derivatives of the basis functions, shape (nc, 3)
# gy: y-derivatives of the basis functions, shape (nc, 3)
# m: lumped mass of each vertex
# lst: Dirichlet vertices
# nb: number of Dirichlet vertices
# nc: number of cells
# nv: number of vertices
# r: output, residual
function residual_set(a, b, u, f, c2v, area, gx, gy, m, lst, nb, nc, nv, r)
    helm_apply(a, b, u, c2v, area, gx, gy, m, nc, nv, r)
    for i = 1:nv
        r[i] = f[i] - r[i]
    end
    # a Dirichlet vertex keeps its value
    zero_at(r, lst, nb)
    return nothing
end

# jacobi_sweep(a, b, omega, u, f, r, dg, c2v, area, gx, gy, m, lst, nb, nc, nv)
#
# One weighted Jacobi sweep. The residual goes to r. Every vertex is then updated independently.
#
# a: weight of the mass term
# b: weight of the stiffness term
# omega: Jacobi weight
# u: field, changed in place
# f: right-hand side
# r: scratch field for the residual
# dg: diagonal of the matrix
# c2v: vertices of each cell, shape (nc, 3)
# area: area of each cell
# gx: x-derivatives of the basis functions, shape (nc, 3)
# gy: y-derivatives of the basis functions, shape (nc, 3)
# m: lumped mass of each vertex
# lst: Dirichlet vertices
# nb: number of Dirichlet vertices
# nc: number of cells
# nv: number of vertices
function jacobi_sweep(a, b, omega, u, f, r, dg, c2v, area, gx, gy, m, lst, nb, nc, nv)
    residual_set(a, b, u, f, c2v, area, gx, gy, m, lst, nb, nc, nv, r)
    for i = 1:nv
        u[i] = u[i] + omega * r[i] / dg[i]
    end
    return nothing
end

# sqnorm_set(r, nv, s)
#
# Squared 2-norm of a field.
#
# r: field
# nv: number of entries
# s: length-1 output
function sqnorm_set(r, nv, s)
    s[1] = 0.0
    for i = 1:nv
        s[1] = s[1] + r[i] * r[i]
    end
    return nothing
end

# cheb_sweep(a, b, lmax, ratio, deg, u, f, r, d, dg, c2v, area, gx, gy, m, lst, nb, nc, nv)
#
# Chebyshev smoother of degree deg for (a M + b K) u = f, preconditioned with the inverse diagonal. It damps the
# eigenvalues of the preconditioned matrix between lmax / ratio and lmax. Each step needs one operator application
# and independent vertex loops. The scalar recurrence runs over the degree only.
#
# a: weight of the mass term
# b: weight of the stiffness term
# lmax: upper bound of the eigenvalues of the preconditioned matrix
# ratio: lmax divided by the lower end of the damped interval
# deg: degree of the polynomial, 1 or more
# u: field, changed in place
# f: right-hand side
# r: scratch field for the residual
# d: scratch field for the update
# dg: diagonal of the matrix
# c2v: vertices of each cell, shape (nc, 3)
# area: area of each cell
# gx: x-derivatives of the basis functions, shape (nc, 3)
# gy: y-derivatives of the basis functions, shape (nc, 3)
# m: lumped mass of each vertex
# lst: Dirichlet vertices
# nb: number of Dirichlet vertices
# nc: number of cells
# nv: number of vertices
function cheb_sweep(a, b, lmax, ratio, deg, u, f, r, d, dg, c2v, area, gx, gy, m, lst, nb, nc, nv)
    lmin = lmax / ratio
    theta = 0.5 * (lmax + lmin)
    delta = 0.5 * (lmax - lmin)
    sig = theta / delta
    rho = 1.0 / sig
    # first step
    residual_set(a, b, u, f, c2v, area, gx, gy, m, lst, nb, nc, nv, r)
    for i = 1:nv
        d[i] = r[i] / (dg[i] * theta)
        u[i] = u[i] + d[i]
    end
    # three-term recurrence of the Chebyshev polynomial
    for j = 2:deg
        rho1 = 1.0 / (2.0 * sig - rho)
        residual_set(a, b, u, f, c2v, area, gx, gy, m, lst, nb, nc, nv, r)
        for i2 = 1:nv
            d[i2] = rho1 * rho * d[i2] + 2.0 * rho1 / delta * r[i2] / dg[i2]
            u[i2] = u[i2] + d[i2]
        end
        rho = rho1
    end
    return nothing
end
