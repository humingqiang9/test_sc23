function result = compute_mean(input_array)
    % Функция для вычисления среднего значения
    % input_array: входной массив чисел
    % result: среднее значение элементов массива
    
    if isempty(input_array)
        result = NaN; % Возвращаем NaN, если массив пуст
    else
        result = sum(input_array) / length(input_array);
    end
end