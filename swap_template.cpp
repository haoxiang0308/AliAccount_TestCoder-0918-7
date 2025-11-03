#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <chrono>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    // 使用当前时间作为随机种子
    auto seed = std::chrono::high_resolution_clock::now().time_since_epoch().count();
    std::mt19937 generator(seed);
    std::uniform_int_distribution<int> distribution(100000, 999999); // 生成6位随机数
    
    int randomNum = distribution(generator);
    return "swap_result_" + std::to_string(randomNum) + extension;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
std::string saveSwapResult(T& a, T& b, const std::string& variableNameA = "variableA", const std::string& variableNameB = "variableB") {
    // 先交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string fileName = generateRandomFileName(".txt");
    
    // 将结果保存到文件
    std::ofstream file(fileName);
    if (file.is_open()) {
        file << "Swap Result:\n";
        file << variableNameA << ": " << a << "\n";
        file << variableNameB << ": " << b << "\n";
        file.close();
        std::cout << "Values swapped and saved to file: " << fileName << std::endl;
        return fileName;
    } else {
        std::cerr << "Error: Could not open file " << fileName << " for writing." << std::endl;
        return "";
    }
}

// 示例使用
int main() {
    // 测试整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    std::string file1 = saveSwapResult(x, y, "x", "y");
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 测试浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    std::string file2 = saveSwapResult(a, b, "a", "b");
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    std::string file3 = saveSwapResult(str1, str2, "str1", "str2");
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}