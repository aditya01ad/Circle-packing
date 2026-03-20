function visualize_packing_rect(circles, width, height)
% VISUALIZE_PACKING_RECT  Plot circles packed inside a rectangular container.
%
%   VISUALIZE_PACKING_RECT(CIRCLES, WIDTH, HEIGHT) draws the circles whose
%   parameters are given in the Nx3 matrix CIRCLES (columns: x, y, r) and
%   overlays the rectangular boundary [0, WIDTH] x [0, HEIGHT].
%
%   Example:
%       circles = pack_circles_in_rectangle(60, 0.3, 1.2, 15, 10);
%       visualize_packing_rect(circles, 15, 10);

    if nargin < 3
        height = 10;
    end
    if nargin < 2
        width = 15;
    end

    figure;
    hold on;
    axis equal;
    axis([-0.5, width+0.5, -0.5, height+0.5]);
    title(sprintf('Circle Packing in a Rectangle (%d circles)', size(circles, 1)));
    xlabel('x');
    ylabel('y');

    % Draw container boundary
    rectangle('Position', [0, 0, width, height], 'EdgeColor', 'k', 'LineWidth', 2);

    % Draw each packed circle with a random face colour
    theta  = linspace(0, 2*pi, 360);
    colors = rand(size(circles, 1), 3);
    for i = 1:size(circles, 1)
        x = circles(i, 1);
        y = circles(i, 2);
        r = circles(i, 3);
        fill(x + r*cos(theta), y + r*sin(theta), colors(i, :), ...
             'EdgeColor', 'k', 'LineWidth', 0.5);
    end

    hold off;
end
