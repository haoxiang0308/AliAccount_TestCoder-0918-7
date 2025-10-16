% Prolog predicate to check if a number is even
% Usage: is_even(Number) will succeed if Number is even, fail otherwise

is_even(Number) :-
    Number mod 2 =:= 0.