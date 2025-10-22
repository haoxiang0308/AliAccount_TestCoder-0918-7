import random
import os

# Create a table of student grades (represented as a Python list of dictionaries)
student_grades = [
    {"name": "Alice", "grade": 85},
    {"name": "Bob", "grade": 92},
    {"name": "Charlie", "grade": 78},
    {"name": "Diana", "grade": 96},
    {"name": "Eve", "grade": 88}
]

# Calculate average grade
total = sum(student["grade"] for student in student_grades)
average_grade = total / len(student_grades) if student_grades else 0

# Print the table and average
print("Student Grades:")
for student in student_grades:
    print(f"Name: {student['name']}, Grade: {student['grade']}")

print(f"\nAverage Grade: {average_grade:.2f}")

# Generate a random filename
random_filename = f"grades_{random.randint(100000, 999999)}.lua"

# Write the table and average to the random named file in Lua format
with open(random_filename, 'w') as lua_file:
    lua_file.write("-- Student grades table and average\n")
    lua_file.write("local student_grades = {\n")
    
    for student in student_grades:
        lua_file.write(f'    {{name = "{student["name"]}", grade = {student["grade"]}}},\n')
    
    lua_file.write("}\n")
    lua_file.write(f"local average_grade = {average_grade}\n")
    lua_file.write('print("Average Grade: " .. string.format("%.2f", average_grade))\n')

print(f"\nData saved to: {random_filename}")