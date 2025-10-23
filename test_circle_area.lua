-- Загружаем функцию из файла со случайным именем
dofile("/workspace/1d51e479a6127ac2.lua")

-- Тестируем функцию с разными значениями радиуса
local test_radii = {1, 2, 3, 5, 10}

print("Тестирование функции вычисления площади круга:")
for i, radius in ipairs(test_radii) do
    local area = calculateCircleArea(radius)
    print("Радиус: " .. radius .. ", Площадь: " .. area)
end

-- Тестируем случай с отрицательным радиусом
print("\nТестирование с отрицательным радиусом:")
local status, err = pcall(calculateCircleArea, -5)
if not status then
    print("Ошибка (как и ожидалось): " .. err)
end