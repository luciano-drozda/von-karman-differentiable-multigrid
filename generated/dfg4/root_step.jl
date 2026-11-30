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

# conv_apply(wx, wy, ux, uy, c2v, area, gx, gy, cstab, eps, nc, nv, cx, cy)
#
# Convective term in skew-symmetric form, (w . grad) u + 0.5 (div w) u, tested with the basis functions.
# The convecting velocity w is evaluated at the cell centroid. An optional streamline-diffusion term adds
# stability. It is zero when cstab is zero.
#
# wx: x-component of the convecting velocity
# wy: y-component of the convecting velocity
# ux: x-component of the convected velocity
# uy: y-component of the convected velocity
# c2v: vertices of each cell, shape (nc, 3)
# area: area of each cell
# gx: x-derivatives of the basis functions, shape (nc, 3)
# gy: y-derivatives of the basis functions, shape (nc, 3)
# cstab: weight of the streamline diffusion
# eps: small number that keeps the velocity magnitude smooth at zero
# nc: number of cells
# nv: number of vertices
# cx: output, x-component of the term
# cy: output, y-component of the term
function conv_apply(wx, wy, ux, uy, c2v, area, gx, gy, cstab, eps, nc, nv, cx, cy)
    for i = 1:nv
        cx[i] = 0.0
        cy[i] = 0.0
    end
    for c = 1:nc
        n1 = c2v[c, 1]
        n2 = c2v[c, 2]
        n3 = c2v[c, 3]
        a = area[c]
        # centroid value of the convecting velocity
        wcx = (wx[n1] + wx[n2] + wx[n3]) / 3.0
        wcy = (wy[n1] + wy[n2] + wy[n3]) / 3.0
        divw = gx[c, 1] * wx[n1] + gx[c, 2] * wx[n2] + gx[c, 3] * wx[n3] + gy[c, 1] * wy[n1] + gy[c, 2] * wy[n2] + gy[c, 3] * wy[n3]
        # constant gradients of the convected velocity
        uxx = gx[c, 1] * ux[n1] + gx[c, 2] * ux[n2] + gx[c, 3] * ux[n3]
        uxy = gy[c, 1] * ux[n1] + gy[c, 2] * ux[n2] + gy[c, 3] * ux[n3]
        uyx = gx[c, 1] * uy[n1] + gx[c, 2] * uy[n2] + gx[c, 3] * uy[n3]
        uyy = gy[c, 1] * uy[n1] + gy[c, 2] * uy[n2] + gy[c, 3] * uy[n3]
        ucx = (ux[n1] + ux[n2] + ux[n3]) / 3.0
        ucy = (uy[n1] + uy[n2] + uy[n3]) / 3.0
        adx = wcx * uxx + wcy * uxy
        ady = wcx * uyx + wcy * uyy
        tx = a / 3.0 * (adx + 0.5 * divw * ucx)
        ty = a / 3.0 * (ady + 0.5 * divw * ucy)
        # streamline diffusion weight: tau * area, with tau = cstab * h / |w|
        tau = cstab * sqrt(2.0 * a) / sqrt(wcx * wcx + wcy * wcy + eps)
        sx = tau * a * adx
        sy = tau * a * ady
        cx[n1] = cx[n1] + tx + sx * (wcx * gx[c, 1] + wcy * gy[c, 1])
        cx[n2] = cx[n2] + tx + sx * (wcx * gx[c, 2] + wcy * gy[c, 2])
        cx[n3] = cx[n3] + tx + sx * (wcx * gx[c, 3] + wcy * gy[c, 3])
        cy[n1] = cy[n1] + ty + sy * (wcx * gx[c, 1] + wcy * gy[c, 1])
        cy[n2] = cy[n2] + ty + sy * (wcx * gx[c, 2] + wcy * gy[c, 2])
        cy[n3] = cy[n3] + ty + sy * (wcx * gx[c, 3] + wcy * gy[c, 3])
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

