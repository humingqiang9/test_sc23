"""
Function to solve quadratic equations of the form ax² + bx + c = 0
Returns a tuple of the roots (or a single root if they are equal)
"""
function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real roots
        root1 = (-b + sqrt(discriminant)) / (2*a)
        root2 = (-b - sqrt(discriminant)) / (2*a)
        return (root1, root2)
    elseif discriminant == 0
        # One repeated root
        root = -b / (2*a)
        return (root,)
    else
        # Complex roots
        real_part = -b / (2*a)
        imag_part = sqrt(-discriminant) / (2*a)
        root1 = complex(real_part, imag_part)
        root2 = complex(real_part, -imag_part)
        return (root1, root2)
    end
end

# Example usage:
println("Example: Solving x² - 5x + 6 = 0")
roots = solve_quadratic(1.0, -5.0, 6.0)
println("Roots: ", roots)

println("\nExample: Solving x² - 2x + 1 = 0")
roots = solve_quadratic(1.0, -2.0, 1.0)
println("Roots: ", roots)

println("\nExample: Solving x² + 1 = 0")
roots = solve_quadratic(1.0, 0.0, 1.0)
println("Roots: ", roots)