# How to use automatic convexity certification of the optimization problem using SymbolicAnalysis.jl

# This works with the structural_analysis keyword arugement to OptimizationProblem
# This tells the package to try to trace through the objective an constraints with symbolic variables.
# for more details see https://symbolics.juliasymbolics.org/stable/manual/functions/#function_registration

# This relies on the Disciplined Programming approach, hence neccessitates the use of "atoms".

using SymbolicAnalysis, Zygote, LinearAlgebra, Optimization

function f(x, p = nothing)
    return exp(x[1]) + x[1] ^ 2
end

optf = OptimizationFunction(f, Optimization.AutoForwardDiff())
prob = OptimizationProblem(optf, [0.4], structural_analysis = true)

sol = solve(prob, Optimization.LBFGS(), maxiters = 1000)

# Structural analysis usually refers to detecting and exploiting sparsity patterns, block structures, or problem symmetries.
# e.g. Hessian or Jacobian

#Riemannian optimization problems are optimization problems over "non-flat" spaces. e.g. spheres, SPDs (strictly positive definite matrices)

# Structural analysis can improve performance, ensure correctness, enable more efficient matrix operations.

#e.g. https://docs.sciml.ai/Optimization/stable/tutorials/certification/ gives an example for the Riemannian center of mass of SPD matrices, which I'm skipping