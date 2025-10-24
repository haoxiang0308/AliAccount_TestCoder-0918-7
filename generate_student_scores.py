import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .lua extension"""
    random_chars = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    return f"student_scores_{random_chars}.lua"

# Create a table (list of dictionaries) to store student scores
student_scores = [
    {"name": "Alice", "score": 85},
    {"name": "Bob", "score": 92},
    {"name": "Charlie", "score": 78},
    {"name": "Diana", "score": 96},
    {"name": "Eve", "score": 88},
    {"name": "Frank", "score": 90},
    {"name": "Grace", "score": 84},
    {"name": "Henry", "score": 91}
]

# Calculate the average score
total = sum(student["score"] for student in student_scores)
average = total / len(student_scores)

# Generate random filename
filename = generate_random_filename()

# Write the table to the file in Lua format
with open(filename, "w") as file:
    file.write("-- Student Scores Table with Average\n")
    file.write("local student_scores = {\n")
    for student in student_scores:
        file.write(f'    {{name = "{student["name"]}", score = {student["score"]}}},\n')
    file.write(f"    average = {average:.2f}\n")
    file.write("}\n\nreturn student_scores\n")

print(f"Student scores table with average has been saved to: {filename}")
print(f"Average score: {average:.2f}")

# Verify the content of the created file
print("\nContent of the created file:")
with open(filename, "r") as file:
    print(file.read())