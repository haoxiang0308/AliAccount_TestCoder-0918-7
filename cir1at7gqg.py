# This file was generated with filtered DataFrame data
# Filter condition: Age > 28

import pandas as pd

# Filtered DataFrame
data = [{'Name': 'Bob', 'Age': 30, 'City': 'Los Angeles', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Chicago', 'Salary': 70000}, {'Name': 'Eve', 'Age': 32, 'City': 'Phoenix', 'Salary': 65000}]

# Create DataFrame
filtered_df = pd.DataFrame(data)

print("Filtered DataFrame:")
print(filtered_df)
