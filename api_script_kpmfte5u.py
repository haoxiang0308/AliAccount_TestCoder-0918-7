import requests

def main():
    url = "https://jsonplaceholder.typicode.com/posts/1"
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        print("API call successful!")
        print("Response Status Code:", response.status_code)
        print("Response Headers:", response.headers)
        print("\nResponse Body (first 200 chars):", response.text[:200])
        # Optionally, save the full response to a file
        with open("api_response.json", "w", encoding="utf-8") as f:
            f.write(response.text)
        print("\nFull response saved to api_response.json")
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    main()
