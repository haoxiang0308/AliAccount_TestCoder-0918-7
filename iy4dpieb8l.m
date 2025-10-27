function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 解向量
%   info - 求解信息结构体，包含解的状态信息

    % 检查输入参数
    if nargin < 2
        error('需要提供系数矩阵A和常数向量b');
    end
    
    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须等于向量b的长度');
    end
    
    % 初始化info结构体
    info = struct();
    info.status = 'success';
    info.method = '';
    info.condition_number = 0;
    
    % 检查矩阵是否为方阵
    if m == n
        % 方阵情况
        cond_num = cond(A);
        info.condition_number = cond_num;
        
        % 检查矩阵是否接近奇异
        if cond_num > 1e12
            info.status = 'warning';
            info.message = '系数矩阵接近奇异，解可能不稳定';
        end
        
        % 使用左除求解
        x = A \ b;
        info.method = 'backslash';
    elseif m > n
        % 超定系统（方程个数多于未知数），求最小二乘解
        info.status = 'overdetermined';
        x = A \ b;  % MATLAB会自动计算最小二乘解
        info.method = 'least_squares';
    else
        % 欠定系统（方程个数少于未知数），求最小范数解
        info.status = 'underdetermined';
        x = A \ b;  % MATLAB会自动计算最小范数解
        info.method = 'minimum_norm';
    end
    
    % 验证解的准确性
    residual = norm(A * x - b);
    info.residual = residual;
    
    if residual > 1e-10
        if strcmp(info.status, 'success')
            info.status = 'warning';
        end
        info.message = sprintf('解的残差为%.2e，可能不够精确', residual);
    end
    
    fprintf('线性方程组求解完成\n');
    fprintf('使用方法: %s\n', info.method);
    fprintf('解的残差: %.2e\n', residual);
    if isfield(info, 'condition_number') && info.condition_number > 0
        fprintf('矩阵条件数: %.2e\n', info.condition_number);
    end
end