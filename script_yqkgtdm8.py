import pandas as pd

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
