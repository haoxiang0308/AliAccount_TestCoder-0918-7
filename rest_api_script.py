import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API and save the response to a randomly named .py file
    """
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make GET request to the API
        response = requests.get(api_url)
        
        # Check if request was successful
        response.raise_for_status()
        
        # Parse JSON response
        data = response.json()
        
        # Generate a random filename
        random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
        
        # Save the API response to the randomly named file
        with open(random_filename, 'w') as file:
            file.write(f"# API Response saved from {api_url}\n")
            file.write("# This is a randomly named Python file\n\n")
            file.write("api_response = ")
            file.write(json.dumps(data, indent=2))
            file.write("\n")
        
        print(f"API response saved to {random_filename}")
        print("Data:", data)
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    call_rest_api()