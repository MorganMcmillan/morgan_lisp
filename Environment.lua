--- @class Environment: class
--- @field values table<string, any>
--- @field parent? Environment the parent environment
local Environment = require("class"):extend("Environment")

function Environment:new(parent, values)
	return setmetatable({
		parent = parent,
		values = values or {},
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

function Environment:get(name)
	local value = self.values[name]
	if value == nil and self.parent then
		return self.parent:get(name)
	end
	return value
end

--- Sets a value in this environment or the parent enviornment.
--- Ensures that the value exists in this or any of the parent environments.
function Environment:set(name, value)
	if self.values[name] ~= nil then
		self.values[name] = value
	elseif self.parent then
		self.parent:set(name, value)
	else
		error("Cannot find name '" .. name .. "' in any scope.")
	end
end

function Environment:define(name, value)
	assert(self.values[name] == nil, "Cannot define name '" .. name .. "' multiple times.")
	self.values[name] = value
end

return Environment
