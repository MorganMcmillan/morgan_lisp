(macro import [name]
  (list (sym "local") (sym name) (list (sym "require") name)))

(local expr (require "expr"))
(fn symbol [name] (setmetatable {:name name} {:type :symbol}))

(local {: class?} (require "utils"))

(fn whitespace? [c]
  )

(local whitespace (makeCharSet " \t\r\n,"))
(local newline (makeCharSet "\r\n"))

(local sSymbolStarter "aAbBcCdDeEfFgGhHiIjJkKlLmMnNoOpPqQrRsStTuUvVwWxXyYzZ!@#$%^&*_-+=<>/")
(local symbolStarter (makeCharSet sSymbolStarter))
(local symbol (makeCharSet (.. sSymbolStarter "1234567890?!")))

(local numberStarter (makeCharSet "0123456789"))
(local number (makeCharSet "0123456789."))

(fn take-while [init bytes pred]
  (local out [])
  (var i 1)
  (var c init)

  (while (pred c)
    (tset out i c)
    (set i (+ i 1))
    (set c (bytes)))
  out)

(fn skip-until [bytes pred]
  (while (not (pred (bytes)))))

(local {: char} string)
(local {: concat} table)

(fn parse-any [bytes env macro-env]
  (fn process-macro [expr]
    (local first-expr (. expr 1))
    (if (and env (class? first-expr :symbol))
        (case (. macro-env first-expr.name)
          macro-fn (macro-fn env (unpack expr 2))
          _ expr)
        expr))

  (fn parse-expression []
    (local expressions [])
    (var i 1)
    (while (not= (bytes) 41)
      (tset expressions i (parse-any bytes macro-env))
      (set i (+ i 1)))
    (expr expressions))

  (fn parse-symbol [first-byte]
    (local rest-chars (take-while first-byte bytes symbol-char?))
    (map! rest-chars char)
    (symbol (concat (.. (char first-byte) rest-chars))))

  (fn parse-number [digit]
    (local digits (take-while c bytes digit-char?))
    (map! digits char)
    (tonumber (concat (.. (char digit) digits))))

  (fn parse-string []
    todo)

  (fn parse-quote []
    [(symbol "quote") (parse-any bytes env macro-env)])

  (local c (bytes))
  (if
    (= c nil) (error "Unexpected EOF.")
    (whitespace? c) (take-while c bytes whitespace?)
    (= c 59) (skip-until bytes newline?) ;; Semicolon
    (= c 40) ;; (
    (process-macro (parse-expression))
    (symbol-starter? c) (parse-symbol)
    (number-starter? c) (parse-number c)
    (= c 34) (parse-string) ;; double quote
    (= c 39) (parse-quote) ;; single quote
    (error (.. "Unrecognized character: '" c "'.")))))


(fn [src env macro-env]
  (local len (length src))
  (var done? false)
  (var current-byte 1)
  (fn bytes []
    (if
      done? nil
      (< len current-byte) (set done? true)
      (let [b (byte (sub src current-byte current-byte))]
        (set current-byte (+ current-byte 1))
        b)))

  (var expressions [])
  (var i 1)
  (while (not done?)
    (tset expressions i (parse-any bytes env macro-env))
    (set i (+ i 1)))
  expressions)

return parse
