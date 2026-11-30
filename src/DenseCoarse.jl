# DenseCoarse.jl: the dense matrix of the coarsest level and its inverse (host code, not differentiated).
# The inverse is used by the coarsest-level solve of the multigrid cycle. It is plain Julia with no dependency
# on the case, so the GPU job script can embed this file.

using LinearAlgebra

# Dense matrix a M + b K of one level with unit rows and columns at the Dirichlet vertices lst.
function assemble_dense(a, b, c2v, area, gx, gy, m, lst)
    n = length(m)
    A = zeros(n, n)
    for e in 1:size(c2v, 1), i in 1:3, j in 1:3
        A[c2v[e, i], c2v[e, j]] += b * area[e] * (gx[e, i] * gx[e, j] + gy[e, i] * gy[e, j])
    end
    for i in 1:n
        A[i, i] += a * m[i]
    end
    for v in lst
        A[v, :] .= 0.0; A[:, v] .= 0.0; A[v, v] = 1.0
    end
    return A
end

coarse_inverse(a, b, c2v, area, gx, gy, m, lst) = Matrix(inv(cholesky(Symmetric(assemble_dense(a, b, c2v, area, gx, gy, m, lst)))))
