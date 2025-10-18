#!/usr/bin/env python3
"""
Script that creates another Python script to scrape page titles using BeautifulSoup.
The created script will have a random filename.
"""

import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{random_string}{extension}"

def create_scraper_script():
    """Create the BeautifulSoup scraper script with a random filename."""
    # The content of the scraper script
    scraper_content = '''#!/usr/bin/env python3
"""
A Python script to scrape page titles from URLs using BeautifulSoup.
This script will save the titles to a text file.
"""

import requests
from bs4 import BeautifulSoup
import random
import string
from urllib.parse import urlparse


def scrape_page_title(url):
    """Scrape the title from a given URL."""
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
    except requests.RequestException as e:
        print(f"Error fetching {{url}}: {{e}}")
        return None
    except Exception as e:
        print(f"Error parsing {{url}}: {{e}}")
        return None


def main():
    # Example URLs to scrape (you can modify this list)
    urls = [
        "https://httpbin.org/html",  # A test page that returns HTML
        "https://example.com",
        "https://httpbin.org/json"  # This will likely not have a title tag
    ]
    
    titles = []
    
    print("Scraping page titles...")
    for url in urls:
        print(f"Processing: {{url}}")
        title = scrape_page_title(url)
        if title:
            titles.append((url, title))
            print(f"Title: {{title}}")
    
    # Save results to a file
    output_filename = "scraped_titles.txt"
    with open(output_filename, 'w', encoding='utf-8') as f:
        for url, title in titles:
            f.write(f"URL: {{url}}\\nTitle: {{title}}\\n\\n")
    
    print(f"\\nResults saved to {{output_filename}}")


if __name__ == "__main__":
    main()
'''

    # Generate a random filename
    random_filename = generate_random_filename(".py")
    
    # Write the scraper script to the randomly named file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(scraper_content)
    
    print(f"Created scraper script with random name: {random_filename}")
    return random_filename

if __name__ == "__main__":
    created_file = create_scraper_script()
    print(f"Successfully created {created_file} with BeautifulSoup scraping functionality.")