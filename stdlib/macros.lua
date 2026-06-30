-- Macros are function-like forms that are evaluated at compile-time.
-- After all forms are parsed, a "form reader" evaluates each form according to certain rules

local Pair = require("Pair")
local Symbol = require("Symbol")
local lambda = require("lambda")

local listToArray = Pair.toArray

-- The map of all macros used by the program (macro environment)
-- Currently there will be no macro namespacing
local macros = {}

-- A macro is a function that is executed at read-time, and whose value is substituted into the program as if it were written by the user.
-- Macros also have access to the standard library through the pre-loaded environment

macros["define-macro"] = function(env, parameters, body)
	local name = parameters[1]
	parameters = listToArray(parameters[2])
	macros[name.name] = lambda(env, parameters, body)
end

macros["if"] = function(_, cond, trueBranch, falseBranch)
	assert(trueBranch, "`if` must contain a true branch")
	return Pair:new(
		Symbol:new("cond"),
		Pair:new(Pair:new(cond, Pair:new(trueBranch, nil)), Pair:new(Pair:new(true, Pair:new(falseBranch, nil)), nil))
	)
end

macros["->"] = function(_, value, ...)
	local fns = { ... }
	for i = 1, #fns do
		local fn = fns[i]
		value = Pair:new(fn[1], Pair:new(value, fn[2]))
	end
	return value
end

return macros
