function result = compute_phi(G)
    [n, ] = size(G);
    result = 0;

    % First sum: -log(norm(xi - xj)) for i ? j
    for i = 1:n
        for j = 1:n
            if i ~= j
                result = result - log(norm(G(i,:) - G(j,:)));
            end
        end
    end

    % Second sum: ||xi - xj||^2 for i ? j
    for i = 1:n
        for j = 1:n
            if i ~= j
                result = result + norm(G(i,:) - G(j,:))^2;
            end
        end
    end

    % Third sum: ||xi||^2
    for i = 1:n
        result = result + norm(G(i,:))^2;
    end
    
    disp(['Objective function value: ', num2str(result)]);
end