(= (length $list)
    (length $list 0)
)
(= (length $list $len)
    (if (== (size-atom $list) 0)
        $len
        (length (cdr-atom $list) (+ $len 1))
    )
)

!(length (8 9 7 88 9 7 88 9 7 88 9 7 88 9 7 88 9 7 88 9 7 88 9 7 88 9 7 8))

; !(foldl-atom (1 2 3 4) 0 $acc $x (+ 1 $acc))