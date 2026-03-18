clear all;
a = 50; b = 50;
% take hexagonal latice in complex plain
% Define the circles in the complex plane (z = center + radius*exp(i*theta))
theta = linspace(0, 2*pi, 50);
    r=1;

% Centers in the Complex Plane
Z = [];
for n = -a:a
    for m = -b:b
        zi = 2*n + 2 * exp(2*pi*i/3)*m;
        Z = [Z,zi];
    end
end


% Store all circles in a struct array for easy iteration
% We start with the base 4 circles
circles = struct('center', {}, 'radius', {}, 'color', {});
    
for i = 1:numel(Z)
    z = Z(i);
    circles(i) = struct('center', z, 'radius', 1, 'color', [0 0 1]); 
end

figure;
hold on;
axis equal;
xlabel('Re(z)'); 
ylabel('Im(z)');
title('Circles in Complex Plane');

for k = 1:numel(circles)
    z = circles(k).center + r * exp(1i * theta);
    plot(real(z), imag(z), 'LineWidth', 1.3, 'Color', circles(k).color);
end
