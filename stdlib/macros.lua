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

macros["if"] = function(_, branches)
	local cond = branches[1]
	local trueBranch = assert(branches[2], "`if` must contain a true branch")[1]
	local falseBranch = nil
	if branches[2][2] then
		falseBranch = branches[2][2][1]
	end

	return Pair:new(Symbol:new("cond"), Pair:new(Pair:new(cond, trueBranch), Pair:new(Symbol:new("else"), falseBranch)))
end

macros["->"] = function(_, value, fns)
	while fns ~= nil do
		local fn = fns[1]
		value = Pair:new(fn[1], Pair:new(value, fn[2]))
		fns = fns[2]
	end
	return value
end

return macros
