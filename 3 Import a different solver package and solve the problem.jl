# OptimizationOptimJL is a wrapper for Optim.jl and OptimizationBBO is a wrapper BlackBoxOptim.jl

using OptimizationOptimJL
rosenbrock(u, p) = (p[1] - u[1])^2 + p[2] * (u[2] - u[1]^2)^2
u0 = zeros(2)
p = [1.0, 100.0]

optf = OptimizationFunction(rosenbrock, AutoZygote())
prob = OptimizationProblem(optf, u0, p)

sol = solve(prob, Optim.NelderMead())

# BlackBoxOptim.jl offers a derivative-free global optimzation solvers that require the bounds to be set via lb and ub in the OptimizationProblem
# This method uses BBOadaptivederand1binradiuslimited()

using OptimizationBBO

prob = OptimizationProblem(rosenbrock, u0, p, lb = [-1.0, -1.0], ub = [1.0, 1.0])
sol = solve(prob, BBO_adaptive_de_rand_1_bin_radiuslimited())

