#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

// Function to generate a random filename
std::string generateRandomFilename() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::string filename = "output_";
    
    // Use current time as seed
    std::srand(std::time(0));
    
    // Generate 10 random characters
    for (int i = 0; i < 10; ++i) {
        filename += charset[std::rand() % charset.length()];
    }
    
    filename += ".txt";
    return filename;
}

int main() {
    // Example array - you can modify this as needed
    std::vector<int> arr = {3, 7, 2, 9, 1, 8, 5, 6, 4};
    
    // Find the maximum element
    int maxElement = *std::max_element(arr.begin(), arr.end());
    
    // Generate a random filename
    std::string filename = generateRandomFilename();
    
    // Write the maximum element to the file
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Maximum element in the array: " << maxElement << std::endl;
        
        // Also write the original array for reference
        file << "Array elements: ";
        for (size_t i = 0; i < arr.size(); ++i) {
            file << arr[i];
            if (i < arr.size() - 1) file << " ";
        }
        file << std::endl;
        
        file.close();
        std::cout << "Maximum element " << maxElement << " written to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
        return 1;
    }
    
    return 0;
}