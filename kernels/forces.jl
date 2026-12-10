# pgrad_weak(p, c2v, area, gx, gy, nc, nv, qx, qy)
#
# Pressure term in integrated-by-parts form: q_i = integral of p times grad(basis i).
# The force on a body needs this form, because it contains the boundary integral of the pressure.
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
function pgrad_weak(p, c2v, area, gx, gy, nc, nv, qx, qy)
    for i = 1:nv
        qx[i] = 0.0
        qy[i] = 0.0
    end
    for c = 1:nc
        n1 = c2v[c, 1]
        n2 = c2v[c, 2]
        n3 = c2v[c, 3]
        pm = area[c] * (p[n1] + p[n2] + p[n3]) / 3.0
        qx[n1] = qx[n1] + pm * gx[c, 1]
        qx[n2] = qx[n2] + pm * gx[c, 2]
        qx[n3] = qx[n3] + pm * gx[c, 3]
        qy[n1] = qy[n1] + pm * gy[c, 1]
        qy[n2] = qy[n2] + pm * gy[c, 2]
        qy[n3] = qy[n3] + pm * gy[c, 3]
    end
    return nothing
end

# force_cyl(ux, uy, p, nu, c2v, area, gx, gy, m, cyl, ncyl, nc, nv, kx, ky, qx, qy, cx, cy, fout)
#
# Force of the fluid on a body, from the residual of the momentum equation at the vertices of the body. The velocity
# is zero there, so the mass term of the residual is zero. The force is minus the sum of the weak residual over these
# vertices (viscous + convective - pressure terms). It is the force per unit density.
#
# ux: x-component of the velocity
# uy: y-component of the velocity
# p: pressure
# nu: kinematic viscosity
# c2v: vertices of each cell, shape (nc, 3)
# area: area of each cell
# gx: x-derivatives of the basis functions, shape (nc, 3)
# gy: y-derivatives of the basis functions, shape (nc, 3)
# m: lumped mass of each vertex
# cyl: vertices of the body
# ncyl: number of vertices of the body
# nc: number of cells
# nv: number of vertices
# kx, ky, qx, qy, cx, cy: scratch fields
# fout: length-2 output, force in x and in y
function force_cyl(ux, uy, p, nu, c2v, area, gx, gy, m, cyl, ncyl, nc, nv, kx, ky, qx, qy, cx, cy, fout)
    # viscous term (the literal arguments are named: STADE 0.9.0 rejects the temporaries its inliner makes for them)
    zero = 0.0
    stab = 1.0e-8
    helm_apply(zero, nu, ux, c2v, area, gx, gy, m, nc, nv, kx)
    helm_apply(zero, nu, uy, c2v, area, gx, gy, m, nc, nv, ky)
    # pressure term, integrated by parts
    pgrad_weak(p, c2v, area, gx, gy, nc, nv, qx, qy)
    # convective term
    conv_apply(ux, uy, ux, uy, c2v, area, gx, gy, zero, stab, nc, nv, cx, cy)
    fout[1] = 0.0
    fout[2] = 0.0
    for k = 1:ncyl
        v = cyl[k]
        fout[1] = fout[1] - (kx[v] - qx[v] + cx[v])
        fout[2] = fout[2] - (ky[v] - qy[v] + cy[v])
    end
    return nothing
end
