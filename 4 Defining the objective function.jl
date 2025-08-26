# Optimization.jl assumes that your objective function takes two arguments objective(x, p)

# x is the optimization variables
# p is other parameters, such as hyper parameters of the cost function. If you have no "other" parameters, you can safely disregard this argument. 
# if your objective function is defined by someone else, you can create an anonymous function that justdiscards the extra parameters like this. 

# obj = (x, p) -> objective(x) # Pass this function into OptimizationFunction


