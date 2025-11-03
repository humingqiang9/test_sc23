const { addNumbers } = require('./utils');
const { expect } = require('chai');

describe('addNumbers function', function() {
    it('should add two positive numbers correctly', function() {
        const result = addNumbers(2, 3);
        expect(result).to.equal(5);
    });

    it('should add two negative numbers correctly', function() {
        const result = addNumbers(-2, -3);
        expect(result).to.equal(-5);
    });

    it('should add a positive and negative number correctly', function() {
        const result = addNumbers(5, -3);
        expect(result).to.equal(2);
    });

    it('should add zero correctly', function() {
        const result = addNumbers(0, 5);
        expect(result).to.equal(5);
    });

    it('should throw an error when first argument is not a number', function() {
        expect(() => addNumbers('not a number', 5)).to.throw('Both arguments must be numbers');
    });

    it('should throw an error when second argument is not a number', function() {
        expect(() => addNumbers(5, null)).to.throw('Both arguments must be numbers');
    });
});