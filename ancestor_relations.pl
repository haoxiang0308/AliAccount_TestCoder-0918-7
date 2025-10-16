% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(mary, tom).
parent(jane, bob).
parent(jack, jane).

% 定义祖父关系：如果X是Y的父亲，Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系：如果X是Y的母亲，Y是Z的父亲或母亲，则X是Z的祖母
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义祖先关系（更通用的祖孙关系）：直接父母关系
ancestor(X, Z) :- parent(X, Z).

% 定义祖先关系（更通用的祖孙关系）：递归定义，如果X是Y的祖先，Y是Z的父母，则X是Z的祖先
ancestor(X, Z) :- ancestor(X, Y), parent(Y, Z).

% 定义性别事实（用于区分祖父和祖母）
male(tom).
male(bob).
male(jack).
female(mary).
female(liz).
female(jane).