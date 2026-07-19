{:class? (fn [tbl class-name]
           (and (= (type tbl) "table")
                (-?> tbl
                     (getmetatable)
                     (. :type)
                     (= class-name))))}
