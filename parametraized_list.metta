; Parameterized List
(: List (-> Type Type))
(: Nil (List $t))
(: Cons (-> $t (List $t) (List $t)))

!(get-type (Cons 3 (Cons 2 (Cons 1 Nil))))

(: Color Type)
(: Red Color)
(: Green Color)

!(Cons Red (Cons Green (Cons Blue Nil)))
!(get-type (Cons Red (Cons Green (Cons Blue Nil)))) ; Blue is unknown but allowed to pretend to be a Color

; List utility functions

; Length 
(: length (-> (List $t) Number))
(= (length Nil) 0)
(= (length (Cons $h $t)) (+ 1 (length $t)))

(= (list) (Cons 3 (Cons 2 (Cons 1 Nil))))
!(length (list))