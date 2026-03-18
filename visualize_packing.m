function visualize_packing(circles, container_radius)
% VISUALIZE_PACKING  Plot circles packed inside a circular container.
%
%   VISUALIZE_PACKING(CIRCLES, CONTAINER_RADIUS) draws the circles whose
%   parameters are given in the Nx3 matrix CIRCLES (columns: x, y, r) and
%   overlays the circular boundary of radius CONTAINER_RADIUS.
%
%   Example:
%       circles = circle_packing(50, 0.5, 1.5, 10);
%       visualize_packing(circles, 10);

    if nargin < 2
        container_radius = 10;
    end

    figure;
    hold on;
    axis equal;
    axis([-container_radius*1.1, container_radius*1.1, ...
          -container_radius*1.1, container_radius*1.1]);
    title(sprintf('Circle Packing in a Circle (%d circles)', size(circles, 1)));
    xlabel('x');
    ylabel('y');

    % Draw container boundary
    theta = linspace(0, 2*pi, 360);
    plot(container_radius * cos(theta), container_radius * sin(theta), ...
         'k-', 'LineWidth', 2);

    % Draw each packed circle with a random face colour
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
