#!/usr/bin/env python3
"""
A Python script to scrape page titles from URLs using BeautifulSoup
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title from a given URL
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None
    except Exception as e:
        print(f"Error parsing {url}: {e}")
        return None

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"scraped_titles_{random_string}.py"

def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # A test page with HTML content
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This won't have a title
    ]
    
    print("Scraping page titles...")
    titles = {}
    
    for url in urls:
        title = scrape_page_title(url)
        if title:
            titles[url] = title
            print(f"{url}: {title}")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the results to the randomly named file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write("# Scraped page titles\n\n")
        f.write("page_titles = {\n")
        for url, title in titles.items():
            f.write(f"    '{url}': '{title}',\n")
        f.write("}\n")
        
        f.write("\nif __name__ == '__main__':\n")
        f.write("    for url, title in page_titles.items():\n")
        f.write("        print(f'{url}: {title}')\n")
    
    print(f"\nResults saved to {random_filename}")

if __name__ == "__main__":
    main()