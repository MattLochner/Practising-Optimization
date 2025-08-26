# In many cases, one knows the potential bounds on the solution values.
# In Optimization.jl, these can be supplied as the lb and ub arguments to the lower bounds and upper bounds respectively.
# Supply bounds as a vector of values with one per state variable.

# See example below of the previous problem, but with bounds applied.

using OptimizationOptimJL
using ForwardDiff

rosenbrock(u, p) = (p[1] - u[1])^2 + p[2] * (u[2] - u[1]^2)^2
u0 = zeros(2)
p = [1.0, 100.0]

optf = OptimizationFunction(rosenbrock, Optimization.AutoForwardDiff())
prob = OptimizationProblem(optf, u0, p, lb = [-1.0, -1.0], ub = [1.0, 1.0])
sol1 = solve(prob, BFGS())

#For more detailed discussion on constraints see the following tutorial:

#https://docs.sciml.ai/Optimization/stable/tutorials/constraints/#constraints
