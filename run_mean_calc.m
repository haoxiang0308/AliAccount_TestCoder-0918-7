% Generate a random filename
random_name = ['temp_' num2str(randi(9999)) '.m'];

% Content for the file
file_content = ['function result = my_mean_function(data)\n', ...
                '% This function calculates the mean of input data\n', ...
                '    if isempty(data)\n', ...
                '        error("Input data cannot be empty");\n', ...
                '    end\n', ...
                '    result = sum(data(:))/numel(data);\n', ...
                'end'];

% Write the content to the file with random name
fid = fopen(random_name, 'w');
fprintf(fid, '%s', file_content);
fclose(fid);

fprintf('Created file: %s\n', random_name);

% Example usage
test_data = [1, 2, 3, 4, 5];
result = my_mean_function(test_data);
fprintf('Mean of [1, 2, 3, 4, 5] is: %.2f\n', result);