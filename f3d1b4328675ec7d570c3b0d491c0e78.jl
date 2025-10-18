function solve_quadratic(a, b, c)
    # Проверка, является ли уравнение квадратным
    if a == 0
        error("Коэффициент 'a' не может быть равен нулю для квадратного уравнения.")
    end

    # Вычисление дискриминанта
    discriminant = b^2 - 4*a*c

    if discriminant > 0
        # Два различных действительных корня
        sqrt_discriminant = sqrt(discriminant)
        root1 = (-b + sqrt_discriminant) / (2*a)
        root2 = (-b - sqrt_discriminant) / (2*a)
        return (root1, root2)
    elseif discriminant == 0
        # Один действительный корень (кратный корень)
        root = -b / (2*a)
        return (root, root)
    else
        # Комплексные корни
        sqrt_discriminant = sqrt(complex(discriminant))
        root1 = (-b + sqrt_discriminant) / (2*a)
        root2 = (-b - sqrt_discriminant) / (2*a)
        return (root1, root2)
    end
end

# Пример использования
println("Пример решения квадратного уравнения x^2 - 5x + 6 = 0:")
roots = solve_quadratic(1, -5, 6)
println("Корни: ", roots)