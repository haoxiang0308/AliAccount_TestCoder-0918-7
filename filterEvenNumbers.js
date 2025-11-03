// Function to filter even numbers from an array and save to a randomly named file
const fs = require('fs');
const path = require('path');

/**
 * Filters even numbers from an input array and saves them to a randomly named JSON file.
 * @param {number[]} inputArray - The array of numbers to filter
 * @returns {Object} An object containing the file path and the filtered even numbers
 */
function filterAndSaveEvenNumbers(inputArray) {
    // Validate input
    if (!Array.isArray(inputArray)) {
        throw new Error('Input must be an array');
    }
    
    // Filter even numbers from the input array
    const evenNumbers = inputArray.filter(num => {
        // Ensure the element is a number before filtering
        return typeof num === 'number' && num % 2 === 0;
    });
    
    // Generate a random filename
    const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 1000000)}.json`;
    const filePath = path.join(__dirname, randomFileName);
    
    // Save the even numbers to the file
    try {
        fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
        console.log(`Filtered ${evenNumbers.length} even numbers and saved to ${randomFileName}`);
        return { filePath, evenNumbers };
    } catch (error) {
        console.error('Error writing to file:', error);
        throw error;
    }
}

// Example usage
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
filterAndSaveEvenNumbers(testArray);

module.exports = { filterAndSaveEvenNumbers };