% 定义父子关系的事实
parent(john, mary).
parent(john, tom).
parent(mary, lisa).
parent(mary, jack).
parent(tom, ann).
parent(tom, sam).
parent(lisa, kate).
parent(jack, paul).

% 定义祖父关系规则：X是Z的祖父，如果X是Y的父亲，且Y是Z的父亲，且X是男性
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系规则：X是Z的祖母，如果X是Y的母亲，且Y是Z的母亲，且X是女性
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义祖先关系规则：X是Z的祖先，如果X直接是Z的父母，或者X是Z的父母的祖先
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).

% 定义祖孙关系规则：X是Z的祖父母，如果X是Z的祖先且他们之间恰好隔一代
grandparent(X, Z) :- 
    parent(X, Y), 
    parent(Y, Z).

% 辅助事实：定义性别
male(john).
male(tom).
male(jack).
male(sam).
male(paul).

female(mary).
female(lisa).
female(ann).
female(kate).