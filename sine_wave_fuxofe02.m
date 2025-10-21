% MATLAB script to plot a sine wave
% Generated with a random filename

% Define the x-axis values
x = linspace(0, 4*pi, 1000);

% Calculate the sine values
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);

% Add labels and title
xlabel('x (radians)');
ylabel('sin(x)');
title('Sine Wave Plot');

% Add grid for better visualization
grid on;

% Set axis limits for better view
xlim([0, 4*pi]);

% Optional: Add some styling
set(gca, 'FontSize', 12);