% Bucle MATLAB para calcular la suma de una serie
% y guardarlo en un archivo con nombre aleatorio

% Definir el número de términos de la serie
n = 100;

% Inicializar la suma
suma = 0;

% Bucle para calcular la suma de la serie 1/i^2 (por ejemplo)
for i = 1:n
    suma = suma + 1/(i^2);
end

% Mostrar el resultado
fprintf('La suma de la serie es: %f\n', suma);

% Guardar el resultado en un archivo con nombre aleatorio
nombre_archivo = ['resultado_', num2str(randi(10000)), '.mat'];
save(nombre_archivo, 'suma');
fprintf('Resultado guardado en: %s\n', nombre_archivo);