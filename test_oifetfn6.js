const { addNumbers } = require('./exampleFunction');

// Mocha test suite for the addNumbers function
describe('addNumbers function', function() {
    // Test case 1: Adding two positive numbers
    it('should return the sum of two positive numbers', function() {
        const result = addNumbers(2, 3);
        const expected = 5;
        if (result !== expected) {
            throw new Error(`Expected ${expected}, but got ${result}`);
        }
    });

    // Test case 2: Adding a positive and a negative number
    it('should return the sum when one number is negative', function() {
        const result = addNumbers(5, -3);
        const expected = 2;
        if (result !== expected) {
            throw new Error(`Expected ${expected}, but got ${result}`);
        }
    });

    // Test case 3: Adding two negative numbers
    it('should return the sum of two negative numbers', function() {
        const result = addNumbers(-4, -6);
        const expected = -10;
        if (result !== expected) {
            throw new Error(`Expected ${expected}, but got ${result}`);
        }
    });

    // Test case 4: Adding zero
    it('should handle addition with zero', function() {
        const result = addNumbers(7, 0);
        const expected = 7;
        if (result !== expected) {
            throw new Error(`Expected ${expected}, but got ${result}`);
        }
    });
});