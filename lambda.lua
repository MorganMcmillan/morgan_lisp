-- Note: it may be more efficient to wrap Lambda as a function instead of a class

local Environment = require("Environment")
local pprint = require("pprint")

--- Constructs a new lambda that is callable from both Lisp and Lua.
--- @param env Environment the parent environment
--- @param parameters Symbol[] the argument names
--- @param body Pair
local function lambda(env, parameters, body)
	env = Environment:new(env)

	return function(...)
		local args = { ... }
		print("Calling function")
		pprint(args)
		pprint(parameters)
		for i = 1, #parameters do
			env.values[parameters[i].name] = args[i]
		end
		return env:evaluate(body)
	end
end

return lambda
