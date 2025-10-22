# Function to solve quadratic equation ax^2 + bx + c = 0
function solve_quadratic(a, b, c)
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real roots
        root1 = (-b + sqrt(discriminant)) / (2*a)
        root2 = (-b - sqrt(discriminant)) / (2*a)
        return ("Two real roots", root1, root2)
    elseif discriminant == 0
        # One real root
        root = -b / (2*a)
        return ("One real root", root, root)
    else
        # Complex roots
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        return ("Complex roots", 
                complex(real_part, imaginary_part), 
                complex(real_part, -imaginary_part))
    end
end

# Example usage:
# result = solve_quadratic(1, -5, 6)  # x^2 - 5x + 6 = 0
# println(result)