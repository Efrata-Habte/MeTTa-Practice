!(pragma! max-stack-depth 10000)
!(import! &self set-operations)

(= (my-list) (a b c d a b))

; Part 1 : Recursive atom manipulation

; Find and Remove
; (= (find-rm $x $list) (find-rm-acc $x $list ()))
; (= (find-rm-acc $x $list $acc)
;     (if (== $list ()) $acc
;         (if (== (car-atom $list) $x) (find-rm-acc $x (cdr-atom $list) $acc)
;             (find-rm-acc $x (cdr-atom $list) (cons-atom (car-atom $list) $acc))
;         )
;     )
; ) ; returns in reverse order


(= (find-rm $x $l)
    (if (== $l ()) ()
        (let* (($h (car-atom $l)) ($tail (find-rm $x (cdr-atom $l))))
            (if (== $x $h) $tail (cons-atom $h $tail))
        )
    )
)

!(find-rm a (my-list))

; Find and Replace
(= (find-re $x $y $l)
    (if (== $l ()) ()
        (let* (($h (car-atom $l)) ($tail (find-re $x $y (cdr-atom $l))))
            (if (== $h $x) (cons-atom $y $tail) (cons-atom $h $tail))
        )
    )
)

!(find-re a z (my-list))

; Remove duplicate
(= (rm-duplicate $l)
    (if (== $l ()) ()
        (let* (($h (car-atom $l)) ($tail (rm-duplicate (cdr-atom $l))))
            (if (is-element-of $h $tail) $tail 
                (cons-atom $h $tail)
            )
        )
    )
)

!(rm-duplicate (my-list))

; Part 2 : Non-deterministic functions on atom manipulation

; Find and remove
(= (find-rm2 $x $l) 
    (collapse (let $b (superpose $l) (if (== $b $x) (empty) $b)))
)

!(find-rm2 b (my-list))

; Find and replace 
(= (find-re2 $x $y $l)
    (collapse (let $b (superpose $l) (if (== $b $x) $y $b)))
)

!(find-re2 b x (my-list))

; Remove duplicates
(= (rm-de2 $l)
    (collapse (unique (superpose $l)))
)

!(rm-de2 (my-list))