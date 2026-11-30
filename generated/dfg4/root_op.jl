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

# root_op(ab, u, c2v3, area3, gx3, gy3, m3, out)
#
# out = (a M + b K) u at the finest level, with ab = [a, b].
function root_op(ab, u, c2v3, area3, gx3, gy3, m3, out)
    helm_apply(ab[1], ab[2], u, c2v3, area3, gx3, gy3, m3, 29056, 14904, out)
    return nothing
end
