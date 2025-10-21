# This file was generated with a filtered DataFrame
import pandas as pd

# Filtered DataFrame: people with age > 28 and salary > 55000
data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'Frank', 'Age': 40, 'City': 'Berlin', 'Salary': 80000}, {'Name': 'Grace', 'Age': 33, 'City': 'Rome', 'Salary': 65000}]

df = pd.DataFrame(data)

print("Filtered DataFrame (Age > 28 and Salary > 55000):")
print(df)

# Additional information
print("\nDataFrame Info:")
print(f"Shape: {df.shape}")
print(f"Columns: {list(df.columns)}")
