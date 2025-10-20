const assert = require('assert');
const add = require('./add');

describe('Add Function', function() {
    describe('#add()', function() {
        it('should return the sum of two positive numbers', function() {
            assert.strictEqual(add(2, 3), 5);
        });

        it('should return the sum of two negative numbers', function() {
            assert.strictEqual(add(-2, -3), -5);
        });

        it('should return the sum of a positive and negative number', function() {
            assert.strictEqual(add(5, -3), 2);
        });

        it('should return zero when adding zero to zero', function() {
            assert.strictEqual(add(0, 0), 0);
        });

        it('should handle decimal numbers correctly', function() {
            assert.strictEqual(add(1.5, 2.5), 4);
        });
    });
});