import pandas as pd
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def filter_dataframe_and_save():
    """Create a DataFrame, filter it, and save the filtered data to a randomly named .py file."""
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
        'Age': [25, 30, 35, 28, 32, 27],
        'City': ['New York', 'Los Angeles', 'Chicago', 'Houston', 'Phoenix', 'Philadelphia'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 52000]
    }
    
    df = pd.DataFrame(data)
    print("Original DataFrame:")
    print(df)
    print()
    
    # Filter the DataFrame (e.g., people older than 28)
    filtered_df = df[df['Age'] > 28]
    print("Filtered DataFrame (Age > 28):")
    print(filtered_df)
    print()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving filtered DataFrame to: {random_filename}")
    
    # Create content to save to the file
    content = f"""# This file was generated with filtered DataFrame data
# Filter condition: Age > 28

import pandas as pd

# Filtered DataFrame
data = {filtered_df.to_dict('records')}

# Create DataFrame
filtered_df = pd.DataFrame(data)

print("Filtered DataFrame:")
print(filtered_df)
"""
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(content)
    
    print(f"Successfully saved filtered DataFrame to {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Make sure pandas is available
    try:
        import pandas as pd
        filename = filter_dataframe_and_save()
        print(f"\nProcess completed. File saved as: {filename}")
    except ImportError:
        print("Pandas is not installed. Please install it using 'pip install pandas'")