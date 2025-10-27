function solve_quadratic(a, b, c)
    """
    Решает квадратное уравнение вида ax^2 + bx + c = 0
    Возвращает кортеж (x1, x2), где x1 и x2 - корни уравнения
    Если корней нет, возвращает (nothing, nothing)
    Если один корень, возвращает (x, x)
    """
    # Вычисляем дискриминант
    D = b^2 - 4*a*c
    
    if D < 0
        # Нет вещественных корней
        return (nothing, nothing)
    elseif D == 0
        # Один корень
        x = -b / (2*a)
        return (x, x)
    else
        # Два корня
        sqrt_D = sqrt(D)
        x1 = (-b + sqrt_D) / (2*a)
        x2 = (-b - sqrt_D) / (2*a)
        return (x1, x2)
    end
end

# Пример использования
println("Примеры решения квадратных уравнений:")
println("x^2 - 5x + 6 = 0: ", solve_quadratic(1, -5, 6))
println("x^2 - 2x + 1 = 0: ", solve_quadratic(1, -2, 1))
println("x^2 + 1 = 0: ", solve_quadratic(1, 0, 1))