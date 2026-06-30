(define l '(1 2 3 4 5 6))

(pprint (filter l even?))
(pprint (fold l +))
(pprint (map l (lambda (x) (* x 2))))
