(local eval (require "eval"))

;; Constructs a new lambda that is callable from both Lisp and Lua.
;; @param env Environment the enclosing environment
;; @param parameters Symbol[] the argument names
;; @param body Expression
;; @return fun(...): any
(fn [env parameters body]
  (local param-len (length parameters))
  (fn [...]
    (local env (setmetatable {} {:__index env}))
    (local args [...])
    (for [i 1 param-len]
      (tset env (. parameters i :name) (. args i)))
    (eval body env)))
