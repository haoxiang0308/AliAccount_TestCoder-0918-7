-module(power).
-export([pow/2]).

% Base case: any number to the power of 0 is 1
pow(_, 0) -> 1;
% Base case: any number to the power of 1 is itself
pow(Base, 1) -> Base;
% Recursive case: Base^Exp = Base * Base^(Exp-1)
pow(Base, Exp) when Exp > 1 -> Base * pow(Base, Exp-1);
% Handle negative exponents: Base^(-Exp) = 1 / Base^Exp
pow(Base, Exp) when Exp < 0 -> 1 / pow(Base, -Exp).