local Pair = require("class"):extend("Pair")

function Pair:new(first, second)
	-- Note: equivilent to `cons` in lisp
	return self:create({ first, second })
end

--- Converts a linked list into a table
--- @param list [any, any[]]
--- @return any[]
local function listToTable(list)
	local out = {}
	local i = 1
	repeat
		out[i] = list[1]
		list = list[2]
	until list == nil
	return out
end

--- Evaluate as a function call.
function Pair:evaluate(env)
	local fn = env:evaluate(self[1])
	local t = type(fn)
	assert(t == "function", "Expected first THING of s-expression to be a function, got " .. t .. ".")
	local args = listToTable(self[2])
	fn(unpack(args))
end

return Pair
