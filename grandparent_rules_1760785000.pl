% 定义性别
male(john).
male(bob).
male(tom).
male(sam).
male(mike).

female(mary).
female(lisa).
female(ann).
female(kate).

% 定义父子关系的基本事实
parent(john, mary).
parent(john, bob).
parent(mary, lisa).
parent(mary, tom).
parent(bob, ann).
parent(bob, sam).
parent(lisa, kate).
parent(tom, mike).

% 祖父关系：如果X是Y的父亲，Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 祖母关系：如果X是Y的母亲，Y是Z的父亲，则X是Z的祖母
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 祖孙关系：如果X是Z的祖父或祖母，则X和Z有祖孙关系
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 孙子关系：如果X是Y的祖父或祖母，且Y是男性，则Y是X的孙子
grandson(Y, X) :-
    grandparent(X, Y),
    male(Y).

% 孙女关系：如果X是Y的祖父或祖母，且Y是女性，则Y是X的孙女
granddaughter(Y, X) :-
    grandparent(X, Y),
    female(Y).