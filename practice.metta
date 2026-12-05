!(+ 1 2)
!(get-type Cons)

(: Color Type)
(: Red Color)
(: Green Color)
!(get-type Red)

(: Shape Type)
(: Circle (-> Number Shape))
(: Rect (-> Number Number Shape))
(: Triangle (-> Number Number Shape))

!(get-type (Rect 2 3))
(: area (-> Shape Number))
(= (area (Circle $r)) (* 3 (* $r $r)))
(= (area (Rect $w $h)) (* $w $h))
!(area (Triangle 2 3))
(= (area (Triangle $a $b)) (* (/ 1.0 2) (* $a $b)))
!(area (Triangle 3 4))
!(area (Circle 2))

(: Box (-> Type Type))
(: Mkbox (-> $t (Box $t)))
!(get-type (Mkbox 5))
!(get-type (Mkbox Red))
!(get-type (Mkbox Green))

(: pick (-> $t $t $t))
(= (pick $a $b) $a)
!(pick 2 3)
!(pick Red Green)

(: Weekday Type)
(: Monday Weekday)
(: Tuesday Weekday)
(: Wednesday Weekday)
(: Thursday Weekday)
(: Friday Weekday)

(: next (-> Weekday Weekday))
(= (next Monday) Tuesday)
(= (next Tuesday) Wednesday)
(= (next Wednesday) Thursday)
(= (next Thursday) Friday)
(= (next Friday) Monday)

!(next Monday)

