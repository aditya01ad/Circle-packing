function circles = pack_circles_in_rectangle(num_circles, r_min, r_max, width, height)
% PACK_CIRCLES_IN_RECTANGLE  Pack circles inside an axis-aligned rectangle.
%
%   CIRCLES = PACK_CIRCLES_IN_RECTANGLE(NUM_CIRCLES, R_MIN, R_MAX, WIDTH, HEIGHT)
%   places up to NUM_CIRCLES non-overlapping circles with radii in [R_MIN, R_MAX]
%   inside a rectangle [0, WIDTH] x [0, HEIGHT] using random sequential addition.
%
%   Returns an Nx3 matrix where each row is [x, y, r] for the placed circle.
%
%   Example:
%       circles = pack_circles_in_rectangle(60, 0.3, 1.2, 15, 10);
%       visualize_packing_rect(circles, 15, 10);

    if nargin < 5
        height = 10;
    end
    if nargin < 4
        width = 15;
    end
    if nargin < 3
        r_max = 1.2;
    end
    if nargin < 2
        r_min = 0.3;
    end
    if nargin < 1
        num_circles = 60;
    end

    max_attempts = num_circles * 200;
    circles = zeros(num_circles, 3);
    placed = 0;

    for attempt = 1:max_attempts
        if placed == num_circles
            break;
        end

        r = r_min + (r_max - r_min) * rand();

        % Candidate centre must keep the circle within the rectangle boundary
        x = r + (width  - 2*r) * rand();
        y = r + (height - 2*r) * rand();

        % Validity check: rectangle might be too small for this radius
        if (width - 2*r) < 0 || (height - 2*r) < 0
            continue;
        end

        % Check for overlaps
        overlaps = false;
        for i = 1:placed
            dx = x - circles(i, 1);
            dy = y - circles(i, 2);
            if sqrt(dx^2 + dy^2) < r + circles(i, 3)
                overlaps = true;
                break;
            end
        end

        if ~overlaps
            placed = placed + 1;
            circles(placed, :) = [x, y, r];
        end
    end

    circles = circles(1:placed, :);
    fprintf('Placed %d of %d requested circles.\n', placed, num_circles);
end
