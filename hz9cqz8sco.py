# Filtered DataFrame saved to this file
import pandas as pd

filtered_data = {'Name': ['Bob', 'David', 'Frank', 'Henry'], 'Age': [32, 47, 38, 55], 'City': ['London', 'Tokyo', 'London', 'Berlin'], 'Salary': [65000, 80000, 70000, 90000]}
df = pd.DataFrame(filtered_data)
print('Filtered DataFrame:')
print(df)
