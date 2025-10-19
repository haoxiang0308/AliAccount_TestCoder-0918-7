#!/usr/bin/env python3
"""
A Python script to scrape page titles from URLs using BeautifulSoup.
This script fetches web pages and extracts their titles.
"""

import requests
from bs4 import BeautifulSoup
import random
import string
from urllib.parse import urljoin, urlparse

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

def scrape_title_from_url(url):
    """Scrape the title from a given URL."""
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
    except requests.exceptions.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None
    except Exception as e:
        print(f"Error parsing {url}: {e}")
        return None

def scrape_multiple_urls(urls):
    """Scrape titles from multiple URLs."""
    titles = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_title_from_url(url)
        if title:
            titles[url] = title
    return titles

def save_titles_to_file(titles, filename="scraped_titles.txt"):
    """Save the scraped titles to a file."""
    with open(filename, 'w', encoding='utf-8') as f:
        for url, title in titles.items():
            f.write(f"URL: {url}\nTitle: {title}\n\n")
    print(f"Titles saved to {filename}")

def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # A test page that returns HTML
        "https://example.com",
        "https://httpbin.org/redirect/1",  # This will redirect to httpbin.org
    ]
    
    print("Starting to scrape page titles...")
    titles = scrape_multiple_urls(urls)
    
    if titles:
        print("\nScraped titles:")
        for url, title in titles.items():
            print(f"  {url} -> {title}")
        
        # Save to file
        save_titles_to_file(titles, "scraped_titles.txt")
    else:
        print("No titles were scraped successfully.")

if __name__ == "__main__":
    main()