
% define the range of complex plane variable theta
theta = linspace(0, 2*pi, 50);

hold on;
axis equal;
xlabel('Re(z)'); 
ylabel('Im(z)');
title('Circles in Complex Plane');

% center and radius of circle 
z_center = 0 + 0i;
z_radius = 10;

%plot
z = z_center + z_radius * exp(1i * theta);
plot(real(z), imag(z));
