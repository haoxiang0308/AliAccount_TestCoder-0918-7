#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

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
    std::uniform_int_distribution<> dis(10000, 99999);
    
    // 使用时间作为基础，加上随机数确保唯一性
    auto now = std::time(nullptr);
    std::string filename = "swap_data_" + std::to_string(now) + "_" + std::to_string(dis(gen)) + extension;
    
    return filename;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
std::string saveSwapToFile(T& a, T& b) {
    // 先交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFileName(".txt");
    
    // 打开文件并保存交换后的值
    std::ofstream outFile(filename);
    if (outFile.is_open()) {
        outFile << "After swap:" << std::endl;
        outFile << "Value 1: " << a << std::endl;
        outFile << "Value 2: " << b << std::endl;
        outFile.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
    
    return filename;
}

int main() {
    // 示例：交换整数
    int int1 = 10, int2 = 20;
    std::cout << "Before swap (integers): int1 = " << int1 << ", int2 = " << int2 << std::endl;
    std::string file1 = saveSwapToFile(int1, int2);
    std::cout << "After swap (integers): int1 = " << int1 << ", int2 = " << int2 << std::endl << std::endl;
    
    // 示例：交换浮点数
    double double1 = 3.14, double2 = 2.71;
    std::cout << "Before swap (doubles): double1 = " << double1 << ", double2 = " << double2 << std::endl;
    std::string file2 = saveSwapToFile(double1, double2);
    std::cout << "After swap (doubles): double1 = " << double1 << ", double2 = " << double2 << std::endl << std::endl;
    
    // 示例：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap (strings): str1 = " << str1 << ", str2 = " << str2 << std::endl;
    std::string file3 = saveSwapToFile(str1, str2);
    std::cout << "After swap (strings): str1 = " << str1 << ", str2 = " << str2 << std::endl << std::endl;
    
    return 0;
}