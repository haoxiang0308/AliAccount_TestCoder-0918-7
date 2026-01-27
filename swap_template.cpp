#include <iostream>
#include <string>
#include <random>
#include <fstream>
#include <ctime>

// 模板函数：交换两个变量的值
template <typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFilename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999);
    
    return "swap_result_" + std::to_string(dis(gen)) + extension;
}

// 将交换结果保存到文件
template <typename T>
void saveToFile(const T& a, const T& b, const std::string& filename) {
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "交换后的值:\n";
        file << "a = " << a << "\n";
        file << "b = " << b << "\n";
        file.close();
        std::cout << "结果已保存到文件: " << filename << std::endl;
    } else {
        std::cerr << "无法打开文件进行写入" << std::endl;
    }
}

int main() {
    // 测试整数交换
    int x = 10, y = 20;
    std::cout << "交换前: x = " << x << ", y = " << y << std::endl;
    
    swapValues(x, y);
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl;
    
    std::string filename1 = generateRandomFilename();
    saveToFile(x, y, filename1);
    
    std::cout << "\n---\n\n";
    
    // 测试浮点数交换
    double a = 3.14, b = 2.71;
    std::cout << "交换前: a = " << a << ", b = " << b << std::endl;
    
    swapValues(a, b);
    std::cout << "交换后: a = " << a << ", b = " << b << std::endl;
    
    std::string filename2 = generateRandomFilename();
    saveToFile(a, b, filename2);
    
    std::cout << "\n---\n\n";
    
    // 测试字符串交换
    std::string s1 = "Hello", s2 = "World";
    std::cout << "交换前: s1 = " << s1 << ", s2 = " << s2 << std::endl;
    
    swapValues(s1, s2);
    std::cout << "交换后: s1 = " << s1 << ", s2 = " << s2 << std::endl;
    
    std::string filename3 = generateRandomFilename();
    saveToFile(s1, s2, filename3);
    
    return 0;
}