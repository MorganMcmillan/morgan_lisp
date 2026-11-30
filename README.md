# Morgan Lisp

Morgan Lisp is a small Lisp interpreter written in Lua. It can run Lisp source files or be used interactively through a REPL. Lisp values and Lua values are interchangeable, so Lisp code can call Lua functions and the Lua `math` library directly, and Lisp lambdas can be passed back into Lua.

## Getting started

**Requirements:** Lua 5.1 or LuaJIT. The code uses the global `unpack`, which Lua 5.2 and later removed. Run commands from the project root so that `require` can find the modules.

```sh
# Run a program
luajit lisp.lua examples/list.lisp

# Start the REPL (type .q to exit)
luajit lisp.lua
```

(`lua lisp.lua` works the same if your `lua` is 5.1.)

## A quick tour

```lisp
; comments start with a semicolon
(print "Hello, World!")

(define l '(1 2 3 4 5 6))             ; quote with '
(define (double x) (* 2 x))           ; define a function

(pprint (map l double))               ; (2 4 6 8 10 12)
(pprint (filter l even?))             ; (2 4 6)
(pprint (fold l +))                   ; 21
(pprint (map l (lambda (x) (* x 2)))) ; anonymous functions

(pprint (if (nil? l) "empty" "has items"))
(pprint (-> 5 (+ 1) (* 2)))           ; thread-first: (* (+ 5 1) 2) => 12
```

More programs are in [examples/](examples/).

Note that list functions take the list as the **first** argument (`(map list fn)`, `(filter list pred)`), and `reduce` is `(reduce list initial fn)`.

## Language reference

### Syntax

| Syntax | Meaning |
| --- | --- |
| `(f a b)` | Function call |
| `'x` | Shorthand for `(quote x)` |
| `"text"` | String literal |
| `123` | Non-negative integer literal |
| `; ...` | Line comment |
| `,` | Treated as whitespace |

Symbols may contain letters, digits, `?`, `!`, and the characters `@ # $ % ^ & * _ - + = < > /`, for example `even?`, `set!` and `take-while`.

### Special forms

These receive their arguments unevaluated.

| Form | Description |
| --- | --- |
| `(define name value)` | Bind a name in the current scope. Redefining a name in the same scope is an error. |
| `(define (name params...) body)` | Define a function. |
| `(lambda (params...) body)` | Create an anonymous function. |
| `(set! name value)` | Update an existing binding in the nearest enclosing scope. |
| `(cond (test expr) ...)` | Evaluate the expression for the first true test. |
| `(do expr ...)` | Evaluate each expression in order and return the last. |
| `(quote x)` | Return `x` unevaluated. |

### Macros

Macros run at read time and the result is substituted into the program.

| Macro | Description |
| --- | --- |
| `(if cond then else)` | Expands to a `cond`. The `else` branch is optional. |
| `(-> value (f a) (g b))` | Thread `value` through the calls as the first argument: `(g (f value a) b)`. |
| `(define-macro (name params...) body)` | Define your own macro. The body runs at read time with access to the standard library. |

### Standard library

- **Arithmetic:** `+` `-` `*` `/` `%` `^`, plus `inc` `dec`
- **Comparison and logic:** `=` `not=` `<` `<=` `>` `>=` `not`
- **Sequences and strings:** `++` (concatenate strings or tables), `**` (repeat), `#` (length)
- **Number predicates:** `integer?` `pos?` `neg?` `even?` `odd?` `divisible-by?`
- **Type predicates:** `number?` `string?` `boolean?` `nil?` `symbol?` `pair?`
- **Values:** `true`, `false`, `nil`
- **Lists:**
  - Construction: `list` `cons` `repeat` `repeatedly` `range`
  - Access: `car` `cdr` `nth` `last` `butlast` `take` `take-while` `drop` `drop-while`
  - Transformation: `map` `filter` `reverse` `append`
  - Iteration: `for-each` `reduce` `fold`
  - Predicates and inspection: `len` `empty?` `any?` `all?` `pair-equal?` `pair-cmp`
- **Strings:** `str-repeat` `str-reverse` `str-find` `byte` `char` `format` `printf` `lower` `upper` `sub`
- **Output:** `print`, `pprint`
- **Lua interop:** everything in Lua's global environment (`print`, `tostring`, ...) and the `math` library (`sqrt`, `floor`, `pi`, ...) is available by name.

## Project layout

| Path | Purpose |
| --- | --- |
| `lisp.lua` | Entry point: runs a file or starts the REPL |
| `parse.lua` | Reader: turns source text into expressions and expands macros |
| `Pair.lua`, `Symbol.lua` | Core data types (cons cells and symbols). Calling a pair evaluates a function call. |
| `Environment.lua` | Lexical scopes and name lookup |
| `lambda.lua` | Creates user-defined functions |
| `stdlib/` | Built-in forms, macros, operators and library functions, one file per area |
| `examples/` | Sample programs |

## Known limitations

- Only non-negative integer number literals are supported. There are no negative or decimal literals.
- String literals have no escape sequences.
- `and` and `or` are not implemented yet.
- `let` is present but currently returns an unevaluated call instead of its result, so use `define` or `lambda` for local bindings.
- Lambdas share a single scope between calls, so deeply recursive user-defined functions may not behave like in other Lisps.
- The language has no tail-call optimization, so very long lists or deep recursion can overflow the stack.
