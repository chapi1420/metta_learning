;list facts
(Parent Abraham Isaac)
(Parent Isaac Jacob)
(Parent Jacob Judah)
(Parent Judah Perez)
(Parent Perez Hezron)
(Parent Hezron Ram)
(Parent Ram Amminadab)
(Parent Amminadab Nahshon)
(Parent Nahshon Salmon)
(Parent Salmon Boaz)
(Parent Boaz Obed)
(Parent Obed Jesse)
(Parent Jesse David)

;some functions
(= (parent $x $y) (match &self (Parent $x $y) $x))
(=(predecessor $x $z) (parent $x $z))
(= (predecessor $x $z) (predecessor $x (parent $y $z)))

;who are predecessors of David
!(predecessor $x David)