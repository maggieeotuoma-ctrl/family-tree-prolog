% Family Tree Program in Prolog
% Basic facts: parent, male, female

parent(robert, john).
parent(linda, john).
parent(robert, lisa).
parent(linda, lisa).

parent(john, mary).
parent(susan, mary).
parent(john, tom).
parent(susan, tom).

parent(lisa, anna).
parent(michael, anna).
parent(lisa, peter).
parent(michael, peter).

parent(mary, kevin).
parent(david, kevin).
parent(anna, sophie).
parent(mark, sophie).

male(robert).
male(john).
male(tom).
male(michael).
male(peter).
male(david).
male(mark).
male(kevin).

female(linda).
female(lisa).
female(susan).
female(mary).
female(anna).
female(sophie).

% Derived relationships
child(X, Y) :- parent(Y, X).

grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    sibling(P1, P2),
    X \= Y.

% Recursive relationships
ancestor(X, Y) :-
    parent(X, Y).
ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).

descendant(X, Y) :-
    parent(Y, X).
descendant(X, Y) :-
    parent(Z, X),
    descendant(Z, Y).
