(define l1 '(1 2 3))

(define (add-one l) (if (nil? l) nil (cons (+ 1 (car l)) (cdr l))))

(pprint (add-one l1))
(pprint (map l1 inc))
