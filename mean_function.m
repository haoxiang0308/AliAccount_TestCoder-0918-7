function result = calculateMean(inputArray)
% This function calculates the mean of an input array
% Input: inputArray - numeric array
% Output: result - mean value of the array

    if isempty(inputArray)
        error('Input array cannot be empty');
    end
    
    result = sum(inputArray(:)) / numel(inputArray);
end