# div_apply(ux, uy, c2v, area, gx, gy, nc, nv, dv)
#
# Weak divergence of a P1 velocity: dv_i = integral of (basis i) times div u.
#
# ux: x-component of the velocity
# uy: y-component of the velocity
# c2v: vertices of each cell, shape (nc, 3)
# area: area of each cell
# gx: x-derivatives of the basis functions, shape (nc, 3)
# gy: y-derivatives of the basis functions, shape (nc, 3)
# nc: number of cells
# nv: number of vertices
# dv: output field
function div_apply(ux, uy, c2v, area, gx, gy, nc, nv, dv)
    for i = 1:nv
        dv[i] = 0.0
    end
    for c = 1:nc
        n1 = c2v[c, 1]
        n2 = c2v[c, 2]
        n3 = c2v[c, 3]
        w = area[c] / 3.0
        d = gx[c, 1] * ux[n1] + gx[c, 2] * ux[n2] + gx[c, 3] * ux[n3] + gy[c, 1] * uy[n1] + gy[c, 2] * uy[n2] + gy[c, 3] * uy[n3]
        dv[n1] = dv[n1] + w * d
        dv[n2] = dv[n2] + w * d
        dv[n3] = dv[n3] + w * d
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

# grad_apply(p, c2v, area, gx, gy, nc, nv, qx, qy)
#
# Weak gradient of a P1 field: q_i = integral of (basis i) times grad p.
#
# p: input field
# c2v: vertices of each cell, shape (nc, 3)
# area: area of each cell
# gx: x-derivatives of the basis functions, shape (nc, 3)
# gy: y-derivatives of the basis functions, shape (nc, 3)
# nc: number of cells
# nv: number of vertices
# qx: output, x-component
# qy: output, y-component
function grad_apply(p, c2v, area, gx, gy, nc, nv, qx, qy)
    for i = 1:nv
        qx[i] = 0.0
        qy[i] = 0.0
    end
    for c = 1:nc
        n1 = c2v[c, 1]
        n2 = c2v[c, 2]
        n3 = c2v[c, 3]
        w = area[c] / 3.0
        px = gx[c, 1] * p[n1] + gx[c, 2] * p[n2] + gx[c, 3] * p[n3]
        py = gy[c, 1] * p[n1] + gy[c, 2] * p[n2] + gy[c, 3] * p[n3]
        qx[n1] = qx[n1] + w * px
        qx[n2] = qx[n2] + w * px
        qx[n3] = qx[n3] + w * px
        qy[n1] = qy[n1] + w * py
        qy[n2] = qy[n2] + w * py
        qy[n3] = qy[n3] + w * py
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

