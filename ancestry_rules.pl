% 定义父子关系的基本事实
parent(john, mary).
parent(john, tom).
parent(mary, lisa).
parent(mary, david).
parent(tom, sarah).
parent(lisa, ann).
parent(david, bob).

% 定义祖孙关系规则
% 如果X是Y的父(母)，且Y是Z的父(母)，则X是Z的祖父母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖父关系规则（如果需要区分性别）
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系规则（如果需要区分性别）
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义基本的男性和女性事实（如果需要性别区分）
male(john).
male(tom).
male(david).
male(bob).

female(mary).
female(lisa).
female(sarah).
female(ann).