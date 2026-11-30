# geom_cells(x, y, c2v, nc, area, gx, gy)
#
# Area and P1 basis gradients of every cell of one level. The gradient of a basis function is constant in a cell.
#
# x: x-coordinates of the vertices of the level
# y: y-coordinates of the vertices of the level
# c2v: vertices of each cell, shape (nc, 3), positive orientation
# nc: number of cells of the level
# area: output, area of each cell
# gx: output, x-derivative of the 3 basis functions of each cell, shape (nc, 3)
# gy: output, y-derivative of the 3 basis functions of each cell, shape (nc, 3)
function geom_cells(x, y, c2v, nc, area, gx, gy)
    # one independent iteration for each cell
    for c = 1:nc
        n1 = c2v[c, 1]
        n2 = c2v[c, 2]
        n3 = c2v[c, 3]
        x1 = x[n1]
        x2 = x[n2]
        x3 = x[n3]
        y1 = y[n1]
        y2 = y[n2]
        y3 = y[n3]
        # twice the signed area
        det = (x2 - x1) * (y3 - y1) - (x3 - x1) * (y2 - y1)
        area[c] = 0.5 * det
        gx[c, 1] = (y2 - y3) / det
        gx[c, 2] = (y3 - y1) / det
        gx[c, 3] = (y1 - y2) / det
        gy[c, 1] = (x3 - x2) / det
        gy[c, 2] = (x1 - x3) / det
        gy[c, 3] = (x2 - x1) / det
    end
    return nothing
end

# lumped_mass(c2v, area, nc, nv, m)
#
# Lumped mass of each vertex: one third of the area of the cells around it.
#
# c2v: vertices of each cell, shape (nc, 3)
# area: area of each cell
# nc: number of cells
# nv: number of vertices
# m: output, lumped mass of each vertex
function lumped_mass(c2v, area, nc, nv, m)
    # clear the accumulation target
    for i = 1:nv
        m[i] = 0.0
    end
    # scatter-add of the three vertex shares of each cell
    for c = 1:nc
        n1 = c2v[c, 1]
        n2 = c2v[c, 2]
        n3 = c2v[c, 3]
        w = area[c] / 3.0
        m[n1] = m[n1] + w
        m[n2] = m[n2] + w
        m[n3] = m[n3] + w
    end
    return nothing
end

# midpoints(xc, yc, par, nv, xf, yf)
#
# Coordinates of the vertices of a fine level from the coarse level. A coarse vertex has twice its own
# number as parents. A new vertex is the midpoint of its two parents.
#
# xc: x-coordinates of the coarse level
# yc: y-coordinates of the coarse level
# par: parents of each fine vertex, shape (nv, 2)
# nv: number of fine vertices
# xf: output, x-coordinates of the fine level
# yf: output, y-coordinates of the fine level
function midpoints(xc, yc, par, nv, xf, yf)
    for i = 1:nv
        p1 = par[i, 1]
        p2 = par[i, 2]
        xf[i] = 0.5 * (xc[p1] + xc[p2])
        yf[i] = 0.5 * (yc[p1] + yc[p2])
    end
    return nothing
end

# stiff_diag(c2v, area, gx, gy, nc, nv, kd)
#
# Diagonal of the P1 stiffness matrix.
#
# c2v: vertices of each cell, shape (nc, 3)
# area: area of each cell
# gx: x-derivatives of the basis functions, shape (nc, 3)
# gy: y-derivatives of the basis functions, shape (nc, 3)
# nc: number of cells
# nv: number of vertices
# kd: output, stiffness diagonal of each vertex
function stiff_diag(c2v, area, gx, gy, nc, nv, kd)
    # clear the accumulation target
    for i = 1:nv
        kd[i] = 0.0
    end
    for c = 1:nc
        n1 = c2v[c, 1]
        n2 = c2v[c, 2]
        n3 = c2v[c, 3]
        w = area[c]
        kd[n1] = kd[n1] + w * (gx[c, 1] * gx[c, 1] + gy[c, 1] * gy[c, 1])
        kd[n2] = kd[n2] + w * (gx[c, 2] * gx[c, 2] + gy[c, 2] * gy[c, 2])
        kd[n3] = kd[n3] + w * (gx[c, 3] * gx[c, 3] + gy[c, 3] * gy[c, 3])
    end
    return nothing
end

# root_geometry(x0, y0, c2v0, area0, gx0, gy0, m0, kd0, x1, y1, c2v1, area1, gx1, gy1, m1, kd1, par1, x2, y2, c2v2, area2, gx2, gy2, m2, kd2, par2, x3, y3, c2v3, area3, gx3, gy3, m3, kd3, par3, x4, y4, c2v4, area4, gx4, gy4, m4, kd4, par4)
#
# Coordinates of the finer levels (midpoints), then area, basis gradients, lumped mass and stiffness diagonal of every level.
# The coordinates x0 and y0 of the coarsest level are the active inputs.
#
# x, y: vertex coordinates of each level (level 0 is input, the others are output)
# c2v: cell vertices of each level; par: parents of the vertices of each level above 0
# area, gx, gy: cell area and basis gradients; m: lumped mass; kd: stiffness diagonal
function root_geometry(x0, y0, c2v0, area0, gx0, gy0, m0, kd0, x1, y1, c2v1, area1, gx1, gy1, m1, kd1, par1, x2, y2, c2v2, area2, gx2, gy2, m2, kd2, par2, x3, y3, c2v3, area3, gx3, gy3, m3, kd3, par3, x4, y4, c2v4, area4, gx4, gy4, m4, kd4, par4)
    geom_cells(x0, y0, c2v0, 454, area0, gx0, gy0)
    lumped_mass(c2v0, area0, 454, 274, m0)
    stiff_diag(c2v0, area0, gx0, gy0, 454, 274, kd0)
    midpoints(x0, y0, par1, 1002, x1, y1)
    geom_cells(x1, y1, c2v1, 1816, area1, gx1, gy1)
    lumped_mass(c2v1, area1, 1816, 1002, m1)
    stiff_diag(c2v1, area1, gx1, gy1, 1816, 1002, kd1)
    midpoints(x1, y1, par2, 3820, x2, y2)
    geom_cells(x2, y2, c2v2, 7264, area2, gx2, gy2)
    lumped_mass(c2v2, area2, 7264, 3820, m2)
    stiff_diag(c2v2, area2, gx2, gy2, 7264, 3820, kd2)
    midpoints(x2, y2, par3, 14904, x3, y3)
    geom_cells(x3, y3, c2v3, 29056, area3, gx3, gy3)
    lumped_mass(c2v3, area3, 29056, 14904, m3)
    stiff_diag(c2v3, area3, gx3, gy3, 29056, 14904, kd3)
    midpoints(x3, y3, par4, 58864, x4, y4)
    geom_cells(x4, y4, c2v4, 116224, area4, gx4, gy4)
    lumped_mass(c2v4, area4, 116224, 58864, m4)
    stiff_diag(c2v4, area4, gx4, gy4, 116224, 58864, kd4)
    return nothing
end
