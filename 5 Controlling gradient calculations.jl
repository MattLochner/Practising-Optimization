# Controlling gradient calculations (Automatic differentiation)

# First order optimization (i.e. using gradients) is often much more efficient.

# Gradients can be defined in the following two ways. 

    #Manually provide a gradient definition in the OptimizationFunction
    #Provide an AD backend type

#e.g. using OptimizationOptimJL BFGS method to solve the same problem

using OptimizationOptimJL
using ForwardDiff

rosenbrock(u, p) = (p[1] - u[1])^2 + p[2] * (u[2] - u[1]^2)^2
u0 = zeros(2)
p = [1.0, 100.0]

optf = OptimizationFunction(rosenbrock, Optimization.AutoForwardDiff())
prob = OptimizationProblem(optf, u0, p)
sol1 = solve(prob, BFGS())

display(sol1.stats)

# Forward-mode automatic differentiation scales via the number of inputs, and thus as our optimization problem grows large it slows down. 
# To counteract this, for larger optimzation problems (>100 state variables) one normally would want to use reverse-mode automatic differentiation.

# Zygote.jl is a common choice for reverse-mode automatic differentiation. 

using Zygote

optf = OptimizationFunction(rosenbrock, Optimization.AutoZygote())
prob = OptimizationProblem(optf, u0, p)
sol2 = solve(prob, BFGS())

display(sol2.stats)