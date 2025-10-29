import random
import os

# Create a table (dictionary in Python) to store student grades
student_grades = [
    {"name": "Alice", "grade": 85},
    {"name": "Bob", "grade": 92},
    {"name": "Charlie", "grade": 78},
    {"name": "Diana", "grade": 96},
    {"name": "Eve", "grade": 88}
]

# Function to calculate average grade
def calculate_average(grades):
    total = sum(student["grade"] for student in grades)
    return total / len(grades)

# Calculate average
average = calculate_average(student_grades)

# Print the results
print("Student Grades:")
for student in student_grades:
    print(f"{student['name']}: {student['grade']}")

print(f"\nAverage Grade: {average:.2f}")

# Save the table and average to a new file with a random name in Lua format
random_name = f"grades_output_{random.randint(10000, 99999)}.lua"

with open(random_name, "w") as file:
    file.write("-- Student grades and average\n")
    file.write("local student_grades = {\n")
    for student in student_grades:
        file.write(f'    {{name = "{student["name"]}", grade = {student["grade"]}}},\n')
    file.write("}\n\n")
    file.write(f"local average = {average:.2f}\n\n")
    file.write("-- Function to get the average\n")
    file.write("local function get_average()\n")
    file.write("    return average\n")
    file.write("end\n\n")
    file.write("return {grades = student_grades, average = get_average()}\n")
    
print(f"\nData saved to: {random_name}")