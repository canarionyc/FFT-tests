using Symbolics
@variables t
f = cos(t) + sin(t)*exp(-t)

# 1. Build a callable function from the symbolic expression
# The `target` specifies the language to compile to, `JuliaTarget()` is default
target_function_expr = build_function(f, t, target=Symbolics.JuliaTarget())
target_function = eval(target_function_expr)

# 2. Call the generated function with a numeric value
numeric_result = target_function(0.0)

println(numeric_result)

## expression like in R
expr = :(cos(t) + sin(t)*exp(-t))
t_val = 0.0

# To "substitute" in a raw Expr, the easiest way is to wrap it in a `let` block
# where the variable is defined, and then eval() that block.
# This creates a temporary scope with `t` defined.
result = eval(:(let t = $t_val; $expr end))
println(result) 