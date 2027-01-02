# About

## Predicates and clauses

A Prolog program is made of **clauses**. Each clause ends with a period. A **predicate** describes a relationship between its arguments. Its name and **arity** (number of arguments) identify it: `parent/2` means the predicate named `parent` has two arguments. The author decides what each argument position represents.

A **fact** is a clause that states a relationship, such as:

```prolog
parent(ada, ben).
```

This says that `ada` is a parent of `ben`. Facts with the same predicate name and arity are alternatives: if any one matches a query, that query can succeed.

A **rule** defines a relationship in terms of other relationships. The part before `:-` is the **head** (what the rule defines); the part after it is the **body** (conditions that must hold):

```prolog
grandparent(Grandparent, Grandchild) :-
    parent(Grandparent, Parent),
    parent(Parent, Grandchild).
```

The comma between body goals means **conjunction**: both goals must succeed. The repeated variable `Parent` links them, requiring the same person to satisfy both relationships.

A fact or rule is called a **clause**. A predicate can be defined by one or more clauses.

## Atoms and variables

A **term** is a piece of data Prolog can reason about. An **atom** is a fixed symbolic value, often written as a lowercase name, such as `ada`. A **variable** begins with an uppercase letter or an underscore, such as `Child` or `_Person`; it stands for a value Prolog is trying to find. Thus `ada` is an atom, while `Ada` is a variable. In `parent(ada, Child)`, `parent` is the predicate name, and `ada` and `Child` are its arguments.

Variable names are local to one clause or query. Reusing the same variable name there means the same value must fit each occurrence; different variable names can refer to different values. Variables are not mutable storage slots: Prolog finds values for them while matching facts, rules, and queries.

## Queries, matching, and answers

A **query** is a question given to Prolog at the prompt. It contains one or more **goals**—predicate calls Prolog tries to make true—and ends with a period. For example:

```prolog
?- parent(ada, Child).
Child = ben ;
Child = bea.
```

Here `Child` is a query variable. Prolog compares the query with facts and rules that can answer it. **Unification** is Prolog's matching process: it binds variables so corresponding arguments agree. A **binding** records the value matched to a variable. In the example, `parent(ada, Child)` unifies with `parent(ada, ben)` by binding `Child` to `ben`; it can also match another parent fact and produce another answer.

Each reported set of bindings is a **solution**: an answer that makes the query succeed. In the SWI-Prolog prompt, enter `;` to request another solution. A query with no matching facts or rules fails. Answer order follows the clauses Prolog tries, so do not treat it as meaningful unless an exercise explicitly requires an order.

Variables can appear in different argument positions, letting a query ask different questions. For example, `parent(ada, Child)` asks for Ada's children, while `parent(Parent, ben)` asks who Ben's parent is. Which directions work depends on how the predicate is defined.

These examples use standard Prolog clause and query syntax supported by SWI-Prolog; no SWI-specific predicate is required here.
