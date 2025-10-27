# Filtered DataFrame saved to this file

import pandas as pd

filtered_data = [{'Name': 'Bob', 'Age': 32, 'City': 'London', 'Salary': 65000}, {'Name': 'David', 'Age': 47, 'City': 'Tokyo', 'Salary': 80000}, {'Name': 'Frank', 'Age': 35, 'City': 'Berlin', 'Salary': 70000}, {'Name': 'Grace', 'Age': 29, 'City': 'Madrid', 'Salary': 55000}, {'Name': 'Henry', 'Age': 41, 'City': 'Rome', 'Salary': 75000}]

df = pd.DataFrame(filtered_data)
print('Filtered DataFrame:')
print(df)
