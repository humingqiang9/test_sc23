% Prolog规则判断祖孙关系

% 定义父子关系的基本事实示例
parent(abraham, isaac).
parent(isaac, jacob).
parent(jacob, joseph).
parent(jacob, judah).
parent(judah, perez).
parent(judah, zerah).
parent(isaac, esau).
parent(adam, cain).
parent(cain, enoch).
parent(enoch, irad).

% 祖父关系规则：如果X是Y的父亲，且Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 祖母关系规则：如果X是Y的母亲，且Y是Z的母亲，则X是Z的祖母
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 祖父母关系规则：如果X是Y的父母，且Y是Z的父母，则X是Z的祖父母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义男性
male(abraham).
male(isaac).
male(jacob).
male(joseph).
male(judah).
male(esau).
male(adam).
male(cain).
male(enoch).
male(irad).

% 定义女性
female(eve).
female(sarah).
female(rebekah).
female(leah).
female(tamar).