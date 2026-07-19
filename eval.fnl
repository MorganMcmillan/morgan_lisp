(local {: class?} (require "utils"))

(fn eval [expr env]
  (fn eval-args []
    (fcollect [i 2 (length expr)]
      (eval (. expr i) env)))

  (if (= (type expr) "table"
         (case (-?> expr (getmetatable) (. :type))
           :expression (let [first (eval (. expr 1) env)]
                         (local t (type first))
                         (assert (= t :function) (.. "Expected s-expression to be called with a function. Got " t "."))
                         (if (class? first :builtin)
                             (first (unpack expr 2))
                             (first (unpack (eval-args)))))
           :symbol (. env expr.name)
           _ expr))
      expr))

eval
