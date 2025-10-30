function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 
% 输入:
%   A - 系数矩阵 (n x n)
%   b - 常数向量 (n x 1)
%
% 输出:
%   solution - 方程组的解向量 (如果存在唯一解)
%
% 示例:
%   A = [2, 1; 1, -1];
%   b = [3; 0];
%   x = solve_linear_system(A, b);
%   % 结果: x = [1; 1]

    % 检查输入矩阵的维度是否匹配
    [m, n] = size(A);
    if m ~= n
        error('系数矩阵A必须是方阵');
    end
    
    if length(b) ~= m
        error('常数向量b的长度必须与矩阵A的行数相同');
    end
    
    % 检查矩阵是否为奇异矩阵（行列式接近0）
    detA = det(A);
    if abs(detA) < eps
        warning('矩阵A接近奇异，解可能不存在或不唯一');
        % 尝试使用伪逆求解
        solution = pinv(A) * b;
    else
        % 使用左除运算符求解（MATLAB推荐方法）
        solution = A \ b;
    end
    
    % 验证解的正确性
    residual = A * solution - b;
    if norm(residual) > 1e-10
        warning('解的精度可能较低，残差为: %e', norm(residual));
    end
end