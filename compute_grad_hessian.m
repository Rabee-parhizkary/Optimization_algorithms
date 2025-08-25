function [grad_phi, hessian_phi] = compute_grad_hessian(points)
    % Define a scalar function phi that computes a scalar from a set of points
    phi = @(pts) compute_phi(pts);  % Assume compute_phi is a function that takes a set of points and returns a scalar
    
    n = size(points, 1);  % Number of points (rows of 'points')
    grad_phi = zeros(n, 2);  % Initialize gradient (n rows for n points, 2 columns for x and y)
    hessian_phi = zeros(2 * n, 2 * n);  % Initialize Hessian (2n x 2n matrix)
    epsilon = 1e-6;  % Small perturbation for numerical differentiation
    
    % Compute the gradient using numerical differentiation
    for i = 1:n
        % Perturb the x-coordinate of the i-th point
        points_perturbed = points;
        points_perturbed(i, 1) = points_perturbed(i, 1) + epsilon;
        
        % Calculate the partial derivative with respect to x_i
        grad_phi(i, 1) = (phi(points_perturbed) - phi(points)) / epsilon;
        
        % Perturb the y-coordinate of the i-th point
        points_perturbed = points;
        points_perturbed(i, 2) = points_perturbed(i, 2) + epsilon;
        
        % Calculate the partial derivative with respect to y_i
        grad_phi(i, 2) = (phi(points_perturbed) - phi(points)) / epsilon;
    end
    
    % Compute the Hessian using numerical differentiation (second-order derivatives)
    for i = 1:n
        for j = 1:n
            % Perturb both x-coordinates (i-th and j-th point)
            points_perturbed = points;
            points_perturbed(i, 1) = points_perturbed(i, 1) + epsilon;
            points_perturbed(j, 1) = points_perturbed(j, 1) + epsilon;
            hessian_phi(i, j) = (phi(points_perturbed) - phi(points) - (grad_phi(i, 1) * epsilon) - (grad_phi(j, 1) * epsilon)) / (epsilon^2);

            % Perturb both y-coordinates (i-th and j-th point)
            points_perturbed = points;
            points_perturbed(i, 2) = points_perturbed(i, 2) + epsilon;
            points_perturbed(j, 2) = points_perturbed(j, 2) + epsilon;
            hessian_phi(n + i, n + j) = (phi(points_perturbed) - phi(points) - (grad_phi(i, 2) * epsilon) - (grad_phi(j, 2) * epsilon)) / (epsilon^2);

            % Mixed partial derivatives (x_i, y_j) and (y_i, x_j)
            if i ~= j
                points_perturbed = points;
                points_perturbed(i, 1) = points_perturbed(i, 1) + epsilon;
                points_perturbed(j, 2) = points_perturbed(j, 2) + epsilon;
                hessian_phi(i, n + j) = (phi(points_perturbed) - phi(points) - (grad_phi(i, 1) * epsilon) - (grad_phi(j, 2) * epsilon)) / (epsilon^2);

                points_perturbed = points;
                points_perturbed(i, 2) = points_perturbed(i, 2) + epsilon;
                points_perturbed(j, 1) = points_perturbed(j, 1) + epsilon;
                hessian_phi(n + i, j) = (phi(points_perturbed) - phi(points) - (grad_phi(i, 2) * epsilon) - (grad_phi(j, 1) * epsilon)) / (epsilon^2);
            end
        end
    end
end
