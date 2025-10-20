# Filtered DataFrame saved to file
import pandas as pd

filtered_data = {'Name': {1: 'Bob', 2: 'Charlie', 3: 'David'}, 'Age': {1: 30, 2: 35, 3: 28}, 'City': {1: 'London', 2: 'Paris', 3: 'Tokyo'}, 'Salary': {1: 60000, 2: 70000, 3: 55000}}
import pandas as pd
filtered_df = pd.DataFrame(filtered_data)
print('Filtered data:')
print(filtered_df)
