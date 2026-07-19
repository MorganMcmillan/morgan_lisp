# Morgan Lisp: A Lisp Interpreter in Lua/Fennel

This is a rewrite of my original Lisp interpreter written in Lua, this time inside Fennel and with the following improvements implemented:
- Replace Environment with a table using `__index` and `__setindex`
- Replace `evaluate` methods with a simple function call
- Remove classes from the codebase
- Replace linked list code output with array
