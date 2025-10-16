#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(url):
    """
    Scrapes page titles from the given URL
    """
    try:
        # Add http:// if not present
        if not url.startswith(('http://', 'https://')):
            url = 'http://' + url
            
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find all title tags
        title_tags = soup.find_all('title')
        titles = [title.get_text().strip() for title in title_tags]
        
        # Also find h1, h2, h3 tags as additional "titles" or headings
        heading_tags = soup.find_all(['h1', 'h2', 'h3'])
        headings = [heading.get_text().strip() for heading in heading_tags]
        
        return titles, headings
        
    except requests.RequestException as e:
        print(f"Error fetching the URL: {e}")
        return [], []
    except Exception as e:
        print(f"An error occurred: {e}")
        return [], []

def main():
    # Example URL - you can change this to any URL you want to scrape
    url = input("Enter the URL to scrape titles from (e.g., example.com): ").strip()
    
    if not url:
        print("No URL provided, using example.com")
        url = "example.com"
    
    titles, headings = scrape_page_titles(url)
    
    print("\n--- Page Titles ---")
    if titles:
        for i, title in enumerate(titles, 1):
            print(f"{i}. {title}")
    else:
        print("No title tags found.")
    
    print("\n--- Headings (H1, H2, H3) ---")
    if headings:
        for i, heading in enumerate(headings, 1):
            print(f"{i}. {heading}")
    else:
        print("No heading tags found.")

if __name__ == "__main__":
    main()