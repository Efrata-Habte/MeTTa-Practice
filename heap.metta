!(pragma! max-stack-depth 1000)

!(import! &self binary-tree)

; Heap data structure
(= (heap1) (Node (Node Leaf 7 Leaf) 3 Leaf))
(= (heap2) (Node (Node Leaf 4 Leaf) 2 (Node Leaf 9 Leaf)))

; helper functions

; merge
(: merge (-> (Tree Number) (Tree Number) (Tree Number)))
(= (merge Leaf $h) $h)
(= (merge (Node $l $v $r) Leaf) (Node $l $v $r))
(= (merge (Node $l1 $v1 $r1) (Node $l2 $v2 $r2) )
    (if (<= $v1 $v2)
        (Node (merge $r1 (Node $l2 $v2 $r2)) $v1 $l1)
        (Node (merge $r2 (Node $l1 $v1 $r1)) $v2 $l2)
    )
)

!(merge (heap1) (heap2))

; insertion
(: insertion-h (-> Number (Tree Number) (Tree Number)))
(= (insertion-h $new $h) (merge (Node Leaf $new Leaf) $h))

!(insertion-h 20 (heap1))

; delete-top-node
(: delete-top-node (-> (Tree Number) (Tree Number)))
(= (delete-top-node Leaf) (Error ((delete-top-node Leaf) "deleting from empty heap!")))
(= (delete-top-node (Node $l $v $r)) (merge $l $r))

!(delete-top-node (heap2))
;!(delete-top-node Leaf)

; return sorted list
(: sorted-list (-> (Tree Number) $list))
(= (sorted-list Leaf) ())
(= (sorted-list (Node $l $v $r)) (
    let $rest (sorted-list (merge $l $r)) (cons-atom $v $rest)
    )
)

!(sorted-list (heap2))