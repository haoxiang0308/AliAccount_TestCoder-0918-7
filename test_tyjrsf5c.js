const { expect } = require('chai');
const { add, subtract, multiply, divide } = require('./mathOperations');

describe('Math Operations', function() {
  describe('Add function', function() {
    it('should add two positive numbers correctly', function() {
      const result = add(2, 3);
      expect(result).to.equal(5);
    });

    it('should add negative numbers correctly', function() {
      const result = add(-2, -3);
      expect(result).to.equal(-5);
    });

    it('should add positive and negative numbers correctly', function() {
      const result = add(5, -3);
      expect(result).to.equal(2);
    });
  });

  describe('Subtract function', function() {
    it('should subtract two numbers correctly', function() {
      const result = subtract(5, 3);
      expect(result).to.equal(2);
    });

    it('should subtract with negative result', function() {
      const result = subtract(3, 5);
      expect(result).to.equal(-2);
    });
  });

  describe('Multiply function', function() {
    it('should multiply two positive numbers correctly', function() {
      const result = multiply(3, 4);
      expect(result).to.equal(12);
    });

    it('should multiply with zero correctly', function() {
      const result = multiply(5, 0);
      expect(result).to.equal(0);
    });

    it('should multiply negative numbers correctly', function() {
      const result = multiply(-3, 4);
      expect(result).to.equal(-12);
    });
  });

  describe('Divide function', function() {
    it('should divide two numbers correctly', function() {
      const result = divide(10, 2);
      expect(result).to.equal(5);
    });

    it('should throw an error when dividing by zero', function() {
      expect(() => divide(10, 0)).to.throw('Division by zero is not allowed');
    });
  });
});