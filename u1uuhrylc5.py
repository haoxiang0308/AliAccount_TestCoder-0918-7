#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls: List of URLs to scrape or a single URL string
    
    Returns:
        List of tuples containing (URL, Title)
    """
    if isinstance(urls, str):
        urls = [urls]
    
    results = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            print(f"Scraping: {url}")
            
            # Make request with headers to avoid blocking
            headers = {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
            }
            
            response = requests.get(url, headers=headers, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            # Parse the HTML content
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            title = title_tag.get_text().strip() if title_tag else "No title found"
            
            results.append((url, title))
            
            # Be respectful - add a small delay between requests
            time.sleep(1)
            
        except requests.exceptions.RequestException as e:
            print(f"Error scraping {url}: {str(e)}")
            results.append((url, f"Error: {str(e)}"))
        except Exception as e:
            print(f"Unexpected error scraping {url}: {str(e)}")
            results.append((url, f"Error: {str(e)}"))
    
    return results

def main():
    # Example URLs to scrape
    urls_to_scrape = [
        "https://httpbin.org/html",  # Test page with HTML
        "https://example.com",       # Example domain
        "https://httpbin.org/json"   # Test page with JSON (no title)
    ]
    
    print("Starting to scrape page titles...")
    print("-" * 50)
    
    results = scrape_page_titles(urls_to_scrape)
    
    print("\nScraping Results:")
    print("-" * 50)
    
    for url, title in results:
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    # Optionally save results to a file
    with open("scraped_titles.txt", "w", encoding="utf-8") as f:
        for url, title in results:
            f.write(f"URL: {url}\nTitle: {title}\n{'-'*50}\n")
    
    print("Results saved to 'scraped_titles.txt'")

if __name__ == "__main__":
    main()