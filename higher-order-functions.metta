!(pragma! max-stack-depth 10000)

(: List (-> Type Type))
(: Nil (List $t))
(: Cons (-> $t (List $t) (List $t)))

(: Color Type)
(: Red Color)
(: Green Color)
(: Blue Color)

(= (colors) (Cons Red (Cons Green (Cons Blue Nil)))) ; Blue is unknown but allowed to pretend to be a Color
(= (list) (Cons 6 (Cons 5 (Cons 4(Cons 3 Nil)))))
(= (fruits) (Cons "banana" (Cons "kiwi" (Cons "apple" Nil))))

; functions
(= (inc $x) (+ $x 1))
(= (is-even $x) (== (% $x 2) 0))
(= (add $a $b) (+ $a $b))
(= (mul $a $b) (* $a $b))
(= (sub $a $b) (- $a $b))
(= (double $x) (* 2 $x))
(= (over100 $x) (> $x 100))

(: length (-> (List $t) Number))
(= (length Nil) 0)
(= (length (Cons $h $tail)) (+ 1 (length $tail)))

; Higher order function for recursive list and atoms

; foldl
(: foldl (-> $f $acc (List $t) $b))
(= (foldl $f $acc Nil) $acc)
(= (foldl $f $acc (Cons $h $tail)) (foldl $f ($f $acc $h) $tail))

!(foldl sub 0 (Cons 1 (Cons 2 (Cons 3 Nil)))) 
!(foldl mul 1 (Cons 1 (Cons 2 (Cons 3 Nil))))
!(foldl add 0 Nil) 

; foldr
(: foldr (-> $f $init (List $t) $b))
(= (foldr $f $init Nil) $init)
(= (foldr $f $init (Cons $h $tail)) ($f $h (foldr $f $init $tail)))

!(foldr add 0 (Cons 1 (Cons 2 (Cons 3 Nil)))) 
!(foldr mul 1 (Cons 1 (Cons 2 (Cons 3 Nil))))
!(foldr add 0 Nil) 

; map
(: map (-> (-> $a $b) (List $a) (List $b)))
(= (map $f Nil) Nil)
(= (map $f (Cons $h $tail)) (Cons ($f $h) (map $f $tail)))

!(map inc (list))

; filter
;(: filter (-> (-> $a Bool) (List $a) (List $a)))
(= (filter $f Nil) Nil)
(= (filter $f (Cons $h $tail)) 
    (if ($f $h) (Cons $h (filter $f $tail)) (filter $f $tail))
)

!(filter is-even (list))

; until
(: until (-> (-> $a Bool) (-> $a $a) $a $a))
(= (until $test $f $x)
    (if ($test $x) $x (until $test $f ($f $x)))
)

!(until over100 double 1)

; curry and curry2
(: curry (-> (-> $a $b $c) $a (-> $b $c)))
(= ((curry $f $x1) $x2) ($f $x1 $x2))

!(map (curry add 10) (Cons 1 (Cons 2 Nil)))

; compose
(: compose (-> (-> $b $c) (-> $a $b) (-> $a $c)))
(= ((compose $f $g )$x) ($f ($g $x)))

!((compose inc double) 5)
!(map (compose inc double) (Cons 1 (Cons 2 Nil)))

; sum
(: sum (-> (List Number) Number))
(= (sum Nil) 0)
(= (sum (Cons $h $tail)) (foldr add $h $tail))

!(sum (list))
!(sum Nil)

; product
(: product (-> (List Number) Number))
(= (product Nil) 1)
(= (product (Cons $h $tail)) (foldr mul $h $tail))

!(product (list))

; count
(: count (-> (-> $a Bool) $acc (List $t) Number))
(= (count $f $acc Nil) $acc)
(= (count $f $acc (Cons $h $tail)) 
    (if ($f $h) (count $f (+ $acc 1) $tail) (count $f $acc $tail))
)

!(count is-even 0 (list))
!(count is-even 0 (Cons 1( Cons 3 (Cons 5 (Cons 7 Nil)))))

(: count2 (-> (-> $a Bool) (List $t) Number))
(= (count2 $f (Cons $h $tail)) (length (filter $f (Cons $h $tail))))

!(count2 is-even (list))
!(count2 is-even (Cons 1( Cons 3 (Cons 5 (Cons 7 Nil)))))

; comments
; 1. try to find a single definition for sum and product