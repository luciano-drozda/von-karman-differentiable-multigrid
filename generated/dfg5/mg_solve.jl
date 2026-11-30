# add_to(u, e, nv)
#
# Add a field to another field.
#
# u: field, changed in place
# e: field to add
# nv: number of entries
function add_to(u, e, nv)
    for i = 1:nv
        u[i] = u[i] + e[i]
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

# dense_solve(ainv, f, u, n)
#
# u = ainv * f with a dense matrix. This is the coarsest-level solve of the multigrid cycle: ainv is the inverse
# of the coarsest matrix (with unit rows at the Dirichlet vertices), computed on the host.
#
# ainv: dense matrix, shape (n, n)
# f: input vector
# u: output vector
# n: size
function dense_solve(ainv, f, u, n)
    for i = 1:n
        s = 0.0
        for j = 1:n
            s = s + ainv[i, j] * f[j]
        end
        u[i] = s
    end
    return nothing
end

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

# fill_zero(u, nv)
#
# Set a whole field to zero.
#
# u: field, changed in place
# nv: number of entries
function fill_zero(u, nv)
    for i = 1:nv
        u[i] = 0.0
    end
    return nothing
end

# helm_apply(a, b, u, c2v, area, gx, gy, m, nc, nv, y)
#
# Matrix-free product y = (a M + b K) u with the lumped mass M and the P1 stiffness K.
#
# a: weight of the mass term
# b: weight of the stiffness term
# u: input field
# c2v: vertices of each cell, shape (nc, 3)
# area: area of each cell
# gx: x-derivatives of the basis functions, shape (nc, 3)
# gy: y-derivatives of the basis functions, shape (nc, 3)
# m: lumped mass of each vertex
# nc: number of cells
# nv: number of vertices
# y: output field
function helm_apply(a, b, u, c2v, area, gx, gy, m, nc, nv, y)
    # mass term, one independent iteration for each vertex
    for i = 1:nv
        y[i] = a * m[i] * u[i]
    end
    # stiffness term, scatter-add from each cell
    for c = 1:nc
        n1 = c2v[c, 1]
        n2 = c2v[c, 2]
        n3 = c2v[c, 3]
        ux = gx[c, 1] * u[n1] + gx[c, 2] * u[n2] + gx[c, 3] * u[n3]
        uy = gy[c, 1] * u[n1] + gy[c, 2] * u[n2] + gy[c, 3] * u[n3]
        w = b * area[c]
        y[n1] = y[n1] + w * (gx[c, 1] * ux + gy[c, 1] * uy)
        y[n2] = y[n2] + w * (gx[c, 2] * ux + gy[c, 2] * uy)
        y[n3] = y[n3] + w * (gx[c, 3] * ux + gy[c, 3] * uy)
    end
    return nothing
end

# prolong_set(uc, par, nv, e)
#
# Interpolate a coarse field to the fine level: e_i = 0.5 (uc[p1] + uc[p2]) with the two parents of vertex i.
# A coarse vertex has itself twice as parents, so its value is copied.
#
# uc: coarse field
# par: parents of each fine vertex, shape (nv, 2)
# nv: number of fine vertices
# e: output, fine field
function prolong_set(uc, par, nv, e)
    for i = 1:nv
        p1 = par[i, 1]
        p2 = par[i, 2]
        e[i] = 0.5 * (uc[p1] + uc[p2])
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

# restrict_to(rf, par, nvf, nvc, rc)
#
# Transpose of the interpolation: scatter-add of half of each fine value to each of its two parents.
#
# rf: fine field
# par: parents of each fine vertex, shape (nvf, 2)
# nvf: number of fine vertices
# nvc: number of coarse vertices
# rc: output, coarse field
function restrict_to(rf, par, nvf, nvc, rc)
    for j = 1:nvc
        rc[j] = 0.0
    end
    for i = 1:nvf
        p1 = par[i, 1]
        p2 = par[i, 2]
        h = 0.5 * rf[i]
        rc[p1] = rc[p1] + h
        rc[p2] = rc[p2] + h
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

