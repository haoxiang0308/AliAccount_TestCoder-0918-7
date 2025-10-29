% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖父关系规则：X是Z的祖父，如果X是Y的父亲，且Y是Z的父亲
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系规则：X是Z的祖母，如果X是Y的母亲，且Y是Z的父亲或母亲
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义祖孙关系规则（不区分性别）：X是Z的祖父母，如果X是Y的父母，且Y是Z的父母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义男性和女性的基本事实（用于示例）
male(tom).
male(bob).
male(jim).
male(pat).

female(ann).
female(liz).

% 辅助规则：判断是否为祖先关系
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).

% 辅助规则：判断是否为孙子关系
grandchild(Z, X) :- grandparent(X, Z).