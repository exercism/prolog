parent(ada, ben).
parent(ada, bea).
parent(ben, cy).
parent(bea, dee).
parent(eli, fay).

grandparent(Grandparent, Grandchild) :-
    parent(Grandparent, Parent),
    parent(Parent, Grandchild).
