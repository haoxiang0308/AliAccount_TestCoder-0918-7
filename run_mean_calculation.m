% Script to calculate mean and save to a file with random name
inputData = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];  % Example input array

% Calculate the mean using our function
meanValue = calculateMean(inputData);

% Generate a random filename
randomName = ['result_' num2str(randi(9999)) '.mat'];

% Save the mean value to the file
save(randomName, 'meanValue');

fprintf('Mean value (%.2f) saved to file: %s\n', meanValue, randomName);