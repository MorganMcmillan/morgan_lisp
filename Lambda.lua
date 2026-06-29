-- Note: it may be more efficient to wrap Lambda as a function instead of a class

local Environment = require("Environment")
local listToArray = require("Pair").toArray

--- @class Lambda: class, Expr
--- @field environment Environment the environment of this function
--- @field parameters string[]
--- @field body Pair
local Lambda = require("class"):extend("Quote")

--- @param env Environment the parent environment
--- @param paramsList? Pair the arguments as a linked list of symbols.
--- @param body Pair
function Lambda:new(env, paramsList, body)
	return setmetatable({
		environment = Environment:new(env),
		parameters = listToArray(paramsList),
		body = body,
	}, self)
end

function Lambda:evaluate()
	-- Safeguard in case lambda is somehow invoked
	-- Even though that SHOULD be impossible
	return self
end

function Lambda:__call(...)
	local args = { ... }
	local parameters = self.parameters
	local env = self.environment
	for i = 1, #parameters do
		env.values[parameters[i]] = args[i]
	end
	return self.body
end

return Lambda
