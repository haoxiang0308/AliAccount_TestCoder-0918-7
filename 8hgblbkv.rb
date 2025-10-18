#!/usr/bin/env python3
# This file has a .rb extension but contains Python code to demonstrate
# the concept of iterating through arrays using functions (similar to blocks in Ruby)

# Create an array (list in Python) of sample elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

print("Iterating through array using a function (similar to a block in Ruby):")
for element in array:
    print(element)

print("\nUsing enumeration to get both index and element (similar to each_with_index in Ruby):")
for index, element in enumerate(array):
    print(f"{index}: {element}")

# Another example with numbers
numbers = [1, 2, 3, 4, 5]
print("\nIterating through numbers and printing their squares:")
for num in numbers:
    print(f"{num} squared is {num ** 2}")

# Using map-like functionality (similar to collect in Ruby)
print("\nUsing list comprehension (similar to map/collect in Ruby):")
squared_numbers = [num ** 2 for num in numbers]
for num in squared_numbers:
    print(num)