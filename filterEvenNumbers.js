// Function to filter even numbers from an array and save to a random named file
function filterEvenNumbers(arr) {
    // Filter even numbers from the array
    const evenNumbers = arr.filter(num => num % 2 === 0);
    
    // Generate a random filename
    const randomName = Math.random().toString(36).substring(2, 15) + Math.random().toString(36).substring(2, 15);
    const fileName = `/workspace/${randomName}.json`;
    
    // Convert the array to JSON string
    const jsonString = JSON.stringify(evenNumbers);
    
    // Write to file
    const fs = require('fs');
    fs.writeFileSync(fileName, jsonString);
    
    console.log(`Filtered even numbers: ${evenNumbers}`);
    console.log(`Saved to file: ${fileName}`);
    
    return fileName;
}

// Example usage
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
filterEvenNumbers(testArray);