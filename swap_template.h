#ifndef SWAP_TEMPLATE_H
#define SWAP_TEMPLATE_H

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

// 生成随机文件名的辅助函数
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
void save_swap_result(T& a, T& b, const std::string& filename = "") {
    // 先交换值
    swap_values(a, b);
    
    // 如果没有提供文件名，则生成随机文件名
    std::string output_filename = filename.empty() ? generate_random_filename() : filename;
    
    std::ofstream file(output_filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        file.close();
        std::cout << "Swap result saved to file: " << output_filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << output_filename << " for writing." << std::endl;
    }
}

#endif // SWAP_TEMPLATE_H