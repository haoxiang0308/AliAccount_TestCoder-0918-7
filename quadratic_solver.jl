function solve_quadratic(a, b, c)
    """
    Solve quadratic equation ax² + bx + c = 0
    Returns a tuple of the two solutions (real or complex)
    """
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real solutions
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # One real solution (repeated root)
        x = -b / (2*a)
        return (x, x)
    else
        # Complex solutions
        sqrt_discriminant = sqrt(complex(discriminant))
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    end
end

# Example usage:
# println(solve_quadratic(1, -5, 6))  # Two real roots: x² - 5x + 6 = 0
# println(solve_quadratic(1, -2, 1))  # One repeated root: x² - 2x + 1 = 0
# println(solve_quadratic(1, 0, 1))   # Complex roots: x² + 1 = 0