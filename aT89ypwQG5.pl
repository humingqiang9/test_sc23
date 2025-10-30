% Prolog predicate to check if a number is even
is_even(N) :-
    integer(N),           % Ensure N is an integer
    N mod 2 =:= 0.        % Check if N is divisible by 2

% Alternative implementation that also works with negative numbers
is_even_alt(N) :-
    integer(N),           % Ensure N is an integer
    0 is N mod 2.         % Check if remainder of N divided by 2 is 0