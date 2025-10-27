import numpy as np
import scipy.io
import random
import string
import os

def calculate_mean(input_array):
    """
    Function to calculate the mean of an input array
    Similar to the MATLAB function we created
    """
    if len(input_array) == 0:
        raise ValueError("Input array cannot be empty")
    
    return sum(input_array) / len(input_array)

def generate_random_filename(extension=".mat"):
    """Generate a random filename with specified extension"""
    letters = string.ascii_lowercase
    random_part = ''.join(random.choice(letters) for i in range(8))
    return f"result_{random_part}{extension}"

# Example input data
input_data = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Calculate mean
mean_value = calculate_mean(input_data)

# Generate random filename
random_filename = generate_random_filename()

# Save the mean value to a .mat file (similar to MATLAB)
scipy.io.savemat(random_filename, {'meanValue': mean_value})

print(f"Mean value ({mean_value}) saved to file: {random_filename}")

# Also save the MATLAB function as a .m file
matlab_function_content = """function result = calculateMean(inputArray)
% This function calculates the mean of an input array
% Input: inputArray - numeric array
% Output: result - mean value of the array

    if isempty(inputArray)
        error('Input array cannot be empty');
    end
    
    result = sum(inputArray(:)) / numel(inputArray);
end"""

with open("mean_function.m", "w") as f:
    f.write(matlab_function_content)

print("MATLAB function saved as: mean_function.m")