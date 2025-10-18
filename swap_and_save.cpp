#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999);  // 生成6位随机数
    
    std::ostringstream oss;
    oss << "random_" << dis(gen) << extension;
    return oss.str();
}

// 模板函数：将两个值保存到随机命名的文件中
template<typename T>
std::string saveToRandomFile(const T& a, const T& b, const std::string& extension = ".txt") {
    std::string filename = generateRandomFileName(extension);
    
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Value 1: " << a << std::endl;
        file << "Value 2: " << b << std::endl;
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
    
    return filename;
}

int main() {
    // 示例：交换整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    
    swapValues(x, y);
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;
    
    // 保存交换后的值到随机命名的文件
    std::string filename1 = saveToRandomFile(x, y, ".txt");
    
    // 示例：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "\nBefore swap: a = " << a << ", b = " << b << std::endl;
    
    swapValues(a, b);
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl;
    
    // 保存交换后的值到随机命名的文件
    std::string filename2 = saveToRandomFile(a, b, ".dat");
    
    // 示例：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "\nBefore swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    swapValues(str1, str2);
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    // 保存交换后的值到随机命名的文件
    std::string filename3 = saveToRandomFile(str1, str2, ".log");
    
    return 0;
}