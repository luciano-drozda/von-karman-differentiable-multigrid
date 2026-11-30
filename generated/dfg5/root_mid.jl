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

# root_mid(prm, c2v4, area4, gx4, gy4, sx, sy, dv, fp, phi)
#
# Second stage of the time step: divergence dv of the tentative velocity, right-hand side fp of the pressure correction,
# and the first guess phi = 0 of the pressure correction.
#
# prm: [nu, dt, bd0, bd1, bd2, ex1, ex2, amp, chi, cstab, epsv] with the viscosity, the time step, the BDF2 weights,
#      the extrapolation weights, the inflow amplitude, the rotational switch (0 or 1), the streamline weight and a small number
# c2v, area, gx, gy: geometry of the finest level; sx, sy: tentative velocity; dv, fp, phi: outputs
function root_mid(prm, c2v4, area4, gx4, gy4, sx, sy, dv, fp, phi)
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
    div_apply(sx, sy, c2v4, area4, gx4, gy4, 116224, 58864, dv)
    for i3 = 1:58864
        fp[i3] = -bd0 / dt * dv[i3]
        phi[i3] = 0.0
    end
    return nothing
end
