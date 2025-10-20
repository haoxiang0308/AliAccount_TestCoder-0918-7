% Prolog predicate to check if a number is even
is_even(N) :-
    N mod 2 =:= 0.

% Examples of usage:
% ?- is_even(4).  % returns true
% ?- is_even(5).  % returns false
% ?- is_even(0).  % returns true
% ?- is_even(-2). % returns true
% ?- is_even(-3). % returns false