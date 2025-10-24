function result = mean_func_1761283002_207(data)
% This function calculates the mean of input data
    if isempty(data)
        error('Input data cannot be empty');
    end
    result = sum(data(:))/numel(data);
end
