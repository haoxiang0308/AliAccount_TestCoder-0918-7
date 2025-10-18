% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(pam, bob).
parent(pam, liz).
parent(liz, pat).
parent(pat, ann).
parent(pat, jim).

% 定义祖父关系规则
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父母关系规则（祖父或祖母）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义性别基本事实
male(tom).
male(bob).
male(jim).
female(pam).
female(liz).
female(pat).
female(ann).