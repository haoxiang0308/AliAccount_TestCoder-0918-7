function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
%
% 输入:
%   A - 系数矩阵 (n x n)
%   b - 常数向量 (n x 1)
%
% 输出:
%   x - 解向量 (n x 1)，如果方程组无解或有无穷多解则返回空矩阵

    % 检查输入矩阵的维度
    [rows_A, cols_A] = size(A);
    if isvector(b)
        b = b(:);  % 确保b是列向量
    else
        error('b必须是向量');
    end
    
    if rows_A ~= length(b)
        error('矩阵A的行数必须与向量b的长度相同');
    end
    
    if rows_A ~= cols_A
        error('矩阵A必须是方阵');
    end
    
    % 检查矩阵是否奇异（行列式接近0）
    det_A = det(A);
    if abs(det_A) < 1e-12
        % 检查增广矩阵的秩来判断是否有解
        Ab = [A, b];
        rank_A = rank(A);
        rank_Ab = rank(Ab);
        
        if rank_A == rank_Ab
            warning('矩阵奇异，但方程组有解（无穷多解）');
            % 使用最小二乘解
            x = A \ b;
        else
            warning('矩阵奇异且方程组无解');
            x = [];
        end
    else
        % 使用左除运算符求解（最稳定的方法）
        x = A \ b;
    end
end

% 示例用法
function demo()
    fprintf('线性方程组求解示例:\n');
    
    % 示例1: 3x + 2y - z = 6
    %       -x + 4y + 2z = 8
    %        2x - y + 5z = 10
    A1 = [3, 2, -1;
          -1, 4, 2;
          2, -1, 5];
    b1 = [6; 8; 10];
    
    fprintf('示例1:\n');
    fprintf('系数矩阵A:\n');
    disp(A1);
    fprintf('常数向量b:\n');
    disp(b1);
    
    x1 = solve_linear_system(A1, b1);
    fprintf('解向量x:\n');
    disp(x1);
    
    % 验证解
    fprintf('验证 Ax = b:\n');
    disp(A1 * x1);
    fprintf('实际b:\n');
    disp(b1);
    fprintf('误差: %e\n\n', norm(A1 * x1 - b1));
    
    % 示例2: 奇异矩阵（无解情况）
    fprintf('示例2 - 奇异矩阵:\n');
    A2 = [1, 2; 2, 4];  % 行列式为0
    b2 = [3; 5];  % 这将导致无解情况
    
    fprintf('系数矩阵A:\n');
    disp(A2);
    fprintf('常数向量b:\n');
    disp(b2);
    
    x2 = solve_linear_system(A2, b2);
    if isempty(x2)
        fprintf('方程组无解\n\n');
    else
        fprintf('解向量x:\n');
        disp(x2);
        fprintf('误差: %e\n\n', norm(A2 * x2 - b2));
    end
end