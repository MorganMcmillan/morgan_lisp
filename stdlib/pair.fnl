(local pair-mt {:type :pair})

(fn cons [first second]
  (setmetatable [first second]
                pair-mt))

(fn car [pair] (. pair 1))
(fn cdr [pair] (. pair 2))

(fn list-to-array [list]
  (let [out []]
    (while (not= list nil)
      (tset out (+ (length out) 1) (car list))
      (set-forcibly! list (cdr list)))
    out))

(fn array-to-list [array]
  (local len (length array))
  (fn inner [i]
    (if (> i len)
        nil
        (cons (. array i) (inner (+ i 1)))))
  (inner 1))

(local {: concat} table)

(fn pair-mt.__tostring [list]
  (local array (list-to-array list))
  (for [i 1 (length array)]
    (tset array i (tostring (. array i))))
  (.. "(" (concat array " ") ")"))

(fn list [item ...]
  (if (and (= (select "#" ...) nil) (= item nil))
      nil
      (cons item (list ...))))

(fn do-repeat [n item]
  (if (= n 0)
      nil
      (cons item (do-repeat (- n 1) item))))

(fn repeatedly [n func]
  (if (= n 0)
      nil
      (cons (func) (repeatedly (- n 1) func))))

(fn range-forward [i last step]
  (if (> i last)
      nil
      (cons i (range-forward (+ i step) last step))))

(fn range-backward [i last step]
  (if (> last i)
      nil
      (cons i (range-forward (+ i step) last step))))

(fn range [first last step]
  (when (= last nil)
    (set-forcibly! last first)
    (set-forcibly! first 0))
  (set-forcibly! step (or step 1))
  (if 
      (range-backward first last step)
      (range-forward first last step)))

(fn nth [pair n]
  (if
    (= pair nil) nil
    (= n 0) (car pair)
    (nth (cdr pair) (- n 1))))

(fn last [pair]
  (if
    (= pair nil) nil
    (= (cdr pair) nil) (car pair)
    (last (cdr pair))))

(fn butlast [pair]
  (if (or (= pair nil) (= (cdr pair nil)))
      nil
      (cons (car pair) (butlast (cdr pair)))))

(fn take [pair n]
  (if (or (= pair nil) (= n 0))
      nil
      (cons (car pair) (take (cdr pair) (- n 1)))))

(fn take-while [pair pred]
  (if (or (= pair nil) (not (pred (car pair))))
      nil
      (cons (car pair) (take-while (cdr pair) pred))))

(fn drop [pair n]
  (if
    (= pair nil) nil
    (= n 0) pair
    (drop (cdr pair) (- n 1))))

(fn drop-while [pair pred]
  (if
    (= pair nil) nil
    (pred (car pair)) (drop-while (cdr pair) pred)
    pair))

(fn map [pair func]
  (if (= pair nil)
      nil
      (cons (func (car pair)) (map (cdr pair) func))))

(fn for-each [pair func]
  (if (= pair nil)
      nil
      (do
        (func (car pair))
        (for-each (cdr pair) func))))

(fn filter [pair pred]
  (if
    (= pair nil) nil
    (pred (car pair)) (cons (car pair) (filter (cdr pair) pred))
    (filter (cdr pair) pred)))

(fn reduce [pair acc func]
  (if (= pair nil)
      acc
      (reduce (cdr pair) (func acc (car pair)) func)))

(fn fold [pair func]
  (if (= pair nil)
      nil
      (reduce (cdr pair) (car pair) func)))

(fn len [pair]
  (fn len-helper [pair count]
    (if (= pair nil)
        count
        (len (cdr pair) (+ count 1))))
  (len-helper pair 0))

(fn reverse [pair acc]
  (if (= pair nil)
      nil
      (reverse (cdr pair) (cons (car pair) acc))))

(fn append [pair1 pair2]
  (if (= pair1 nil)
      nil
      (cons (car pair1) (append (cdr pair1) pair2))))

(fn empty? [pair]
  (and (not= pair nil) (= (car pair) (cdr pair) nil)))

(fn any? [pair pred]
  (if
    (= pair nil) false
    (pred (car pair)) true
    (any? (cdr pair) pred)))

(fn all? [pair pred]
  (if
    (= pair nil) true
    (pred (car pair)) (all? (cdr pair) pred)
    false))

(fn pair-equal? [pair1 pair2]
  (if
    (= pair1 nil) (= pair2 nil)
    (= pair2 nil) false
    (= (car pair1) (car pair2)) (pair-equal? (cdr pair1) (cdr pair2))
    false))

(fn compare [pair1 pair2]
  (if
    (= pair1 nil) (if (= pair2 nil)
                      0
                      -1)
    (= pair2 nil) 1
    (compare (cdr pair1) (cdr pair2))))
{
: array-to-list
: list-to-array
: list
: cons
: car
: cdr
: do-repeat
: repeatedly
: range
: nth
: last
: butlast
: take
: take-while
: drop
: drop-while
: map
: for-each
: filter
: reduce
: fold
: len
: reverse
: append
: empty?
: any?
: all?
: pair-equal?
: compare}

