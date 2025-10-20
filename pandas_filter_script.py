import pandas as pd
import random
import string

def create_filtered_dataframe_script():
    """
    Creates a script that filters a DataFrame and saves it to a randomly named .py file.
    """
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
        'Age': [25, 30, 35, 28, 22],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney'],
        'Salary': [50000, 60000, 70000, 55000, 45000]
    }

    df = pd.DataFrame(data)

    # Filter the DataFrame (for example, people with age > 25)
    filtered_df = df[df['Age'] > 25]

    print("Original DataFrame:")
    print(df)
    print("\nFiltered DataFrame (Age > 25):")
    print(filtered_df)

    # Generate a random filename
    random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

    # Save the filtered DataFrame to the randomly named file
    with open(random_filename, 'w') as f:
        f.write("# Filtered DataFrame saved to file\n")
        f.write("import pandas as pd\n\n")
        f.write("filtered_data = ")
        f.write(repr(filtered_df.to_dict()))  # Using repr of dict for proper Python structure
        f.write("\n")
        f.write("import pandas as pd\n")
        f.write("filtered_df = pd.DataFrame(filtered_data)\n")
        f.write("print('Filtered data:')\n")
        f.write("print(filtered_df)\n")

    print(f"\nFiltered DataFrame saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_filtered_dataframe_script()