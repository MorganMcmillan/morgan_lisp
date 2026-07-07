local lambda = require("lambda")
local Pair = require("Pair")
local utils = require("utils")

local listToArray = Pair.toArray
local arrayToList = Pair.fromArray
local isClass = utils.isClass
local assertIsClass = utils.assertIsClass

--- @class Builtin: class
--- @field fn fun(Environment, ...)
local Builtin = require("class"):extend("Builtin")

function Builtin:new(fn)
	return setmetatable({ fn = fn }, self)
end

local builtins = {
	cond = function(env, ...)
		local branches = { ... }
		for i = 1, #branches do
			local branch = branches[i]
			if env:evaluate(branch[1]) then
				return env:evaluate(branch[2][1])
			end
		end
	end,
	["set!"] = function(env, symbol, value)
		assertIsClass(symbol, "Symbol", "Expected first argument of 'set!' to be a symbol.")
		env:set(symbol.name, value)
	end,
	define = function(env, name, value)
		if isClass(name, "Pair") then
			-- define function
			local params = listToArray(name[2])
			value = lambda(env, params, value)
			return env:define(name[1].name, value)
		elseif isClass(name, "Symbol") then
			return env:define(name.name, env:evaluate(value))
		else
			error(
				"Expected first argument of 'define' to be either a symbol or a list of a function name and arguments."
			)
		end
	end,
	lambda = function(env, paramsList, body)
		return lambda(env, listToArray(paramsList), body)
	end,
	let = function(env, nameValues, body)
		local names = {}
		local values = {}
		local i = 1
		while nameValues ~= nil do
			local nameValue = nameValues[1]
			names[i] = nameValue[1]
			values[i] = nameValue[2][1]
			nameValues = nameValues[2]
			i = i + 1
		end

		local lambdaBody = lambda(env, names, body)
		local args = arrayToList(values)
		return Pair:new(lambdaBody, args)
	end,
	["do"] = function(env, ...)
		local exprs = { ... }
		local len = #exprs
		for i = 1, len - 1 do
			env:evaluate(exprs[i])
		end
		return env:evaluate(exprs[len])
	end,
	quote = function(_, value)
		return value
	end,
	["and"] = function(...)
		local args = { ... }
		local result = true
		for i = 1, #args do
			result = result and args[i]
		end
		return result
	end,
	["or"] = function(...)
		local args = { ... }
		local result = false
		for i = 1, #args do
			result = result or args[i]
		end
		return result
	end,
}

for name, builtin in pairs(builtins) do
	---@diagnostic disable-next-line: assign-type-mismatch
	builtins[name] = Builtin:new(builtin)
end

return builtins
