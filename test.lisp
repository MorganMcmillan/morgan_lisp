(define l '(1 2 3))

(define (double x) (* 2 x))

(define (my-map lst fn)
  (if (nil? lst) nil (cons (fn (car lst)) (my-map (cdr lst) fn))))

(pprint 
  (cond
    (true "is true")
    (false "not possible")))

(pprint (double 2))
(pprint (map l double))
(pprint (my-map l double))