# mg_prs(a, b, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, c2v0, area0, gx0, gy0, m0, kd0, dg0, lst0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lst1, r1, e1, u1, f1, par1, c2v2, area2, gx2, gy2, m2, kd2, dg2, lst2, r2, e2, u2, f2, par2, c2v3, area3, gx3, gy3, m3, kd3, dg3, lst3, r3, e3, u3, f3, par3, rnv, niter)
#
# Multigrid V-cycles for (a M + b K) u = f with Dirichlet vertices. The cycles repeat in a counted loop
# with a guard, until the squared residual at the finest level is at most rtol^2 times the squared norm of f plus atol^2.
# Level 0 is the coarsest level and level 3 is the finest. The finest u holds the first guess and the result.
#
# a, b: weights of the mass and the stiffness term
# cdeg, cratio: degree of the Chebyshev smoother and the ratio of its damped interval; lmax: upper eigenvalue bound of each level
# cdeg0, cratio0: the same for the coarsest level, where the Chebyshev polynomial damps the whole spectrum; ncs: its applications
# nu1, nu2: smoother applications before and after the coarse correction
# rtol, atol: relative and absolute tolerance on the 2-norm of the residual; maxit: cap on the cycles
# c2v, area, gx, gy, m, kd: geometry of each level; par: parents of the vertices of each level above 0
# dg, r, e: scratch arrays of each level; lst: Dirichlet vertices of each level
# u, f: solution and right-hand side of each level (only the finest ones are used on entry)
# rnv: length-1 scratch for the norms; niter: length-1 output, number of cycles done
function mg_prs(a, b, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, c2v0, area0, gx0, gy0, m0, kd0, dg0, lst0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lst1, r1, e1, u1, f1, par1, c2v2, area2, gx2, gy2, m2, kd2, dg2, lst2, r2, e2, u2, f2, par2, c2v3, area3, gx3, gy3, m3, kd3, dg3, lst3, r3, e3, u3, f3, par3, rnv, niter)
    # diagonal of the matrix on every level
    diag_set(a, b, m0, kd0, 274, dg0)
    diag_set(a, b, m1, kd1, 1002, dg1)
    diag_set(a, b, m2, kd2, 3820, dg2)
    diag_set(a, b, m3, kd3, 14904, dg3)
    # the right-hand side has no meaning at a Dirichlet vertex
    zero_at(f3, lst3, 24)
    sqnorm_set(f3, 14904, rnv)
    tolsq = rtol * rtol * rnv[1] + atol * atol
    residual_set(a, b, u3, f3, c2v3, area3, gx3, gy3, m3, lst3, 24, 29056, 14904, r3)
    sqnorm_set(r3, 14904, rnv)
    rn = rnv[1]
    niter[1] = 0.0
    for kk = 1:maxit
        if rn > tolsq
            # level 3: pre-smooth, residual, restrict to level 2
            for sa1 = 1:nu1
                cheb_sweep(a, b, lmax[4], cratio, cdeg, u3, f3, r3, e3, dg3, c2v3, area3, gx3, gy3, m3, lst3, 24, 29056, 14904)
            end
            residual_set(a, b, u3, f3, c2v3, area3, gx3, gy3, m3, lst3, 24, 29056, 14904, r3)
            restrict_to(r3, par3, 14904, 3820, f2)
            zero_at(f2, lst2, 12)
            fill_zero(u2, 3820)
            # level 2: pre-smooth, residual, restrict to level 1
            for sa2 = 1:nu1
                cheb_sweep(a, b, lmax[3], cratio, cdeg, u2, f2, r2, e2, dg2, c2v2, area2, gx2, gy2, m2, lst2, 12, 7264, 3820)
            end
            residual_set(a, b, u2, f2, c2v2, area2, gx2, gy2, m2, lst2, 12, 7264, 3820, r2)
            restrict_to(r2, par2, 3820, 1002, f1)
            zero_at(f1, lst1, 6)
            fill_zero(u1, 1002)
            # level 1: pre-smooth, residual, restrict to level 0
            for sa3 = 1:nu1
                cheb_sweep(a, b, lmax[2], cratio, cdeg, u1, f1, r1, e1, dg1, c2v1, area1, gx1, gy1, m1, lst1, 6, 1816, 1002)
            end
            residual_set(a, b, u1, f1, c2v1, area1, gx1, gy1, m1, lst1, 6, 1816, 1002, r1)
            restrict_to(r1, par1, 1002, 274, f0)
            zero_at(f0, lst0, 3)
            fill_zero(u0, 274)
            # coarsest level: Chebyshev polynomial of high degree
            for sb4 = 1:ncs
                cheb_sweep(a, b, lmax[1], cratio0, cdeg0, u0, f0, r0, e0, dg0, c2v0, area0, gx0, gy0, m0, lst0, 3, 454, 274)
            end
            # level 1: prolong the correction, post-smooth
            prolong_set(u0, par1, 1002, e1)
            zero_at(e1, lst1, 6)
            add_to(u1, e1, 1002)
            for sc5 = 1:nu2
                cheb_sweep(a, b, lmax[2], cratio, cdeg, u1, f1, r1, e1, dg1, c2v1, area1, gx1, gy1, m1, lst1, 6, 1816, 1002)
            end
            # level 2: prolong the correction, post-smooth
            prolong_set(u1, par2, 3820, e2)
            zero_at(e2, lst2, 12)
            add_to(u2, e2, 3820)
            for sc6 = 1:nu2
                cheb_sweep(a, b, lmax[3], cratio, cdeg, u2, f2, r2, e2, dg2, c2v2, area2, gx2, gy2, m2, lst2, 12, 7264, 3820)
            end
            # level 3: prolong the correction, post-smooth
            prolong_set(u2, par3, 14904, e3)
            zero_at(e3, lst3, 24)
            add_to(u3, e3, 14904)
            for sc7 = 1:nu2
                cheb_sweep(a, b, lmax[4], cratio, cdeg, u3, f3, r3, e3, dg3, c2v3, area3, gx3, gy3, m3, lst3, 24, 29056, 14904)
            end
            # residual at the finest level and its squared norm
            residual_set(a, b, u3, f3, c2v3, area3, gx3, gy3, m3, lst3, 24, 29056, 14904, r3)
            sqnorm_set(r3, 14904, rnv)
            rn = rnv[1]
            niter[1] = niter[1] + 1.0
        end
    end
    return nothing
end

