# Solve Ax = b via LU with partial pivoting; iterative fallback via Gauss-Seidel.

using LinearAlgebra

"""
    solve_lu(A, b)

Return `x` such that `A * x ≈ b`. Falls back to backslash for singular A.
"""
function solve_lu(A::AbstractMatrix{T}, b::AbstractVector{T}) where {T<:Number}
    n = size(A, 1)
    @assert size(A, 2) == n "matrix must be square"
    @assert length(b) == n "dimensions mismatch"

    F = lu(A; check = false)
    if !issuccess(F)
        @warn "LU failed; using backslash fallback"
        return A \ b
    end
    return F \ b
end

function gauss_seidel(A::AbstractMatrix, b::AbstractVector;
                      tol::Real = 1e-8, maxiter::Integer = 1000)
    x = zeros(eltype(A), length(b))
    for k in 1:maxiter
        prev = copy(x)
        for i in eachindex(b)
            σ = sum(A[i, j] * x[j] for j in eachindex(b) if j != i; init = 0.0)
            x[i] = (b[i] - σ) / A[i, i]
        end
        if norm(x .- prev) < tol
            return (x = x, iters = k, converged = true)
        end
    end
    return (x = x, iters = maxiter, converged = false)
end

const A = [4.0 1.0 2.0;
           3.0 5.0 1.0;
           1.0 1.0 3.0]
const b = [4.0, 7.0, 3.0]

x_direct = solve_lu(A, b)
result_iter = gauss_seidel(A, b)

println("direct: ", x_direct)
println("iterative ($(result_iter.iters) iters, converged=$(result_iter.converged)): ", result_iter.x)
