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

# root_pre(prm, c2v4, area4, gx4, gy4, m4, lv4, vbx, vby, ux, uy, p, uxo, uyo, fx, fy, sx, sy, wx, wy, cvx, cvy, gpx, gpy)
#
# First stage of one time step of the incompressible Navier-Stokes equations (incremental pressure correction, BDF2,
# extrapolated skew-symmetric convection, P1 elements): right-hand sides fx, fy of the tentative velocity and its first
# guesses sx, sy, which carry the Dirichlet values.
#
# prm: [nu, dt, bd0, bd1, bd2, ex1, ex2, amp, chi, cstab, epsv] with the viscosity, the time step, the BDF2 weights,
#      the extrapolation weights, the inflow amplitude, the rotational switch (0 or 1), the streamline weight and a small number
# c2v, area, gx, gy, m: geometry of the finest level; lv: velocity Dirichlet vertices; vbx, vby: unit-amplitude Dirichlet values
# ux, uy, p: state at step n; uxo, uyo: velocity at step n-1
# fx, fy, sx, sy: outputs; wx, wy, cvx, cvy, gpx, gpy: scratch
function root_pre(prm, c2v4, area4, gx4, gy4, m4, lv4, vbx, vby, ux, uy, p, uxo, uyo, fx, fy, sx, sy, wx, wy, cvx, cvy, gpx, gpy)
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
    # extrapolated convecting velocity
    for i1 = 1:58864
        wx[i1] = ex1 * ux[i1] + ex2 * uxo[i1]
        wy[i1] = ex1 * uy[i1] + ex2 * uyo[i1]
    end
    conv_apply(wx, wy, ux, uy, c2v4, area4, gx4, gy4, cstab, epsv, 116224, 58864, cvx, cvy)
    grad_apply(p, c2v4, area4, gx4, gy4, 116224, 58864, gpx, gpy)
    for i2 = 1:58864
        fx[i2] = m4[i2] / dt * (bd1 * ux[i2] + bd2 * uxo[i2]) - cvx[i2] - gpx[i2]
        fy[i2] = m4[i2] / dt * (bd1 * uy[i2] + bd2 * uyo[i2]) - cvy[i2] - gpy[i2]
        sx[i2] = ux[i2]
        sy[i2] = uy[i2]
    end
    set_at(sx, lv4, vbx, amp, 1456)
    set_at(sy, lv4, vby, amp, 1456)
    return nothing
end
