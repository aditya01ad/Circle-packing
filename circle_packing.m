function circles = circle_packing(num_circles, r_min, r_max, container_radius)
% CIRCLE_PACKING  Pack circles of varying radii inside a circular container
%   using a random sequential addition (RSA) approach.
%
%   CIRCLES = CIRCLE_PACKING(NUM_CIRCLES, R_MIN, R_MAX, CONTAINER_RADIUS)
%   attempts to place NUM_CIRCLES non-overlapping circles with radii drawn
%   uniformly at random from [R_MIN, R_MAX] inside a circle of radius
%   CONTAINER_RADIUS centred at the origin.
%
%   Returns an Nx3 matrix where each row is [x, y, r] for the placed circle.
%
%   Example:
%       circles = circle_packing(50, 0.5, 1.5, 10);
%       visualize_packing(circles, 10);

    if nargin < 4
        container_radius = 10;
    end
    if nargin < 3
        r_max = 1.5;
    end
    if nargin < 2
        r_min = 0.5;
    end
    if nargin < 1
        num_circles = 50;
    end

    max_attempts = num_circles * 100;
    circles = zeros(num_circles, 3);  % [x, y, r]
    placed = 0;

    for attempt = 1:max_attempts
        if placed == num_circles
            break;
        end

        % Sample a random radius
        r = r_min + (r_max - r_min) * rand();

        % Sample a random position inside the container (rejection sampling)
        angle = 2 * pi * rand();
        rho   = (container_radius - r) * sqrt(rand());
        x     = rho * cos(angle);
        y     = rho * sin(angle);

        % Check that the candidate circle fits inside the container
        if sqrt(x^2 + y^2) + r > container_radius
            continue;
        end

        % Check for overlaps with already-placed circles
        overlaps = false;
        for i = 1:placed
            dx = x - circles(i, 1);
            dy = y - circles(i, 2);
            dist = sqrt(dx^2 + dy^2);
            if dist < r + circles(i, 3)
                overlaps = true;
                break;
            end
        end

        if ~overlaps
            placed = placed + 1;
            circles(placed, :) = [x, y, r];
        end
    end

    % Trim to the number of successfully placed circles
    circles = circles(1:placed, :);

    fprintf('Placed %d of %d requested circles.\n', placed, num_circles);
end
