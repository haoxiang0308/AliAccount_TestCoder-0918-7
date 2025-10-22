import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 32, 27, 31, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n" + "="*50 + "\n")

# Filter the DataFrame (for example, people with age > 29)
filtered_df = df[df['Age'] > 29]

print("Filtered DataFrame (Age > 29):")
print(filtered_df)
print("\n" + "="*50 + "\n")

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Create content for the new .py file
file_content = f"""# This file was generated with filtered DataFrame data
# Filter: Age > 29

import pandas as pd

# Filtered data
data = {filtered_df.to_dict('records')}

# Create DataFrame
df = pd.DataFrame(data)

print("Filtered DataFrame:")
print(df)
"""

# Write the filtered DataFrame to the randomly named .py file
with open(random_filename, 'w') as file:
    file.write(file_content)

print(f"Filtered DataFrame saved to: {random_filename}")