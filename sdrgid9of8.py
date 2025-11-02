# Filtered DataFrame saved as Python code

import pandas as pd

# Data for filtered DataFrame
filtered_data = [{'Name': 'Bob', 'Age': 32, 'City': 'London', 'Salary': 65000}, {'Name': 'David', 'Age': 47, 'City': 'Tokyo', 'Salary': 80000}, {'Name': 'Frank', 'Age': 35, 'City': 'Berlin', 'Salary': 70000}, {'Name': 'Grace', 'Age': 29, 'City': 'Rome', 'Salary': 58000}, {'Name': 'Henry', 'Age': 41, 'City': 'Madrid', 'Salary': 75000}]

# Create DataFrame from the data
df_filtered = pd.DataFrame(filtered_data)

print('Filtered DataFrame:')
print(df_filtered)
