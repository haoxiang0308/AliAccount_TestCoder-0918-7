% 定义父子关系的基本事实
parent(john, mary).
parent(john, tom).
parent(mary, lisa).
parent(mary, paul).
parent(tom, ann).
parent(paul, sam).
parent(ann, ben).

% 定义祖父关系：X是Y的祖父，如果X是Z的父亲，且Z是Y的父亲
grandfather(X, Y) :-
    parent(X, Z),
    parent(Z, Y),
    male(X).

% 定义祖母关系：X是Y的祖母，如果X是Z的母亲，且Z是Y的父亲或母亲
grandmother(X, Y) :-
    parent(X, Z),
    parent(Z, Y),
    female(X).

% 定义祖父母关系（不区分性别）：X是Y的祖父母，如果X是Z的父母，且Z是Y的父母
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% 定义孙子/孙女关系：X是Y的孙子/孙女，如果Y是X的祖父母
grandchild(X, Y) :-
    grandparent(Y, X).

% 定义男性
male(john).
male(tom).
male(paul).
male(sam).
male(ben).

% 定义女性
female(mary).
female(lisa).
female(ann).

% 定义祖先关系（更通用）：X是Y的祖先，如果X是Y的直接父母或间接祖先
ancestor(X, Y) :-
    parent(X, Y).

ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).

% 定义后代关系：X是Y的后代，如果Y是X的祖先
descendant(X, Y) :-
    ancestor(Y, X).