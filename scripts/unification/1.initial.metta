! (unify (parent $x Bob) 
         (parent Tom $y) 
         ($x $y) 
         Fail) 


;using unify as match 
(Parent Tom Bob)
(Parent Bob Ann)
! (unify &self (Parent $x Bob) $x Fail) 