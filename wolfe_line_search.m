function alpha = wolfe_line_search(X, d, grad, phi, alpha_init, c1, c2)
    % Initialize step size
    alpha = alpha_init;
    rho = 0.5;  % Backtracking factor
    max_search_iter = 50;  % Maximum number of iterations for line search

    % Ensure d has the same size as X
    if size(d) ~= size(X)
        d = reshape(d, size(X));  % Reshape d to match X
    end

    for k = 1:max_search_iter
        % Test Armijo condition
        phi_new = compute_phi(X + alpha * d);  % Energy at proposed step
        if phi_new > phi + c1 * alpha * grad(:)' * d(:)
            alpha = alpha * rho;  % Reduce step size
            continue;
        end

        % Test curvature condition
        grad_new = compute_grad_hessian(X + alpha * d);  % Gradient at proposed step
        if grad_new(:)' * d(:) < c2 * grad(:)' * d(:)
            alpha = alpha * rho;  % Reduce step size
            continue;
        end

        % If both conditions are satisfied, return alpha
        break;
    end
end
