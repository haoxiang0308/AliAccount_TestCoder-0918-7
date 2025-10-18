function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量
%
% 示例:
%   A = [2, 1; 1, -1];
%   b = [5; 1];
%   x = solve_linear_system(A, b);
%   % 结果: x = [2; 1]，即 x1=2, x2=1

    % 检查输入参数
    if nargin ~= 2
        error('需要两个输入参数: 系数矩阵A和常数向量b');
    end
    
    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须等于常数向量b的长度');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的行列式（对于方阵）
    if m == n
        detA = det(A);
        if abs(detA) < eps
            warning('系数矩阵接近奇异，可能无唯一解');
        end
    end
    
    % 求解线性方程组
    % 使用左除运算符，这是MATLAB中求解线性方程组的推荐方法
    x = A \ b;
    
    % 验证解的正确性
    residual = norm(A * x - b);
    if residual > 1e-10
        warning('解的精度可能不高，残差为: %e', residual);
    end
    
    fprintf('线性方程组求解完成\n');
    fprintf('系数矩阵A:\n');
    disp(A);
    fprintf('常数向量b:\n');
    disp(b);
    fprintf('解向量x:\n');
    disp(x);
    fprintf('验证 A*x - b = 0:\n');
    disp(A * x - b);
end