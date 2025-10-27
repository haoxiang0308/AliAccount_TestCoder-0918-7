import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 32, 18, 47, 22, 35, 29, 41],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 65000, 35000, 80000, 42000, 70000, 55000, 75000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n")

# Filter the DataFrame: people older than 25
filtered_df = df[df['Age'] > 25]

print("Filtered DataFrame (Age > 25):")
print(filtered_df)
print("\n")

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
random_filename = f"{random_name}.py"

# Save the filtered DataFrame to a Python file with a random name
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to this file\n\n")
    f.write("import pandas as pd\n\n")
    f.write("filtered_data = ")
    f.write(repr(filtered_df.to_dict('records')))
    f.write("\n\n")
    f.write("df = pd.DataFrame(filtered_data)\n")
    f.write("print('Filtered DataFrame:')\n")
    f.write("print(df)\n")

print(f"Filtered DataFrame saved to {random_filename}")
print(f"File exists: {os.path.exists(random_filename)}")