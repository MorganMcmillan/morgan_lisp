(fn class? [tbl class-name]
  (and (= (type tbl) "table")
       (-?> tbl
            (getmetatable)
            (. :type)
            (= class-name))))

{: class?
:assert-class (fn [tbl class-name msg] (assert (class? tbl class-name) msg))}
