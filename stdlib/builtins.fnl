(local make-lambda (require "lambda"))
(local expr (require "expr"))
(local eval (require "eval"))
(local {: class? : assert-class} (require "utils"))


(fn builtin [func]
  (setmetatable {: func} {:type :builtin}))

; TODO: evaluate `unquote` by building up a new expression tree
(fn do-quote [env value]
  value)

(local builtins {
       :cond (fn [env ...]
               (fn cond-branch [condition branch ...]
                 (if
                   (= condition nil) nil
                   (= branch nil) (eval condition env)
                   (eval condition) (eval branch env)
                   (cond-branch ...))
                 )
               (cond-branch ...))
       :set! (fn [env symbol value]
               (assert-class symbol :symbol "Expected first argument of 'set!' to be a symbol.")
               (tset env symbol.name value))
       :define (fn [env key value]
                 (if (class? key :expression)
                     (do
                       (local params (unpack key 2))
                       (rawset env (. key 1 :name) (make-lambda env params value)))
                     
                     (class? key :symbol) (rawset key.name (eval value env))
                     (error "Expected first argument of 'define' to be either a symbol or a list of a function name and arguments.")))
       :lambda make-lambda
       :let (fn [env name-values body]
              (local names [])
              (local vals [])
              (var i 1)
              (for [j 1 (length name-values) 2]
                (tset names i (. name-values j))
                (tset vals i (. name-values (+ j 1)))
                (set i (+ i 1)))
              (local lambda-body (make-lambda env names body))
              (expr [lambda-body (unpack vals)]))
       :do (fn [env ...]
             (local exprs [...])
             (local len (length exprs))
             (for [i 1 (- len 1)]
               (eval (. exprs i) env))
             (eval (. exprs len) env))
       :quote do-quote
       :and (fn [env ...]
              (local args [...])
              (var result true)
              (for [i 1 (length args)]
                (set result (and result (eval (. args i) env))))
              result)
       :or (fn [env ...]
              (local args [...])
              (var result false)
              (for [i 1 (length args)]
                (set result (or result (eval (. args i) env))))
              result)
       })

(collect [name f (pairs builtins) &into builtins]
  name (builtin f))
