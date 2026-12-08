; Recursion limit: stop runaway recursion with a StackOverflow error instead of hanging forever
!(pragma! max-stack-depth 10000)

; Parameterized List
(: List (-> Type Type))
(: Nil (List $t))
(: Cons (-> $t (List $t) (List $t)))

!(get-type Nil)
!(get-type (Cons 3 (Cons 2 (Cons 1 Nil))))

(: Color Type)
(: Red Color)
(: Green Color)
(: Blue Color)

(= (colors) (Cons Red (Cons Green (Cons Blue Nil)))) ; Blue is unknown but allowed to pretend to be a Color
(= (list) (Cons 3 (Cons 2 (Cons 1 Nil))))
(= (fruits) (Cons "banana" (Cons "kiwi" (Cons "apple" Nil))))

; Comparison rules
(= (num-le $a $b) (<= $a $b))
(= (str-le $a $b) ((py-atom operator.le) $a $b))
(= (num-l $a $b) (< $a $b))
(= (str-l $a $b) ((py-atom operator.lt) $a $b))

; List utility functions

; Length 
(: length (-> (List $t) Number))
(= (length Nil) 0)
(= (length (Cons $h $tail)) (+ 1 (length $tail)))

!(length (list))

; sort insert
;(: sort-insert (-> $le $x (List $t) (List $t)))
(= (sort-insert $le $x Nil) (Cons $x Nil))
(= (sort-insert $le $x (Cons $h $tail)) 
    (if ($le $x $h) (Cons $x (Cons $h $tail)) (Cons $h (sort-insert $le $x $tail)))
)

; Insertion-Sort
;(: insertion-sort (-> $le (List $t) (List $t)))
(= (insertion-sort $le Nil) Nil)
(= (insertion-sort $le (Cons $h $tail)) (sort-insert $le $h (insertion-sort $le $tail)))

!(insertion-sort str-le (fruits))
!(insertion-sort num-le (list))

; Reverse
; (: reverse (-> (List $t) (List $t) (List $t)))  ; I don't know why but it crashes when I add this line of code
(= (reverse Nil $acc) $acc)
(= (reverse (Cons $h $tail) $acc) (reverse $tail (Cons $h $acc))) 

!(reverse (list) Nil)
!(reverse (colors) Nil)

; Get by index (0 indexed)
;(: get (-> (List $t) Number $t))
(= (get Nil $index) (Error (get Nil $index) "Index out of bound."))
(= (get (Cons $h $tail) $index)
    (if (< $index 0) (Error (get (Cons $h $tail) $index) "Index out of bound / Negative index")
        (if (== $index 0) $h (get $tail (- $index 1)))
    )
)

!(get (list) 2)
!(get (list) 1)

; Delete at index
(: delete (-> (List $t) Number (List $t)))
(= (delete Nil $index) (Error (delete Nil $index) "Index out of bound."))
(= (delete (Cons $h $tail) $index)
    (if (< $index 0) (Error (delete (Cons $h $tail) $index) "Index out of bound / Negative index")
        (if (== $index 0) $tail (Cons $h (delete $tail (- $index 1))))
    )
)

!(delete (list) 1)

; Search and delete in sorted list
(: serach-delete-sorted (-> $l (List $t) $target (List $t)))
(= (search-delete-sorted $l Nil $target) "There is no such kind of element")
(= (search-delete-sorted $l (Cons $h $tail) $target)
    (if ($l $target $h) "There is no such kind of element"  
        (if (== $target $h) $tail
            (Cons $h (search-delete-sorted $l $tail $target))
        )
    )
)

!(search-delete-sorted num-l (insertion-sort num-le (list)) 2)

; Search and delete in unsorted list
(: search-delete-unsorted (-> (List $t) $target (List $t)))
(= (search-delete-unsorted Nil $target) "There is no such kind of element.")
(= (search-delete-unsorted (Cons $h $tail) $target) 
    (if (== $target $h) $tail (Cons $h (search-delete-unsorted $tail $target)))
)

!(search-delete-unsorted (colors) Red)

; Join lists
;(: join (-> (List $t) $l2 (List $t)))
(= (join Nil $l2) $l2)
(= (join (Cons $h $tail) $l2) (Cons $h (join $tail $l2)))

!(join (Cons 11 (Cons 12 Nil)) (Cons 13 (Cons 14 Nil)))
!(join Nil Nil)

; Insert at index
;(: insert (-> (List $t) $target Number))
(= (insert Nil $target $n)
    (if (or (< $n 0) (> $n 0)) (Error "Index out of bound." (BadType (List Number) String)) (Cons $target Nil))
)
(= (insert (Cons $h $tail) $target $n) 
    (if (== $n 0) (Cons $target (Cons $h $tail)) (Cons $h (insert $tail $target (- $n 1))))
)

!(insert (list) 15 1)


; pop and push
(: pop (-> (List $t) ($t (List $t))))
(= (pop Nil) (Error (pop Nil) "poping from empty list"))
(= (pop (Cons $h $tail)) ($h $tail))

(: push (-> (List $t) $target (List $t)))
(= (push Nil $target) (Cons $target Nil))
(= (push (Cons $h $tail) $target) (Cons $target (Cons $h $tail)) )

!(pop (list))
!(push Nil 1)
!(push (list) 4)


