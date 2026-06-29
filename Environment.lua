--- @class Environment
--- @field values table<string, any>
--- @field parent? Environment the parent environment
local Environment = require("class"):extend("Environment")

function Environment:new(parent)
	return setmetatable({
		parent = parent,
		values = {},
	}, self)
end

--- Evaluates a value
--- @param value Expr | string | number | boolean | nil
--- @return any
function Environment:evaluate(value)
	if type(value) == "table" then
		return value:evaluate(self)
	end
	return value
end
