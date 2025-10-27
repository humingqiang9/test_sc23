// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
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

// Function to save filtered even numbers to a randomly named file
function filterAndSaveEvenNumbers(inputArray, outputDir = '/workspace') {
    const evenNumbers = filterEvenNumbers(inputArray);
    const randomFilename = generateRandomFilename('.json');
    const filePath = `${outputDir}/${randomFilename}`;
    
    // Convert to JSON string to save
    const dataToSave = JSON.stringify(evenNumbers, null, 2);
    
    // Using Node.js fs module to write the file
    const fs = require('fs');
    fs.writeFileSync(filePath, dataToSave);
    
    console.log(`Even numbers filtered and saved to: ${filePath}`);
    console.log('Filtered even numbers:', evenNumbers);
    
    return filePath;
}

// Example usage
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
filterAndSaveEvenNumbers(numbers);

// Export the main function for use in other modules
module.exports = { filterEvenNumbers, filterAndSaveEvenNumbers };