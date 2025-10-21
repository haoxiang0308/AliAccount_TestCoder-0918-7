import pandas as pd
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def create_and_filter_dataframe():
    """Create a sample DataFrame, filter it, and save to a randomly named .py file."""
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
    print("\n")
    
    # Filter the DataFrame (for example, people older than 28)
    filtered_df = df[df['Age'] > 28]
    print("Filtered DataFrame (Age > 28):")
    print(filtered_df)
    print("\n")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving filtered DataFrame to: {random_filename}")
    
    # Write the filtered DataFrame to the randomly named .py file
    with open(random_filename, 'w') as f:
        f.write("# Filtered DataFrame\n")
        f.write("import pandas as pd\n\n")
        f.write("# Data for the filtered DataFrame:\n")
        f.write(f"filtered_data = {filtered_df.to_dict('records')}\n\n")
        f.write("# Create DataFrame from the data\n")
        f.write("df_filtered = pd.DataFrame(filtered_data)\n\n")
        f.write("print('Filtered DataFrame:')\n")
        f.write("print(df_filtered)\n")
    
    print(f"Successfully saved filtered DataFrame to {random_filename}")
    return random_filename

if __name__ == "__main__":
    created_file = create_and_filter_dataframe()
    print(f"\nRandomly named file created: {created_file}")