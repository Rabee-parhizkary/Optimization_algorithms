function alpha = backtrack(x, g, p)
    % Backtracking line search to find the step size alpha
    alpha = 1;
    rho = 0.9;
    c = 0.01;
    while (F(x + alpha * p) > F(x) + c * alpha * sum(g .* p))
        alpha = alpha * rho;
    end
end
