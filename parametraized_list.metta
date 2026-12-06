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

; List utility functions

; Length 
(: length (-> (List $t) Number))
(= (length Nil) 0)
(= (length (Cons $h $tail)) (+ 1 (length $tail)))

!(length (list))

; sort insert
(: sort-insert (-> $x (List $t) (List $t)))
(= (sort-insert $x Nil) (Cons $x Nil))
(= (sort-insert $x (Cons $h $tail)) 
    (if (<= $x $h) (Cons $x (Cons $h $tail)) (Cons $h (sort-insert $x $tail)))
)

; Insertion-Sort
(: insertion-sort (-> (List $t) (List $t)))
(= (insertion-sort Nil) Nil)
(= (insertion-sort (Cons $h $tail)) (sort-insert $h (insertion-sort $tail)))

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

; Search and delete in unsorted list
(: search-delete-unsorted (-> (List $t) $target (List $t)))
(= (search-delete-unsorted Nil $target) "There is no such kind of element.")
(= (search-delete-unsorted (Cons $h $tail) $target) 
    (if (== $target $h) $tail (Cons $h (search-delete-unsorted $tail $target)))
)

!(search-delete-unsorted (colors) Red)

; Join lists
;(: join (-> (List $t) (List $t) (List $t)))
(= (join Nil Nil) Nil)
(= (join (Cons $h $tail) Nil) (Cons $h $tail))
(= (join (Cons $h $tail) (Cons $a $rest)) (join (Cons $a (Cons $h $tail)) $rest))

!(join (Cons 11 (Cons 12 Nil)) (Cons 13 (Cons 14 Nil)))
!(join Nil Nil)

; Insert at index
(: insert (-> (List $t) $target Number))
(= (insert ))

; pop and push
(: pop (-> (List $t) (List $t)))
(= (pop Nil) (Error (pop Nil) "poping from empty list"))
(= (pop (Cons $h $tail)) $tail)

(: push (-> (List $t) $target (List $t)))
(= (push Nil $target) (Cons $target Nil))
(= (push (Cons $h $tail) $target) (Cons $target (Cons $h $tail)) )

!(pop (list))
!(push Nil 1)
!(push (list) 4)


