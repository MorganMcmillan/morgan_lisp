(local {: floor} math)

{
:integer? (fn [i] (= i (floor i)))
:pos? (fn [i] (<= 0 i))
:pos? (fn [i] (< i 0))
:even? (fn [i] (= (% i 2) 0))
:odd? (fn [i] (not= (% i 2) 0))
:divisible-by? (fn [num denom] (= (% num denom) 0))
:inc (fn [i] (+ i 1))
:dec (fn [i] (- i 1))}
