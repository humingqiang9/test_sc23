% 定义父母关系的事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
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

% 定义祖父或祖母（祖父母）关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义男性和女性的事实
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% 祖孙关系规则（不区分性别）
grandchild(X, Z) :-
    grandparent(Z, X).

% 曾祖父/曾祖母关系规则
greatgrandparent(X, Z) :-
    parent(X, Y),
    grandparent(Y, Z).

% 曾孙/曾孙女关系规则
greatgrandchild(X, Z) :-
    greatgrandparent(Z, X).