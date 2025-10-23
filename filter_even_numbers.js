// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('Input must be an array');
    }
    
    return arr.filter(num => {
        // Check if the element is a number and is even
        return typeof num === 'number' && Number.isInteger(num) && num % 2 === 0;
    });
}

// Function to save data to a randomly named file
function saveToFile(data) {
    const fs = require('fs');
    const path = require('path');
    
    // Generate a random filename
    const randomFileName = `output_${Math.floor(Math.random() * 1000000)}.json`;
    const filePath = path.join(__dirname, randomFileName);
    
    // Write the data to the file
    fs.writeFileSync(filePath, JSON.stringify(data, null, 2));
    
    console.log(`Data saved to: ${filePath}`);
    return filePath;
}

// Example usage
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const evenNumbers = filterEvenNumbers(numbers);

console.log('Original array:', numbers);
console.log('Even numbers:', evenNumbers);

// Save the filtered array to a randomly named file
saveToFile(evenNumbers);

module.exports = { filterEvenNumbers, saveToFile };