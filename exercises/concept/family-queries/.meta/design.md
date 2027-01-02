# Family Queries design

## Learning scope

Primary objective: state a simple relation as a rule over facts and explore its answers with queries. Learners encounter facts, predicates and arity, arguments, variables, conjunction, and multiple solutions. The exercise targets SWI-Prolog and uses only ordinary clause and query syntax.

Prerequisites: none. Non-goals include recursion, list processing, cuts, impure features, arithmetic, and advanced type tests.

## Predicate contract

The fixture's `parent/2` facts mean `parent(Parent, Child)`. Implement `grandparent/2` with arguments `(Grandparent, Grandchild)` and a body requiring `parent(Grandparent, Parent)` and `parent(Parent, Grandchild)`. Intended query modes include a known pair, an unknown pair (failure), a known grandparent with variable grandchild, and variable grandparent with known grandchild. The relation supports these modes through ordinary Prolog search. Answer order and determinism are not specified.

Fixture: Ada is parent of Ben and Bea; Ben is parent of Cy; Bea is parent of Dee; Eli is parent of Fay. Thus Ada has two grandchildren, while the unrelated Eli/Fay branch yields no grandparent. Tests compare answer sets, not ordering.
