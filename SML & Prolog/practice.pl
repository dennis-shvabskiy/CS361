% Practice examples for SWI-Prolog.
% Load this file with: ?- [practice].

% Facts: simple relationships
likes(john, mary).
likes(mary, sue).
likes(mary, tom).
likes(sue, pizza).

parent(alex, blair).
parent(blair, casey).
parent(alex, dana).

% Rules: relationships derived from facts
grandparent(Grandparent, Grandchild) :-
    parent(Grandparent, Parent),
    parent(Parent, Grandchild).

% A person is a friend candidate if they like the same thing.
shares_a_like(Person1, Person2) :-
    likes(Person1, Thing),
    likes(Person2, Thing),
    Person1 \= Person2.

% Recursive rule: reachability in a small directed graph
edge(a, b).
edge(b, c).
edge(c, d).
edge(a, e).

path(Start, Finish) :- edge(Start, Finish).
path(Start, Finish) :-
    edge(Start, Next),
    path(Next, Finish).

% List examples
member_of(X, [X|_]).
member_of(X, [_|Tail]) :- member_of(X, Tail).

list_length([], 0).
list_length([_|Tail], Length) :-
    list_length(Tail, TailLength),
    Length is TailLength + 1.

% Arithmetic example: sum integers from 1 through N.
sum_to(0, 0).
sum_to(N, Sum) :-
    N > 0,
    Previous is N - 1,
    sum_to(Previous, PreviousSum),
    Sum is PreviousSum + N.

% Examples added from Slides.pl

% A relation with two possible cases, like f/2 in the slides.
slide_f(0, 1).
slide_f(X, 5) :- X > 0.

% Arithmetic is evaluated with is/2.
double_value(X, Y) :- Y is 2 * X.

% Two people can talk if they speak a language in common.
speaks(allen, russian).
speaks(bob, english).
speaks(mary, russian).
speaks(mary, english).

talks_with(Person1, Person2) :-
    speaks(Person1, Language),
    speaks(Person2, Language),
    Person1 \= Person2.

% Factorial and Fibonacci, using recursive arithmetic rules.
slide_factorial(0, 1).
slide_factorial(N, Result) :-
    N > 0,
    Previous is N - 1,
    slide_factorial(Previous, PreviousResult),
    Result is N * PreviousResult.

slide_fib(0, 1).
slide_fib(1, 1).
slide_fib(N, Result) :-
    N > 1,
    N1 is N - 1,
    N2 is N - 2,
    slide_fib(N1, Result1),
    slide_fib(N2, Result2),
    Result is Result1 + Result2.

% List membership and append (the slides' append1 example is incomplete;
% this version includes both the empty-list base case and recursive case).
slide_member(X, [X|_]).
slide_member(X, [_|Tail]) :- slide_member(X, Tail).

slide_append([], Ys, Ys).
slide_append([Head|Tail], Ys, [Head|Result]) :-
    slide_append(Tail, Ys, Result).
