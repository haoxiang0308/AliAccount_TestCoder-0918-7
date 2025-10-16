# Filtered DataFrame saved to Python file
import pandas as pd

# Data filtered where Age > 28
filtered_data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'Eve', 'Age': 32, 'City': 'Sydney', 'Salary': 65000}]

# Convert back to DataFrame if needed
df_filtered = pd.DataFrame(filtered_data)
print("Filtered DataFrame:")
print(df_filtered)
