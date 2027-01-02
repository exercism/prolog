:- begin_tests(family_queries).

    test(known_grandparent) :-
        grandparent(ada, cy).

    test(second_branch) :-
        grandparent(ada, dee).

    test(unknown_pair, [fail]) :-
        grandparent(cy, ada).

    test(all_grandchildren, set(Child == [cy, dee])) :-
        grandparent(ada, Child).

    test(all_grandparents, set(Grandparent == [ada])) :-
        grandparent(Grandparent, cy).

:- end_tests(family_queries).
