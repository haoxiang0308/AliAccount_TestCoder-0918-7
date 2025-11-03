# Even Number Filter

This project contains a JavaScript function that filters even numbers from an array and saves them to a randomly named JSON file.

## Features

- Filters even numbers from any given array
- Validates input to ensure it's an array
- Only includes actual numbers in the filtering process
- Creates a randomly named JSON file with timestamp and random number
- Includes error handling for file operations
- Returns both the file path and the filtered array

## Usage

```javascript
const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers');

// Example usage
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const result = filterAndSaveEvenNumbers(numbers);

console.log(`File saved at: ${result.filePath}`);
console.log(`Found ${result.evenNumbers.length} even numbers:`, result.evenNumbers);
```

## Example

When you run the script with the example array `[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]`, it will create a file with the even numbers `[2, 4, 6, 8, 10, 12, 14]` and log the filename to the console.