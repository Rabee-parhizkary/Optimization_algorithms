function [X_opt, iter] = steepest_descent_wolfe(X_init, max_iter, tol, alpha_init, c1, c2)
    % Initialize variables
    X = X_init;  % Initial guess
    iter = 0;    % Iteration counter
    grad_norm = inf;  % Initial gradient norm

    % Steepest descent loop
    while grad_norm >= tol && iter < max_iter
        % Compute the gradient and energy
        grad = compute_grad_hessian(X);  % Gradient of phi(X)
        phi = compute_phi(X);        % Current energy
        d = -grad;                   % Descent direction

        % Ensure d is properly shaped
        d = reshape(d, size(X));

        % Perform line search to find alpha satisfying Wolfe conditions
        alpha = wolfe_line_search(X, d, grad, phi, alpha_init, c1, c2);

        % Update X
        X = X + alpha * d;

        % Update gradient norm
        grad_norm = norm(grad, 'fro');
        iter = iter + 1;
    end

    % Return optimized X and iteration count
    X_opt = X;
end
