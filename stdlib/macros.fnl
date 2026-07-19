; Macros are function-like forms that are evaluated at compile-time.
; After all forms are parsed, a "form reader" evaluates each form according to certain rules

(local symbol (require "symbol"))
(local make-lambda (require "lambda"))
(local expr (require "expr"))

(fn insert-second [t value]
  (table.insert t value 2)
  t)

(fn insert-last [t value]
  (table.insert t value)
  t)

(local macro-env {
:if (fn [_ pred true-branch false-branch]
      (assert true-branch "`if` must contain a true branch")
      (expr (symbol "cond") (expr pred true-branch) (expr true false-branch)))
:-> (fn [_ value ...]
      (accumulate [nested value
                          _ func (ipairs [...])]
        (insert-second func nested)))
:->> (fn [_ value ...]
      (accumulate [nested value
                          _ func (ipairs [...])]
        (insert-last func nested)))
})

(fn macro-env.define-macro [env parameters body]
                (local name (. parameters 1))
                (tset macro-env name.name (make-lambda env [(unpack parameters 2)] body)))

macro-env
