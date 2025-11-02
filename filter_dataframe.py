import pandas as pd
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def filter_and_save_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 32, 18, 47, 22, 35, 29, 41],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
        'Salary': [50000, 65000, 45000, 80000, 52000, 70000, 58000, 75000]
    }
    
    df = pd.DataFrame(data)
    
    # Filter the DataFrame - for example, people older than 25
    filtered_df = df[df['Age'] > 25]
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the filtered DataFrame to the randomly named .py file
    with open(random_filename, 'w') as f:
        f.write("# Filtered DataFrame saved as Python code\n\n")
        f.write("import pandas as pd\n\n")
        f.write("# Data for filtered DataFrame\n")
        f.write(f"filtered_data = {filtered_df.to_dict('records')}\n\n")
        f.write("# Create DataFrame from the data\n")
        f.write("df_filtered = pd.DataFrame(filtered_data)\n\n")
        f.write("print('Filtered DataFrame:')\n")
        f.write("print(df_filtered)\n")
    
    print(f"Filtered DataFrame saved to: {random_filename}")
    print("Filtered DataFrame:")
    print(filtered_df)
    
    return random_filename

if __name__ == "__main__":
    filter_and_save_dataframe()