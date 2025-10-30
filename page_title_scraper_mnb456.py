#!/usr/bin/env python3
"""
A Python script to scrape page titles from URLs using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def get_page_title(url):
    """
    Fetches the title of a webpage from the given URL.
    
    Args:
        url (str): The URL to scrape the title from
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Add http:// if not present
        if not url.startswith(('http://', 'https://')):
            url = 'http://' + url
        
        # Make a request to the URL
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"

def scrape_multiple_pages(urls):
    """
    Scrapes titles from multiple URLs.
    
    Args:
        urls (list): A list of URLs to scrape
        
    Returns:
        dict: A dictionary mapping URLs to their titles
    """
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = get_page_title(url)
        results[url] = title
        print(f"Title: {title}\n")
    
    return results

if __name__ == "__main__":
    # Example URLs to scrape
    urls = [
        "https://www.python.org",
        "https://www.wikipedia.org",
        "https://www.github.com"
    ]
    
    print("Web Page Title Scraper using BeautifulSoup")
    print("=" * 45)
    
    # Scrape titles from the example URLs
    results = scrape_multiple_pages(urls)
    
    # Print summary
    print("\nSummary of scraped titles:")
    print("-" * 30)
    for url, title in results.items():
        print(f"{url}: {title}")