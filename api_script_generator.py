import os
import random
import string
import requests

def generate_random_filename(length=8, prefix="api_script_", suffix=".py"):
    """Generates a random filename."""
    random_string = ''.join(random.choice(string.ascii_lowercase + string.digits) for _ in range(length))
    return f"{prefix}{random_string}{suffix}"

def create_api_script(filename, api_url):
    """Creates a Python script that calls a REST API and saves the response."""
    script_content = f'''import requests

def main():
    url = "{api_url}"
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        print("API call successful!")
        print("Response Status Code:", response.status_code)
        print("Response Headers:", response.headers)
        print("\\nResponse Body (first 200 chars):", response.text[:200])
        # Optionally, save the full response to a file
        with open("api_response.json", "w", encoding="utf-8") as f:
            f.write(response.text)
        print("\\nFull response saved to api_response.json")
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {{e}}")

if __name__ == "__main__":
    main()
'''

    with open(filename, 'w') as f:
        f.write(script_content)
    print(f"Python script created: {{filename}}")

if __name__ == "__main__":
    # Example API URL, replace with your desired API
    API_URL = "https://jsonplaceholder.typicode.com/posts/1"
    random_filename = generate_random_filename()
    create_api_script(random_filename, API_URL)