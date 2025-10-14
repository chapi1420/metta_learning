(= (length $list)
    (foldl-atom $list 0 $acc $x (+ 1 $acc))
)
; !(length (1 2 4 5 6))

