import random
import os

# Generate a random filename
random_name = f"student_data_{random.randint(1000, 9999)}.lua"

# Student grades data
student_grades = {
    "Alice": 85,
    "Bob": 92,
    "Charlie": 78,
    "Diana": 96,
    "Eve": 88
}

# Calculate average
def calculate_average(grades):
    if len(grades) == 0:
        return 0
    return sum(grades.values()) / len(grades)

average = calculate_average(student_grades)

# Write the data to the randomly named file
with open(random_name, "w") as file:
    file.write("-- Student grades data\n")
    file.write("local studentGrades = {\n")
    for name, grade in student_grades.items():
        file.write(f'    ["{name}"] = {grade},\n')
    file.write("}\n\n")
    file.write(f'local average = {average:.2f}\n\n')
    file.write("-- Function to calculate average grade\n")
    file.write("function calculateAverage(grades)\n")
    file.write("    local sum = 0\n")
    file.write("    local count = 0\n")
    file.write("    \n")
    file.write("    for name, grade in pairs(grades) do\n")
    file.write("        sum = sum + grade\n")
    file.write("        count = count + 1\n")
    file.write("    end\n")
    file.write("    \n")
    file.write("    if count > 0 then\n")
    file.write("        return sum / count\n")
    file.write("    else\n")
    file.write("        return 0\n")
    file.write("    end\n")
    file.write("end\n\n")
    file.write("return {\n")
    file.write("    grades = studentGrades,\n")
    file.write("    average = average,\n")
    file.write("    calculateAverage = calculateAverage\n")
    file.write("}\n")

print(f"Student grades and average saved to: {random_name}")