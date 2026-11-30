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

# root_post(prm, c2v4, area4, gx4, gy4, m4, lv4, vbx, vby, sx, sy, phi, dv, p, unx, uny, pn, qx, qy)
#
# Third stage of the time step: projection of the tentative velocity and update of the pressure.
#
# prm: [nu, dt, bd0, bd1, bd2, ex1, ex2, amp, chi, cstab, epsv] with the viscosity, the time step, the BDF2 weights,
#      the extrapolation weights, the inflow amplitude, the rotational switch (0 or 1), the streamline weight and a small number
# c2v, area, gx, gy, m: geometry of the finest level; lv, vbx, vby: velocity Dirichlet vertices and unit values
# sx, sy: tentative velocity; phi: pressure correction; dv: divergence of the tentative velocity; p: pressure at step n
# unx, uny, pn: outputs, velocity and pressure at step n+1; qx, qy: scratch
function root_post(prm, c2v4, area4, gx4, gy4, m4, lv4, vbx, vby, sx, sy, phi, dv, p, unx, uny, pn, qx, qy)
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
    grad_apply(phi, c2v4, area4, gx4, gy4, 116224, 58864, qx, qy)
    for i4 = 1:58864
        unx[i4] = sx[i4] - dt / bd0 * qx[i4] / m4[i4]
        uny[i4] = sy[i4] - dt / bd0 * qy[i4] / m4[i4]
        pn[i4] = p[i4] + phi[i4] - chi * nu * dv[i4] / m4[i4]
    end
    set_at(unx, lv4, vbx, amp, 1456)
    set_at(uny, lv4, vby, amp, 1456)
    return nothing
end
