# Import the package and define the problem to optimize

# Rosenbrock equation is defined as follows.
# f(u,p) = (p1 - u1)^2 + p2*(u2 - u1^2)^2

# Aim is to solve u s.t. u minimizes f

# Import the package and define the problem to optimize
using Optimization, Zygote
function rosenbrock(u, p)
        return (p[1] - u[1])^2 + p[2] * (u[2] - u[1]^2)^2
end
u0 = zeros(2)
p = [1.0, 100.0]

optf = OptimizationFunction(rosenbrock, AutoZygote())
prob = OptimizationProblem(optf, u0, p)

sol = solve(prob, Optimization.LBFGS())

display(sol.u)

sol.objective
