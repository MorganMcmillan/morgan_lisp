(local parse (require "parse"))
(local eval (require "eval"))
(local runtime (require "stdlib.init"))

(local filename (. arg 1))

(local env (setmetatable runtime.env {:__index _G}))

(if filename
	(do
      (local f (assert (io.open filename "r")))
      (local contents (f:read "*a"))
      (f:close)

      (local program (parse contents env runtime.macros))
      (each [_ statement (ipairs program)]
        (eval statement env)))

    (do
      (print "Type .q to exit.")
      (var input (io.read))
      (while (not= input ".q")
        (local (ok statement) (pcall parse input env runtime.macros))
        (if ok
            (do
              (local (ok result) (pcall eval env (. statement 1)))
              (if ok
                  (print result)
                  (print "Runtime error:" result)))
            (print "Parse error:" statement))
        (set input (io.read)))))
