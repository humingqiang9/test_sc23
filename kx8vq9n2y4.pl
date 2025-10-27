% Family facts in Prolog
% Parents (Parent, Child)
parent(alex, bob).
parent(alex, carol).
parent(betty, bob).
parent(betty, carol).
parent(david, eve).
parent(david, frank).
parent(eve, grace).
parent(frank, grace).

% Gender facts
male(alex).
male(bob).
male(david).
male(frank).
female(betty).
female(carol).
female(eve).
female(grace).

% Derived relationships
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
grandparent(Grandparent, Grandchild) :- parent(Grandparent, X), parent(X, Grandchild).
grandfather(Grandfather, Grandchild) :- grandparent(Grandfather, Grandchild), male(Grandfather).
grandmother(Grandmother, Grandchild) :- grandparent(Grandmother, Grandchild), female(Grandmother).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).