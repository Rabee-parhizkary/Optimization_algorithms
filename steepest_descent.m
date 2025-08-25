function [X_opt, iter] = steepest_descent(X_init, max_iter, tol, alpha_init) 
    % Initialize variables
    X = X_init;  % Initial guess
    alpha = alpha_init;  % Constant step size
    iter = 0;  % Iteration counter
    grad_norm = inf;  % Initial gradient norm
    
    % Steepest descent algorithm
    while grad_norm >= tol && iter < max_iter
        % Compute the gradient
        [grad, ~] = compute_grad_hessian(X);  % Assume grad is a (2n x 1) vector
        
        % Compute the gradient norm
        grad_norm = norm(grad);
        
        % Update X using the constant step size
        X_new = X - alpha * grad;  % Reshape grad to match X size
        
        % Update variables
        iter = iter + 1;
        X = X_new;
    end
    
    % Return optimized X and number of iterations
    X_opt = X;
end
