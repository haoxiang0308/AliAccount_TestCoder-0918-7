import pandas as pd
import random
import string

# Create a sample DataFrame for demonstration
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

# Filter the DataFrame - for example, people with age less than 30
filtered_df = df[df['Age'] < 30]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age < 30):")
print(filtered_df)

# Save the filtered DataFrame to a CSV file
filtered_df.to_csv('filtered_data.csv', index=False)
print("\nFiltered data saved to 'filtered_data.csv'")

# Generate a random filename
random_filename = 'script_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Create content for the new script
script_content = '''import pandas as pd

# This is a randomly named script that demonstrates DataFrame filtering
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

# Filter the DataFrame - people with salary greater than 55000
filtered_df = df[df['Salary'] > 55000]

print("Filtered DataFrame (Salary > 55000):")
print(filtered_df)

# Save the filtered data
filtered_df.to_csv('high_salary_data.csv', index=False)
print("High salary data saved to 'high_salary_data.csv'")
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Randomly named script saved as: {random_filename}")