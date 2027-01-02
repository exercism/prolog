# Introduction

Prolog programs describe relationships. A fact states something that is true; a query asks what is true. Each predicate has a name and a fixed number of arguments (its arity), written as `name/arity`.

```prolog
adult(mira).
registered(mira).
```

These facts state two relationships about `mira`. Lowercase names such as `mira` are atoms. An uppercase name such as `Person` is a variable: Prolog can find values that make a query succeed.

A rule has a head followed by `:-` and its body. A comma means conjunction: both body goals must hold.

```prolog
eligible(Person) :-
    adult(Person),
    registered(Person).
```

At the Prolog prompt, a query such as `eligible(Who).` asks for bindings. Prolog can return multiple answers; enter `;` to request another one. This track targets SWI-Prolog. The facts and rules here use ordinary clause and query syntax shared by mainstream Prolog systems.
