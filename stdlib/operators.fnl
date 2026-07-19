(fn has-metamethod? [t metamethod]
  (-?> t (getmetatable) (. metamethod)))

(local {: rep} string)

{
:+ (fn [...]
     (accumulate [sum 0
                      _ n (ipairs [...])]
       (+ sum n)))
:- (fn [a ...]
     (local args [...])
     (if (= (length args) 0)
         (- a)
         (for [i 1 (length args)]
           (set-forcibly! a (- a (. args i))))
         a))
:* (fn [...]
     (accumulate [prod 1
                      _ n (ipairs [...])]
       (* prod n)))
:/ (fn [a ...]
     (accumulate [div a
                      _ n (ipairs [...])]
       (/ div n)))
:% (fn [a b] (% a b))
:# (fn [a] (length a))
:^ (fn [a b] (^ a b))
:= (fn [a b] (= a b))
:not= (fn [a b] (not= a b))
:< (fn [a b] (< a b))
:<= (fn [a b] (<= a b))
:> (fn [a b] (> a b))
:>= (fn [a b] (>= a b))
:not (fn [a b] (not a b))
}