# mg_vel(a, b, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, c2v0, area0, gx0, gy0, m0, kd0, dg0, lst0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lst1, r1, e1, u1, f1, par1, c2v2, area2, gx2, gy2, m2, kd2, dg2, lst2, r2, e2, u2, f2, par2, c2v3, area3, gx3, gy3, m3, kd3, dg3, lst3, r3, e3, u3, f3, par3, rnv, niter)
#
# Multigrid V-cycles for (a M + b K) u = f with Dirichlet vertices. The cycles repeat in a counted loop
# with a guard, until the squared residual at the finest level is at most rtol^2 times the squared norm of f plus atol^2.
# Level 0 is the coarsest level and level 3 is the finest. The finest u holds the first guess and the result.
#
# a, b: weights of the mass and the stiffness term
# cdeg, cratio: degree of the Chebyshev smoother and the ratio of its damped interval; lmax: upper eigenvalue bound of each level
# cdeg0, cratio0: the same for the coarsest level, where the Chebyshev polynomial damps the whole spectrum; ncs: its applications
# nu1, nu2: smoother applications before and after the coarse correction
# rtol, atol: relative and absolute tolerance on the 2-norm of the residual; maxit: cap on the cycles
# c2v, area, gx, gy, m, kd: geometry of each level; par: parents of the vertices of each level above 0
# dg, r, e: scratch arrays of each level; lst: Dirichlet vertices of each level
# u, f: solution and right-hand side of each level (only the finest ones are used on entry)
# rnv: length-1 scratch for the norms; niter: length-1 output, number of cycles done
function mg_vel(a, b, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, c2v0, area0, gx0, gy0, m0, kd0, dg0, lst0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lst1, r1, e1, u1, f1, par1, c2v2, area2, gx2, gy2, m2, kd2, dg2, lst2, r2, e2, u2, f2, par2, c2v3, area3, gx3, gy3, m3, kd3, dg3, lst3, r3, e3, u3, f3, par3, rnv, niter)
    # diagonal of the matrix on every level
    diag_set(a, b, m0, kd0, 274, dg0)
    diag_set(a, b, m1, kd1, 1002, dg1)
    diag_set(a, b, m2, kd2, 3820, dg2)
    diag_set(a, b, m3, kd3, 14904, dg3)
    # the right-hand side has no meaning at a Dirichlet vertex
    zero_at(f3, lst3, 728)
    sqnorm_set(f3, 14904, rnv)
    tolsq = rtol * rtol * rnv[1] + atol * atol
    residual_set(a, b, u3, f3, c2v3, area3, gx3, gy3, m3, lst3, 728, 29056, 14904, r3)
    sqnorm_set(r3, 14904, rnv)
    rn = rnv[1]
    niter[1] = 0.0
    for kk = 1:maxit
        if rn > tolsq
            # level 3: pre-smooth, residual, restrict to level 2
            for sa1 = 1:nu1
                cheb_sweep(a, b, lmax[4], cratio, cdeg, u3, f3, r3, e3, dg3, c2v3, area3, gx3, gy3, m3, lst3, 728, 29056, 14904)
            end
            residual_set(a, b, u3, f3, c2v3, area3, gx3, gy3, m3, lst3, 728, 29056, 14904, r3)
            restrict_to(r3, par3, 14904, 3820, f2)
            zero_at(f2, lst2, 364)
            fill_zero(u2, 3820)
            # level 2: pre-smooth, residual, restrict to level 1
            for sa2 = 1:nu1
                cheb_sweep(a, b, lmax[3], cratio, cdeg, u2, f2, r2, e2, dg2, c2v2, area2, gx2, gy2, m2, lst2, 364, 7264, 3820)
            end
            residual_set(a, b, u2, f2, c2v2, area2, gx2, gy2, m2, lst2, 364, 7264, 3820, r2)
            restrict_to(r2, par2, 3820, 1002, f1)
            zero_at(f1, lst1, 182)
            fill_zero(u1, 1002)
            # level 1: pre-smooth, residual, restrict to level 0
            for sa3 = 1:nu1
                cheb_sweep(a, b, lmax[2], cratio, cdeg, u1, f1, r1, e1, dg1, c2v1, area1, gx1, gy1, m1, lst1, 182, 1816, 1002)
            end
            residual_set(a, b, u1, f1, c2v1, area1, gx1, gy1, m1, lst1, 182, 1816, 1002, r1)
            restrict_to(r1, par1, 1002, 274, f0)
            zero_at(f0, lst0, 91)
            fill_zero(u0, 274)
            # coarsest level: Chebyshev polynomial of high degree
            for sb4 = 1:ncs
                cheb_sweep(a, b, lmax[1], cratio0, cdeg0, u0, f0, r0, e0, dg0, c2v0, area0, gx0, gy0, m0, lst0, 91, 454, 274)
            end
            # level 1: prolong the correction, post-smooth
            prolong_set(u0, par1, 1002, e1)
            zero_at(e1, lst1, 182)
            add_to(u1, e1, 1002)
            for sc5 = 1:nu2
                cheb_sweep(a, b, lmax[2], cratio, cdeg, u1, f1, r1, e1, dg1, c2v1, area1, gx1, gy1, m1, lst1, 182, 1816, 1002)
            end
            # level 2: prolong the correction, post-smooth
            prolong_set(u1, par2, 3820, e2)
            zero_at(e2, lst2, 364)
            add_to(u2, e2, 3820)
            for sc6 = 1:nu2
                cheb_sweep(a, b, lmax[3], cratio, cdeg, u2, f2, r2, e2, dg2, c2v2, area2, gx2, gy2, m2, lst2, 364, 7264, 3820)
            end
            # level 3: prolong the correction, post-smooth
            prolong_set(u2, par3, 14904, e3)
            zero_at(e3, lst3, 728)
            add_to(u3, e3, 14904)
            for sc7 = 1:nu2
                cheb_sweep(a, b, lmax[4], cratio, cdeg, u3, f3, r3, e3, dg3, c2v3, area3, gx3, gy3, m3, lst3, 728, 29056, 14904)
            end
            # residual at the finest level and its squared norm
            residual_set(a, b, u3, f3, c2v3, area3, gx3, gy3, m3, lst3, 728, 29056, 14904, r3)
            sqnorm_set(r3, 14904, rnv)
            rn = rnv[1]
            niter[1] = niter[1] + 1.0
        end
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

