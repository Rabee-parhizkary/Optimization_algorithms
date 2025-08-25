% Set the number of points (n) and dimensions (m)
X_init = randn(10, 2);  % Initial points (10 points in 2D)
max_iter = 1000;        % Maximum iterations
tol = 1e-6;             % Convergence tolerance
alpha_init = 0.001;         % Initial step size
c1 = 1e-4;              % Armijo constant
c2 = 0.9;               % Curvature constant

% Run steepest descent with Wolfe conditions
[X_opt, iter] = steepest_descent(X_init, max_iter, tol, alpha_init);
% Display the optimized X
figure;
plot(X_opt(:,1), X_opt(:,2), 'bo-');
title('Optimized Layout for the Petersen Graph');
xlabel('X');
ylabel('Y');
grid on;