import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)

# Filter the DataFrame: select people older than 28
filtered_df = df[df['Age'] > 28]

print("\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Save the filtered DataFrame to the randomly named Python file
with open(random_filename, 'w') as f:
    f.write('# Filtered DataFrame saved to Python file\n')
    f.write('import pandas as pd\n\n')
    f.write('# Data filtered where Age > 28\n')
    f.write(f'filtered_data = {filtered_df.to_dict(orient="records")}\n\n')
    f.write('# Convert back to DataFrame if needed\n')
    f.write('df_filtered = pd.DataFrame(filtered_data)\n')
    f.write('print("Filtered DataFrame:")\n')
    f.write('print(df_filtered)\n')

print(f"\nFiltered DataFrame saved to {random_filename}")