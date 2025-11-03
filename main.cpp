#include "swap_template.h"

int main() {
    // 示例：交换整数
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    save_swap_result(x, y);
    std::cout << "After swap in function - x: " << x << ", y: " << y << std::endl;
    
    std::cout << std::endl;
    
    // 示例：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap - a: " << a << ", b: " << b << std::endl;
    save_swap_result(a, b);
    std::cout << "After swap in function - a: " << a << ", b: " << b << std::endl;
    
    std::cout << std::endl;
    
    // 示例：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    save_swap_result(str1, str2);
    std::cout << "After swap in function - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    return 0;
}