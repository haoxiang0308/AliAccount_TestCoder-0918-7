# Scraped page titles

page_titles = {
    'https://example.com': 'Example Domain',
}

if __name__ == '__main__':
    for url, title in page_titles.items():
        print(f'{url}: {title}')
