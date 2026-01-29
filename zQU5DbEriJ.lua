-- Функция для вычисления площади круга
-- radius: радиус круга
-- возвращает: площадь круга (pi * r^2)
function areaOfCircle(radius)
    if radius < 0 then
        error("Радиус не может быть отрицательным")
    end
    return math.pi * radius * radius
end

-- Пример использования:
-- local r = 5
-- print("Площадь круга с радиусом " .. r .. " = " .. areaOfCircle(r))
