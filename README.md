# Dart Network Fetcher

This program demonstrates how to asynchronously fetch data from a network URL and save it to a randomly named .dart file using Dart.

## Features

- Asynchronous network data fetching using `HttpClient`
- Random filename generation using `Random().nextInt(1000000)`
- Error handling for network requests
- Data saved to .dart files with random names

## How to Run

```bash
dart network_fetcher.dart
```

## Program Structure

- `fetchAndSaveNetworkData(String url)`: Main function that fetches data from a URL and saves it to a randomly named .dart file
- `main()`: Entry point that demonstrates the functionality using the GitHub API

## Example Output

The program will output something like:
```
Data successfully fetched from https://api.github.com/users/octocat and saved to data_338282.dart
File created: data_338282.dart
```

A new .dart file with random name will be created containing the fetched data.