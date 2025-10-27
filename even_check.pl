% Prolog predicate to check if a number is even
% Usage: is_even(Number) succeeds if Number is even, fails otherwise

is_even(Number) :-
    Number mod 2 =:= 0.

% Example usage:
% ?- is_even(4).  % succeeds
% ?- is_even(5).  % fails
% ?- is_even(0).  % succeeds
% ?- is_even(-2). % succeeds
% ?- is_even(-3). % fails