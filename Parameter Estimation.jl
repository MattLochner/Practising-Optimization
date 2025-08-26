using DifferentialEquations, Optimization, OptimizationOptimJL, SciMLStructures

# 1. Define the ODE system
function lotka_volterra!(du, u, p, t)
    x, y = u
    α, β, δ, γ = p
    du[1] = α * x - β * x * y
    du[2] = -δ * y + γ * x * y
end

# 2. Generate or load "true" data (for demonstration)
u0 = [1.0, 1.0]
tspan = (0.0, 10.0)
p_true = [1.5, 1.0, 3.0, 1.0] # True parameters
prob_true = ODEProblem(lotka_volterra!, u0, tspan, p_true)
sol_true = solve(prob_true, Tsit5(), saveat=0.1)
data = sol_true.u # Data points to fit

# 3. Define the loss function
# This function calculates the difference between the ODE solution with given parameters
# and the "true" data.
mutable struct pass_to_loss_f
    tspan
    data
    u0
end

p = pass_to_loss_f(tspan, data, u0)

function loss_function(u_params, p)
    prob = ODEProblem(lotka_volterra!, p.u0, p.tspan, u_params) #do I need to pass a function inside this function?
    sol = solve(prob, Rodas5(), saveat=0.1, abstol=1e-4, reltol=1e-4, maxiters=100000)

    if sol.retcode != :Success # Handle cases where ODE solver fails
        return Inf
    end
    # Calculate squared error
    l = sum(sum(abs2.(sol_i .- data_i)) for (sol_i, data_i) in zip(sol.u, p.data))
    return l
end

# Create the optimization objective function
obj_func = OptimizationFunction(loss_function, Optimization.AutoForwardDiff()) # Use automatic differentiation

#select initial guess
p_guess = [2.0, 2.0, 2.0, 2.0]

# Create the optimization problem
optprob = OptimizationProblem(obj_func, p_guess, p)

# 5. Solve the optimization problem
result = solve(optprob, BFGS()) # Use BFGS optimizer

# 6. Access the optimized parameters
optimized_params = result.u

println("True parameters: ", p_true)
println("Initial Guss", p_guess)
println("Optimized parameters: ", optimized_params)

