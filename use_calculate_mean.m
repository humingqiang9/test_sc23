% Script to demonstrate the calculate_mean function and save it with a random filename

% Create sample data
data = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

% Calculate the mean using our function
mean_value = calculate_mean(data);

% Display the result
fprintf('The mean of the data is: %.2f\n', mean_value);

% Generate a random filename
random_name = ['mean_func_' num2str(randi(999999)) '.m'];

% Save the function to the file with the random name
% Since we already have the function in calculate_mean.m, we'll copy it to the new name
!cp calculate_mean.m $random_name

fprintf('Function saved to file: %s\n', random_name);