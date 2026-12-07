; Recursive set opertaion on atoms

; Limit interpreter stack depth so runaway recursion errors out instead of hanging
!(pragma! max-stack-depth 1000)

(= (list1) (1 2 3 4 5))
(= (list2) (3 4 5 6 7 8))

; Helper Functions

; is-element-of
(= (is-element-of $a $l) 
    (if (== $l ()) False 
        (if (== $a (car-atom $l)) True 
            (is-element-of $a (cdr-atom $l))
        )
    )
)

!(is-element-of 4 (1 2 3))

; atoms union
(= (atoms-union $x $y) 
    (if (== $x ()) $y     
        (if (is-element-of (car-atom $x) $y) (atoms-union (cdr-atom $x) $y) 
            (atoms-union (cdr-atom $x) (cons-atom (car-atom $x) $y))
        )
    )
)

!(atoms-union (1 2 3) (3 4 5))

; atoms intersection
(= (atoms-intersection $x $y) (atoms-intersection-acc $x $y ()))
(= (atoms-intersection-acc $x $y $acc)
    (if (== $x ()) $acc
        (if (is-element-of (car-atom $x) $y) (atoms-intersection-acc (cdr-atom $x) $y (cons-atom (car-atom $x) $acc))
            (atoms-intersection-acc (cdr-atom $x) $y $acc)
        )
    )
)

!(atoms-intersection (list1) (list2))

; atoms difference
(= (atoms-difference $x $y) (atoms-difference-acc $x $y ()))
(= (atoms-difference-acc $x $y $acc)
    (if (== $x ()) $acc
        (if (is-element-of (car-atom $x) $y) (atoms-difference-acc (cdr-atom $x) $y $acc)
            (atoms-difference-acc (cdr-atom $x) $y (cons-atom (car-atom $x) $acc))
        )
    )
)

!(atoms-difference (list1) (list2))

; atoms symmetric difference
(= (atoms-symmetric-diff $x $y) (atoms-difference (atoms-union $x $y ) (atoms-intersection $x $y)))

!(atoms-symmetric-diff (list1) (list2))