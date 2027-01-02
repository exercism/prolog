# About

## Clauses and predicates

A Prolog source file is a collection of clauses, each terminated by a period. A fact is a clause with no body, such as `parent(ada, ben).` It makes a relationship true. The predicate is identified by its name and arity: `parent/2` has two arguments. Argument positions have meaning chosen by the author.

A rule has a head and a body separated by `:-`. The head describes a conclusion; the body gives conditions for it. In `grandparent(G, C) :- parent(G, P), parent(P, C).`, the comma is logical conjunction: both parent goals must succeed using compatible bindings.

## Queries and answers

At the Prolog prompt, enter a goal followed by a period. A query containing variables asks Prolog to find bindings that make the goal true. Variable names begin with uppercase letters or `_`; atoms such as `ada` begin with lowercase letters. Variables are local to a clause or query. A variable appearing in two goals connects them through unification.

Prolog may find several solutions. After displaying one answer, ask for another to continue the search; when no further binding exists, the query is exhausted. An unsuccessful query has no solutions. Do not rely on answer order unless a task explicitly requires it.

A relation can often be queried in different directions, but this depends on its clauses. In this introduction's simple family database, use the stated queries to explore known and unknown arguments. This material deliberately does not cover recursion or control of search.

The track examples target SWI-Prolog. These clauses use standard Prolog syntax; implementation-specific facilities are not needed.
