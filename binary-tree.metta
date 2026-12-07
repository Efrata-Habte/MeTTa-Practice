!(import! &self parametraized_list)

; Binary Tree

(: Tree (-> Type Type))
(: Leaf (Tree Number))
(: Node (-> (Tree Number) Number (Tree Number) (Tree Number)))

(= (tree) (Node (Node (Node Leaf 1 Leaf) 3 (Node Leaf 4 Leaf)) 5 (Node Leaf 8 (Node Leaf 9 Leaf))))

; insert (BST)
(: insert (-> Number (Tree Number) (Tree Number)))
(= (insert $x Leaf) (Node Leaf $x Leaf))
(= (insert $x (Node $left $v $right))
    (if (< $x $v)
        (Node (insert $x $left) $v $right)
        (Node $left $v (insert $x $right))
    )
)

!(insert 4 (Node (Node Leaf 3 Leaf) 5 (Node Leaf 8 Leaf)))

; Tree traversals

; 1. Inorder
(: inorder (-> (Tree Number) (List Number)))
(= (inorder Leaf) Nil)
(= (inorder (Node $left $v $right)) (join (inorder $left) (Cons $v (inorder $right))))

!(inorder (tree))

; 2. Preorder
(: preorder (-> (Tree Number) (List Number)))
(= (preorder Leaf) Nil)
(= (preorder (Node $left $v $right)) (join (Cons $v (preorder $left)) (preorder $right)))

!(preorder (tree))

; 3. Postorder
(: postorder (-> (Tree Number) (List Number)))
(= (postorder Leaf) Nil)
(= (postorder (Node $left $v $right)) (join (postorder $left) (join (postorder $right) (Cons $v Nil))))

!(postorder (tree))

; Printing the tree
(= (print-list Nil) ())
(= (print-list (Cons $h $tail)) (let $x (println! $h) (print-list $tail)))

(= (print-tree $name $order $tree)
   (let $u (println! ($name traversal:))
        (print-list ($order $tree))
    )
)

!(print-tree In-order inorder (tree))