# zero_at(u, lst, nb)
#
# Set a field to zero at the vertices of a list. The vertices of the list are all different.
#
# u: field, changed in place
# lst: vertex numbers
# nb: number of entries of the list
function zero_at(u, lst, nb)
    for k = 1:nb
        v = lst[k]
        u[v] = 0.0
    end
    return nothing
end

# mg_solve(a, b, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, ainv0, nb0, nb1, nb2, nb3, nb4, c2v0, area0, gx0, gy0, m0, kd0, dg0, lst0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lst1, r1, e1, u1, f1, par1, c2v2, area2, gx2, gy2, m2, kd2, dg2, lst2, r2, e2, u2, f2, par2, c2v3, area3, gx3, gy3, m3, kd3, dg3, lst3, r3, e3, u3, f3, par3, c2v4, area4, gx4, gy4, m4, kd4, dg4, lst4, r4, e4, u4, f4, par4, rnv, niter)
#
# Multigrid V-cycles for (a M + b K) u = f with Dirichlet vertices. The cycles repeat in a counted loop
# with a guard, until the squared residual at the finest level is at most rtol^2 times the squared norm of f plus atol^2.
# Level 0 is the coarsest level and level 4 is the finest. The finest u holds the first guess and the result.
#
# a, b: weights of the mass and the stiffness term
# cdeg, cratio: degree of the Chebyshev smoother and the ratio of its damped interval; lmax: upper eigenvalue bound of each level
# ainv0: inverse of the coarsest matrix with unit rows at the Dirichlet vertices (cdeg0, cratio0 and ncs are not used)
# nu1, nu2: smoother applications before and after the coarse correction
# rtol, atol: relative and absolute tolerance on the 2-norm of the residual; maxit: cap on the cycles
# nb0 ... nbF: lengths of the Dirichlet lists of the levels
# c2v, area, gx, gy, m, kd: geometry of each level; par: parents of the vertices of each level above 0
# dg, r, e: scratch arrays of each level; lst: Dirichlet vertices of each level
# u, f: solution and right-hand side of each level (only the finest ones are used on entry)
# rnv: length-1 scratch for the norms; niter: length-1 output, number of cycles done
function mg_solve(a, b, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, ainv0, nb0, nb1, nb2, nb3, nb4, c2v0, area0, gx0, gy0, m0, kd0, dg0, lst0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lst1, r1, e1, u1, f1, par1, c2v2, area2, gx2, gy2, m2, kd2, dg2, lst2, r2, e2, u2, f2, par2, c2v3, area3, gx3, gy3, m3, kd3, dg3, lst3, r3, e3, u3, f3, par3, c2v4, area4, gx4, gy4, m4, kd4, dg4, lst4, r4, e4, u4, f4, par4, rnv, niter)
    # diagonal of the matrix on every level
    diag_set(a, b, m0, kd0, 274, dg0)
    diag_set(a, b, m1, kd1, 1002, dg1)
    diag_set(a, b, m2, kd2, 3820, dg2)
    diag_set(a, b, m3, kd3, 14904, dg3)
    diag_set(a, b, m4, kd4, 58864, dg4)
    # the right-hand side has no meaning at a Dirichlet vertex
    zero_at(f4, lst4, nb4)
    sqnorm_set(f4, 58864, rnv)
    tolsq = rtol * rtol * rnv[1] + atol * atol
    residual_set(a, b, u4, f4, c2v4, area4, gx4, gy4, m4, lst4, nb4, 116224, 58864, r4)
    sqnorm_set(r4, 58864, rnv)
    rn = rnv[1]
    niter[1] = 0.0
    for kk = 1:maxit
        if rn > tolsq
            # level 4: pre-smooth, residual, restrict to level 3
            for sa1 = 1:nu1
                cheb_sweep(a, b, lmax[5], cratio, cdeg, u4, f4, r4, e4, dg4, c2v4, area4, gx4, gy4, m4, lst4, nb4, 116224, 58864)
            end
            residual_set(a, b, u4, f4, c2v4, area4, gx4, gy4, m4, lst4, nb4, 116224, 58864, r4)
            restrict_to(r4, par4, 58864, 14904, f3)
            zero_at(f3, lst3, nb3)
            fill_zero(u3, 14904)
            # level 3: pre-smooth, residual, restrict to level 2
            for sa2 = 1:nu1
                cheb_sweep(a, b, lmax[4], cratio, cdeg, u3, f3, r3, e3, dg3, c2v3, area3, gx3, gy3, m3, lst3, nb3, 29056, 14904)
            end
            residual_set(a, b, u3, f3, c2v3, area3, gx3, gy3, m3, lst3, nb3, 29056, 14904, r3)
            restrict_to(r3, par3, 14904, 3820, f2)
            zero_at(f2, lst2, nb2)
            fill_zero(u2, 3820)
            # level 2: pre-smooth, residual, restrict to level 1
            for sa3 = 1:nu1
                cheb_sweep(a, b, lmax[3], cratio, cdeg, u2, f2, r2, e2, dg2, c2v2, area2, gx2, gy2, m2, lst2, nb2, 7264, 3820)
            end
            residual_set(a, b, u2, f2, c2v2, area2, gx2, gy2, m2, lst2, nb2, 7264, 3820, r2)
            restrict_to(r2, par2, 3820, 1002, f1)
            zero_at(f1, lst1, nb1)
            fill_zero(u1, 1002)
            # level 1: pre-smooth, residual, restrict to level 0
            for sa4 = 1:nu1
                cheb_sweep(a, b, lmax[2], cratio, cdeg, u1, f1, r1, e1, dg1, c2v1, area1, gx1, gy1, m1, lst1, nb1, 1816, 1002)
            end
            residual_set(a, b, u1, f1, c2v1, area1, gx1, gy1, m1, lst1, nb1, 1816, 1002, r1)
            restrict_to(r1, par1, 1002, 274, f0)
            zero_at(f0, lst0, nb0)
            fill_zero(u0, 274)
            # coarsest level: dense inverse
            dense_solve(ainv0, f0, u0, 274)
            # level 1: prolong the correction, post-smooth
            prolong_set(u0, par1, 1002, e1)
            zero_at(e1, lst1, nb1)
            add_to(u1, e1, 1002)
            for sc5 = 1:nu2
                cheb_sweep(a, b, lmax[2], cratio, cdeg, u1, f1, r1, e1, dg1, c2v1, area1, gx1, gy1, m1, lst1, nb1, 1816, 1002)
            end
            # level 2: prolong the correction, post-smooth
            prolong_set(u1, par2, 3820, e2)
            zero_at(e2, lst2, nb2)
            add_to(u2, e2, 3820)
            for sc6 = 1:nu2
                cheb_sweep(a, b, lmax[3], cratio, cdeg, u2, f2, r2, e2, dg2, c2v2, area2, gx2, gy2, m2, lst2, nb2, 7264, 3820)
            end
            # level 3: prolong the correction, post-smooth
            prolong_set(u2, par3, 14904, e3)
            zero_at(e3, lst3, nb3)
            add_to(u3, e3, 14904)
            for sc7 = 1:nu2
                cheb_sweep(a, b, lmax[4], cratio, cdeg, u3, f3, r3, e3, dg3, c2v3, area3, gx3, gy3, m3, lst3, nb3, 29056, 14904)
            end
            # level 4: prolong the correction, post-smooth
            prolong_set(u3, par4, 58864, e4)
            zero_at(e4, lst4, nb4)
            add_to(u4, e4, 58864)
            for sc8 = 1:nu2
                cheb_sweep(a, b, lmax[5], cratio, cdeg, u4, f4, r4, e4, dg4, c2v4, area4, gx4, gy4, m4, lst4, nb4, 116224, 58864)
            end
            # residual at the finest level and its squared norm
            residual_set(a, b, u4, f4, c2v4, area4, gx4, gy4, m4, lst4, nb4, 116224, 58864, r4)
            sqnorm_set(r4, 58864, rnv)
            rn = rnv[1]
            niter[1] = niter[1] + 1.0
        end
    end
    return nothing
end
