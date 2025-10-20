import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    """
    titles = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.text, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            titles.append({
                'url': url,
                'title': title
            })
            
            print(f"Title for {url}: {title}")
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
    
    return titles

def save_titles_to_file(titles, filename):
    """
    Save scraped titles to a text file
    """
    with open(filename, 'w', encoding='utf-8') as f:
        for item in titles:
            f.write(f"URL: {item['url']}\n")
            f.write(f"Title: {item['title']}\n")
            f.write("-" * 50 + "\n")

def generate_random_filename(extension=".py"):
    """
    Generate a random filename
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

if __name__ == "__main__":
    # Example URLs to scrape
    urls = [
        'https://www.python.org',
        'https://www.github.com',
        'https://www.stackoverflow.com'
    ]
    
    print("Scraping page titles...")
    titles = scrape_page_titles(urls)
    
    # Generate a random filename for the script
    random_script_name = generate_random_filename(".py")
    
    # Save this script with a random name
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    with open(random_script_name, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved with random name: {random_script_name}")
    
    # Also save the results to a text file
    results_filename = generate_random_filename(".txt")
    save_titles_to_file(titles, results_filename)
    print(f"Results saved to: {results_filename}")