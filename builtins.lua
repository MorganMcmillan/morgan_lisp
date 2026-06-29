local Lambda = require("Lambda")

--- @class Builtin: class
--- @field fn fun(Environment, ...)
local Builtin = require("class"):extend("Builtin")

function Builtin:new(fn)
	return setmetatable({ fn = fn }, self)
end

local function isClass(value, t)
	return type(value) == "table" and value.__name == t
end

local function assertIsClass(value, t, message)
	assert(isClass(value, t), message)
end

local builtins = {
	["cond"] = function(env, ...)
		local branches = { ... }
		-- TODO:
	end,
	["set!"] = function(env, symbol, value)
		assertIsClass(symbol, "Symbol", "Expected first argument of 'set!' to be a symbol.")
		env:set(symbol.name, value)
	end,
	["define"] = function(env, name, value)
		if isClass(name, "Pair") then
			-- define function
			local lambda = Lambda:new(env, name[2], value)
			return env:define(name[1].name, lambda)
		elseif isClass(name, "Symbol") then
			return env:define(name.name, value)
		else
			error(
				"Expected first argument of 'define' to be either a symbol or a list of a function name and arguments."
			)
		end
	end,
	["lambda"] = function(env, params, body)
		return Lambda:new(env, params, body)
	end,
}

for name, builtin in pairs(builtins) do
	builtins[name] = Builtin:new(Builtin)
end

return builtins
