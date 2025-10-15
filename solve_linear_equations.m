function x = solve_linear_equations(A, b)
% SOLVE_LINEAR_EQUATIONS Solves the linear system Ax = b
% Inputs:
%   A - coefficient matrix (n x n)
%   b - constant vector (n x 1)
% Output:
%   x - solution vector (n x 1)
%
% Example:
%   A = [3, 2; 1, 4];
%   b = [7; 8];
%   x = solve_linear_equations(A, b);
%   % Result: x = [1; 2] since 3*1 + 2*2 = 7 and 1*1 + 4*2 = 8

    % Check if inputs are valid
    [m, n] = size(A);
    if m ~= n
        error('Matrix A must be square');
    end
    
    if length(b) ~= n
        error('Vector b must have the same number of rows as matrix A');
    end
    
    % Check if matrix is singular
    if rcond(A) < eps
        warning('Matrix is close to singular; solution may be inaccurate');
    end
    
    % Solve the linear system
    x = A \ b;
end