-- Note: it may be more efficient to wrap Lambda as a function instead of a class

local Environment = require("Environment")

--- Constructs a new lambda that is callable from both Lisp and Lua.
--- @param env Environment the enclosing environment
--- @param parameters Symbol[] the argument names
--- @param body Pair
--- @return fun(...): any
local function lambda(env, parameters, body)
	return function(...)
		env = Environment:new(env)
		local args = { ... }
		for i = 1, #parameters do
			env.values[parameters[i].name] = args[i]
		end
		return env:evaluate(body)
	end
end

return lambda
