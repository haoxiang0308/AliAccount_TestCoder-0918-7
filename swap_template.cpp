#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    
    std::ostringstream oss;
    oss << "swap_result_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void save_swap_result(T& a, T& b, const std::string& description = "") {
    // 交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 写入文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swap Result\n";
        file << "============\n";
        if (!description.empty()) {
            file << "Description: " << description << "\n";
        }
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        file.close();
        std::cout << "Swap result saved to: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 非修改版本：保存交换前后的值
template<typename T>
void save_swap_comparison(T a, T b, const std::string& description = "") {
    T original_a = a;
    T original_b = b;
    
    // 交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 写入文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swap Comparison\n";
        file << "===============\n";
        if (!description.empty()) {
            file << "Description: " << description << "\n";
        }
        file << "Before swap:\n";
        file << "  Value 1: " << original_a << "\n";
        file << "  Value 2: " << original_b << "\n";
        file << "After swap:\n";
        file << "  Value 1: " << a << "\n";
        file << "  Value 2: " << b << "\n";
        file.close();
        std::cout << "Swap comparison saved to: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

int main() {
    // 示例1：交换整数
    int x = 10, y = 20;
    std::cout << "Original values: x = " << x << ", y = " << y << std::endl;
    save_swap_comparison(x, y, "Integer swap example");
    std::cout << "After function call: x = " << x << ", y = " << y << std::endl;
    
    std::cout << std::endl;
    
    // 示例2：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Original values: a = " << a << ", b = " << b << std::endl;
    save_swap_comparison(a, b, "Double swap example");
    std::cout << "After function call: a = " << a << ", b = " << b << std::endl;
    
    std::cout << std::endl;
    
    // 示例3：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Original values: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    save_swap_comparison(str1, str2, "String swap example");
    std::cout << "After function call: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}