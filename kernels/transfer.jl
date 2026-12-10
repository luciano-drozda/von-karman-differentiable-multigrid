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

# copy_at(u, lst, src, nb)
#
# Copy a field from another one at the vertices of a list. The vertices of the list are all different.
# The V-cycle uses it to restore the Dirichlet values at the start of every cycle: the cycle then overwrites those entries
# of the iterate instead of carrying them over, and the reverse sweeps of the fixed-point adjoint decay.
#
# u: field, changed in place
# lst: vertex numbers
# src: field to copy from
# nb: number of entries of the list
function copy_at(u, lst, src, nb)
    for k = 1:nb
        v = lst[k]
        u[v] = src[v]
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

# copy_to(src, nv, dst)
#
# Copy of a field.
#
# src: field to copy
# nv: number of entries
# dst: copy, overwritten
function copy_to(src, nv, dst)
    for i = 1:nv
        dst[i] = src[i]
    end
    return nothing
end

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
