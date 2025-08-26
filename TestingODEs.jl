using DifferentialEquations
using Plots

function FlameBallODE(dx, x, p, t)
    dx[1] = x[1] ^ 2 - x[1] ^ 3
end

initial_rad = [0.01]

Problem = ODEProblem(FlameBallODE, initial_rad, (0, 200))
sol = solve(Problem, Tsit5(), reltol = 1.e-4)

plot(sol)