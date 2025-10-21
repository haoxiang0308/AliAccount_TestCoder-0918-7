% MATLAB script to plot a sine wave
clear all;
close all;

% Define x values
x = linspace(0, 2*pi, 1000);

% Calculate y values (sine wave)
y = sin(x);

% Plot the sine wave
figure;
plot(x, y, 'b-', 'LineWidth', 2);
title('Sine Wave');
xlabel('x (radians)');
ylabel('sin(x)');
grid on;

% Display the plot
disp('Sine wave plot created successfully.');