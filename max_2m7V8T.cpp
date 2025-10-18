#include <iostream>
#include <vector>
#include <algorithm>
#include <climits>

int main() {
    // Пример массива целых чисел
    std::vector<int> arr = {3, 7, 2, 9, 1, 5, 8, 4, 6};
    
    // Проверка на пустой массив
    if (arr.empty()) {
        std::cout << "Массив пуст" << std::endl;
        return 1;
    }
    
    // Нахождение максимального элемента
    int max_element = *std::max_element(arr.begin(), arr.end());
    
    std::cout << "Максимальное число в массиве: " << max_element << std::endl;
    
    return 0;
}