# Instructions

Mara volunteers at a family-history archive and wants to make its records easier for visitors to explore. The database already records direct parent relationships; help her answer questions about grandparents. The facts are provided in `family_queries.pl`.

## 1. Define the grandparent relation

Implement `grandparent/2`. Its first argument is a grandparent and its second is a grandchild. A grandparent is the parent of the grandchild's parent.

For example, the query below asks for every grandparent-grandchild pair. It should find the pairs `(ada, cy)` and `(ada, dee)`; the answer order is not specified.

```prolog
?- grandparent(Grandparent, Grandchild).
```

Keep the solution declarative and use the provided `parent/2` facts.
