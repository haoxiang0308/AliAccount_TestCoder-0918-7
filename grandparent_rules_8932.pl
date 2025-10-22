% Prolog rules for grandparent-grandchild relationships

% Define parent-child relationships (example facts)
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Grandparent rule: X is a grandparent of Z if X is a parent of Y and Y is a parent of Z
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% Additional helper rules
% To find all grandparents of a person
grandparents_of(Person, Grandparents) :-
    findall(GP, grandparent(GP, Person), Grandparents).

% To find all grandchildren of a person
grandchildren_of(Person, Grandchildren) :-
    findall(GC, grandparent(Person, GC), Grandchildren).