# Función para resolver una ecuación lineal de la forma ax + b = 0
function solve_linear(a, b)
    if a == 0
        if b == 0
            return "Infinitas soluciones (cualquier x satisface la ecuación)"
        else
            return "No tiene solución (ecuación inconsistente)"
        end
    else
        return -b / a
    end
end

# Ejemplo de uso
println("Ejemplos de uso:")
println("2x + 6 = 0 -> x = ", solve_linear(2, 6))
println("3x - 9 = 0 -> x = ", solve_linear(3, -9))
println("0x + 5 = 0 -> x = ", solve_linear(0, 5))
println("0x + 0 = 0 -> x = ", solve_linear(0, 0))