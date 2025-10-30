% Bucle en MATLAB que calcula la suma de una serie
% En este ejemplo, calculamos la suma de la serie 1/n^2 para n de 1 a N

N = 1000; % Número de términos en la serie
suma = 0; % Inicializamos la suma

% Bucle para calcular la suma de la serie
for n = 1:N
    suma = suma + 1/n^2;
end

% Mostrar el resultado
fprintf('La suma de la serie es: %f\\n', suma);

% También podemos comparar con el valor teórico (para la serie 1/n^2)
% La serie converge a π^2/6
valor_teorico = pi^2 / 6;
fprintf('El valor teórico (π^2/6) es: %f\\n', valor_teorico);
fprintf('La diferencia es: %f\\n', abs(suma - valor_teorico));