# set_at(u, lst, val, scale, nb)
#
# Set a field at the vertices of a list to scale times the stored values. The vertices of the list are all different.
#
# u: field, changed in place
# lst: vertex numbers
# val: values for the vertices of the list
# scale: factor for the values
# nb: number of entries of the list
function set_at(u, lst, val, scale, nb)
    for k = 1:nb
        v = lst[k]
        u[v] = scale * val[k]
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

# root_step(prm, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, c2v0, area0, gx0, gy0, m0, kd0, dg0, lv0, lp0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lv1, lp1, r1, e1, u1, f1, par1, c2v2, area2, gx2, gy2, m2, kd2, dg2, lv2, lp2, r2, e2, u2, f2, par2, c2v3, area3, gx3, gy3, m3, kd3, dg3, lv3, lp3, r3, e3, par3, vbx, vby, ux, uy, p, uxo, uyo, unx, uny, pn, wx, wy, cvx, cvy, gpx, gpy, fx, fy, sx, sy, dv, phi, fp, qx, qy, rnv, nitx, nity, nitp)
#
# One time step of the incompressible Navier-Stokes equations with the incremental pressure-correction method:
# BDF2 in time, extrapolated skew-symmetric convection, P1 elements, multigrid solves for the velocity and the pressure correction.
# The coefficients of the first step (backward Euler) are inputs, so no branch on the step number is needed.
#
# prm: [nu, dt, bd0, bd1, bd2, ex1, ex2, amp, chi, cstab, epsv] with the viscosity, the time step, the BDF2 weights,
#      the extrapolation weights, the inflow amplitude, the rotational switch (0 or 1), the streamline weight and a small number
# cdeg, cratio, nu1, nu2, ncs, rtol, maxit: controls of the multigrid solver; lmax: eigenvalue bound of each level
# c2v, area, gx, gy, m, kd, par: geometry of each level (outputs of root_geometry)
# dg, r, e, u, f: scratch arrays of each level; lv, lp: Dirichlet vertices for the velocity and the pressure correction
# vbx, vby: unit-amplitude Dirichlet values of the velocity at the vertices of the list lv of the finest level
# ux, uy, p: velocity and pressure at step n; uxo, uyo: velocity at step n-1
# unx, uny, pn: outputs, velocity and pressure at step n+1
# wx ... qy: scratch arrays of the finest level; rnv: length-1 scratch; nitx, nity, nitp: length-1 outputs, cycles of the three solves
function root_step(prm, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, c2v0, area0, gx0, gy0, m0, kd0, dg0, lv0, lp0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lv1, lp1, r1, e1, u1, f1, par1, c2v2, area2, gx2, gy2, m2, kd2, dg2, lv2, lp2, r2, e2, u2, f2, par2, c2v3, area3, gx3, gy3, m3, kd3, dg3, lv3, lp3, r3, e3, par3, vbx, vby, ux, uy, p, uxo, uyo, unx, uny, pn, wx, wy, cvx, cvy, gpx, gpy, fx, fy, sx, sy, dv, phi, fp, qx, qy, rnv, nitx, nity, nitp)
    nu = prm[1]
    dt = prm[2]
    bd0 = prm[3]
    bd1 = prm[4]
    bd2 = prm[5]
    ex1 = prm[6]
    ex2 = prm[7]
    amp = prm[8]
    chi = prm[9]
    cstab = prm[10]
    epsv = prm[11]
    a_v = bd0 / dt
    b_v = nu
    # extrapolated convecting velocity
    for i1 = 1:14904
        wx[i1] = ex1 * ux[i1] + ex2 * uxo[i1]
        wy[i1] = ex1 * uy[i1] + ex2 * uyo[i1]
    end
    conv_apply(wx, wy, ux, uy, c2v3, area3, gx3, gy3, cstab, epsv, 29056, 14904, cvx, cvy)
    grad_apply(p, c2v3, area3, gx3, gy3, 29056, 14904, gpx, gpy)
    # right-hand side of the tentative velocity and its first guess
    for i2 = 1:14904
        fx[i2] = m3[i2] / dt * (bd1 * ux[i2] + bd2 * uxo[i2]) - cvx[i2] - gpx[i2]
        fy[i2] = m3[i2] / dt * (bd1 * uy[i2] + bd2 * uyo[i2]) - cvy[i2] - gpy[i2]
        sx[i2] = ux[i2]
        sy[i2] = uy[i2]
    end
    set_at(sx, lv3, vbx, amp, 728)
    set_at(sy, lv3, vby, amp, 728)
    # tentative velocity: one multigrid solve for each component
    mg_vel(a_v, b_v, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, c2v0, area0, gx0, gy0, m0, kd0, dg0, lv0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lv1, r1, e1, u1, f1, par1, c2v2, area2, gx2, gy2, m2, kd2, dg2, lv2, r2, e2, u2, f2, par2, c2v3, area3, gx3, gy3, m3, kd3, dg3, lv3, r3, e3, sx, fx, par3, rnv, nitx)
    mg_vel(a_v, b_v, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, c2v0, area0, gx0, gy0, m0, kd0, dg0, lv0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lv1, r1, e1, u1, f1, par1, c2v2, area2, gx2, gy2, m2, kd2, dg2, lv2, r2, e2, u2, f2, par2, c2v3, area3, gx3, gy3, m3, kd3, dg3, lv3, r3, e3, sy, fy, par3, rnv, nity)
    # pressure correction
    div_apply(sx, sy, c2v3, area3, gx3, gy3, 29056, 14904, dv)
    for i3 = 1:14904
        fp[i3] = -bd0 / dt * dv[i3]
        phi[i3] = 0.0
    end
    mg_prs(0.0, 1.0, cdeg, cratio, cdeg0, cratio0, nu1, nu2, ncs, rtol, atol, maxit, lmax, c2v0, area0, gx0, gy0, m0, kd0, dg0, lp0, r0, e0, u0, f0, c2v1, area1, gx1, gy1, m1, kd1, dg1, lp1, r1, e1, u1, f1, par1, c2v2, area2, gx2, gy2, m2, kd2, dg2, lp2, r2, e2, u2, f2, par2, c2v3, area3, gx3, gy3, m3, kd3, dg3, lp3, r3, e3, phi, fp, par3, rnv, nitp)
    grad_apply(phi, c2v3, area3, gx3, gy3, 29056, 14904, qx, qy)
    # velocity and pressure update
    for i4 = 1:14904
        unx[i4] = sx[i4] - dt / bd0 * qx[i4] / m3[i4]
        uny[i4] = sy[i4] - dt / bd0 * qy[i4] / m3[i4]
        pn[i4] = p[i4] + phi[i4] - chi * nu * dv[i4] / m3[i4]
    end
    set_at(unx, lv3, vbx, amp, 728)
    set_at(uny, lv3, vby, amp, 728)
    return nothing
end
