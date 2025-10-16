#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

std::string generateRandomFileName() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::string fileName = "output_";
    
    // Use time as seed for random number generator
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    // Generate a random suffix of 8 characters
    for (int i = 0; i < 8; i++) {
        fileName += charset[dis(gen)];
    }
    fileName += ".txt";
    
    return fileName;
}

int findMaxInArray(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::runtime_error("Array is empty");
    }
    
    int maxVal = arr[0];
    for (size_t i = 1; i < arr.size(); i++) {
        if (arr[i] > maxVal) {
            maxVal = arr[i];
        }
    }
    return maxVal;
}

int main() {
    // Example array - you can modify this as needed
    std::vector<int> numbers = {3, 7, 2, 9, 1, 8, 4, 6, 5};
    
    std::cout << "Array elements: ";
    for (int num : numbers) {
        std::cout << num << " ";
    }
    std::cout << std::endl;
    
    try {
        int maxValue = findMaxInArray(numbers);
        std::cout << "Maximum value in array: " << maxValue << std::endl;
        
        // Generate a random file name
        std::string fileName = generateRandomFileName();
        
        // Write the maximum value to the file
        std::ofstream outFile(fileName);
        if (outFile.is_open()) {
            outFile << maxValue << std::endl;
            outFile.close();
            std::cout << "Maximum value saved to file: " << fileName << std::endl;
        } else {
            std::cerr << "Error: Could not open file " << fileName << " for writing." << std::endl;
            return 1;
        }
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}