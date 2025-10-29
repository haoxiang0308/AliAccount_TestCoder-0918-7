# Scraped Page Titles
titles = {
    'https://httpbin.org/html': 'No title found',
    'https://example.com': 'Example Domain',
    'https://httpbin.org/robots.txt': 'No title found',
}

if __name__ == '__main__':
    print('Scraped Titles:')
    for url, title in titles.items():
        print(f'{url}: {title}')
