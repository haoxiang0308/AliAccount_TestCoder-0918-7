import pandas as pd
import random
import string
import os

def create_filtered_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 22, 40, 33, 27],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
        'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
    }
    
    df = pd.DataFrame(data)
    
    # Filter the DataFrame: people with age between 25 and 35 and salary > 50000
    filtered_df = df[(df['Age'] >= 25) & (df['Age'] <= 35) & (df['Salary'] > 50000)]
    
    # Generate a random filename
    random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'
    
    # Save the filtered DataFrame to the randomly named .py file
    with open(random_filename, 'w') as f:
        f.write("# Filtered DataFrame\n")
        f.write("import pandas as pd\n\n")
        f.write(f"filtered_data = {filtered_df.to_dict(orient='records')}\n")
        f.write("df = pd.DataFrame(filtered_data)\n")
        f.write("print('Filtered DataFrame:')\n")
        f.write("print(df)\n")
    
    print(f"Filtered DataFrame has been saved to '{random_filename}'")
    print(f"Filter criteria: Age between 25-35 and Salary > 50000")
    print(f"Original DataFrame shape: {df.shape}")
    print(f"Filtered DataFrame shape: {filtered_df.shape}")
    
    return random_filename

if __name__ == "__main__":
    filename = create_filtered_dataframe()