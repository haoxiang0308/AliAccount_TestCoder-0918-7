import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n" + "="*50 + "\n")

# Filter the DataFrame: select people with age > 28 and salary > 55000
filtered_df = df[(df['Age'] > 28) & (df['Salary'] > 55000)]

print("Filtered DataFrame (Age > 28 and Salary > 55000):")
print(filtered_df)
print("\n" + "="*50 + "\n")

# Generate a random filename for the Python file
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Save the filtered DataFrame to a randomly named Python file
random_filename = generate_random_filename()

# Create content for the new Python file
file_content = f'''# This file was generated with a filtered DataFrame
import pandas as pd

# Filtered DataFrame: people with age > 28 and salary > 55000
data = {filtered_df.to_dict(orient="records")}

df = pd.DataFrame(data)

print("Filtered DataFrame (Age > 28 and Salary > 55000):")
print(df)

# Additional information
print("\\nDataFrame Info:")
print(f"Shape: {{df.shape}}")
print(f"Columns: {{list(df.columns)}}")
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as file:
    file.write(file_content)

print(f"Filtered DataFrame saved to: {random_filename}")
print(f"File exists: {os.path.exists(random_filename)}")

# Verify the content of the created file
print(f"\nContent of {random_filename}:")
with open(random_filename, 'r') as file:
    print(file.read())