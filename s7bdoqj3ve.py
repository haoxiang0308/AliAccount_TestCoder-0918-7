# This file was generated with filtered DataFrame data
# Filter: Age > 29

import pandas as pd

# Filtered data
data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'Eve', 'Age': 32, 'City': 'Sydney', 'Salary': 65000}, {'Name': 'Grace', 'Age': 31, 'City': 'Madrid', 'Salary': 68000}]

# Create DataFrame
df = pd.DataFrame(data)

print("Filtered DataFrame:")
print(df)
