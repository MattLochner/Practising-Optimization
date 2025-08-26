using Optimization, OptimizationOptimJL
import ForwardDiff

#Simple linear regression model

θ = [1.0, 7, -8] # parameters
N = 10; # number of points
X = randn(N,3)*20 # generate points in the range with μ = 0 and σ = 20
y = X * θ + randn(N); #generate noisy observations

loss(θ) = sum(abs2, y - X * θ); #linear model
loss_with_p(θ, p) = sum(abs2, p[1] - p[2] * θ) # here p = [y, X]; the convention for optimization
loss(θ), loss_with_p(θ, (y, X))  # same result

AD_backend = AutoForwardDiff(); # AD backend to use
θ_init = rand(length(θ)); # initial guess for parameters

prob = OptimizationFunction((θ, p)->loss(θ), AD_backend) #optimization function only function (theta,p) and the AD backend
prob = OptimizationProblem(prob, θ_init) #optimizaion problem with initial guess, p not needed here
sol = solve(prob, LBFGS())

p = (y, X); 
prob_with_p = OptimizationFunction(loss_with_p, AD_backend); # loss function already has the required signature
prob_with_p = OptimizationProblem(prob_with_p, θ_init, p); # optimization problem with initial guess and p
sol_with_p = solve(prob_with_p, LBFGS())