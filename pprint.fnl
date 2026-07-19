(fn repr [value indent]
    (fn get-indent [] (string.rep "  " indent))
    
    (if (= (type value) :table)
        (let [out ["{\n"]]
          (set-forcibly! indent (+ indent 1))
          (collect [k v (pairs value) &into out]
            (+ (length out) 1)
            (.. (get-indent) k "=" (repr v indent) "\n"))
          (table.concat out))
        (tostring value)))

(fn [value]
  (print (repr value 0)))
