% Prolog predicate to check if a number is even
% Usage: is_even(Number) succeeds if Number is even, fails otherwise

is_even(Number) :-
    Number mod 2 =:= 0.

% Alternative implementation using recursion for non-negative integers
% is_even(0).
% is_even(N) :-
%     N > 0,
%     N1 is N - 2,
%     is_even(N1).