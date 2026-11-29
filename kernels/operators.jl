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
