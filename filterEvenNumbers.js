// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('Input must be an array');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number' || !Number.isInteger(num)) {
            throw new Error('Array must contain only integers');
        }
        return num % 2 === 0;
    });
}

// Function to generate a random filename
function generateRandomFilename(extension = '.txt') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + extension;
}

// Function to save even numbers to a randomly named file
function saveEvenNumbersToFile(inputArray) {
    const evenNumbers = filterEvenNumbers(inputArray);
    const randomFilename = generateRandomFilename('.js');
    
    // Convert the array to a string for saving
    const content = `// Filtered even numbers\nconst evenNumbers = [${evenNumbers.join(', ')}];\n\nmodule.exports = evenNumbers;`;
    
    // Using Node.js fs module to write the file
    const fs = require('fs');
    fs.writeFileSync(randomFilename, content);
    
    console.log(`Even numbers saved to ${randomFilename}`);
    return randomFilename;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
console.log('Original array:', numbers);
console.log('Even numbers:', filterEvenNumbers(numbers));

// Save even numbers to a random file
saveEvenNumbersToFile(numbers);