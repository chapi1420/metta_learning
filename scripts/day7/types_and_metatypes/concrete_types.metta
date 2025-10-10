;--------------------------------------------------------------------------
;atoms in metta are typed. types of atoms are also represented as  atoms.
;--------------------------------------------------------------------------

;types of symbols
(: a A)
(: b B)
(: A Type)

! (get-type a) ; A
! (get-type b) ; B
! (get-type c) ; %Undefined%
! (get-type A) ; Type
! (get-type B) ; %Undefined%


;types of expressions
;the type of a tuple is a tuple of type of its elements
!(get-type (a b))



;-----------------------------------------------------------------------------------------------------------------------------------
;Arrow -> is a built-in symbol of the type system in MeTTa, which is used to create a function type, for example (: foo (-> A B)). 
;This type signature says that foo can accept an argument of type A and its result will be of type B:
;-----------------------------------------------------------------------------------------------------------------------------------(: a A)
(: foo (-> A B))
! (get-type (foo a)) ; B


; This function accepts an atom of type A and returns an atom of type B
(: foo (-> A B))
(: a A)
(: b B)

! (foo a) ; no error
! (get-type (foo b)) ; no result
! (b foo) ; notice: no error
! (unique(get-type (b foo))) ; (B (-> A B))
! (foo b) ; type error