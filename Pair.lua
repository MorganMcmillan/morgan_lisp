--- @class Pair: class
--- @field [1] any
--- @field [2] any
local Pair = require("class"):extend("Pair")

--- @param first any
--- @param second any
function Pair:new(first, second)
	-- Note: equivilent to `cons` in lisp
	return self:create({ first, second })
end

--- Converts a linked list of pairs into an array
--- @param list? [any, any[]]
--- @return any[]
local function listToArray(list)
	local out = {}
	while list ~= nil do
		out[#out + 1] = list[1]
		list = list[2]
	end
	return out
end

local function listFromArray(array, i, len)
	if i > len then
		return nil
	end
	return Pair:new(array[i], listFromArray(array, i + 1, len))
end

Pair.toArray = listToArray

function Pair.fromArray(array)
	return listFromArray(array, 1, #array)
end

--- Evaluate as a function call.
function Pair:evaluate(env)
	local fn = env:evaluate(self[1])
	local t = type(fn)

	local function ifaError(thing)
		local firstExpr = self[1]
		local foo
		if type(firstExpr) == "table" and firstExpr.__name == "Symbol" then
			foo = firstExpr.name
		else
			foo = "..."
		end
		error("Expected first expression of s-expression (" .. foo .. ") to be a function, got " .. thing .. ".", 2)
	end

	-- Evaluate as a builtin, meaning arguments are not evaluated
	if t == "table" then
		if fn.__name == "Builtin" then
			local args = listToArray(self[2])
			return fn.fn(env, unpack(args))
		else
			ifaError(fn.__name)
		end
	elseif t ~= "function" then
		ifaError(t)
	end

	local args = listToArray(self[2])
	-- Evaluate arguments
	for i = 1, #args do
		args[i] = env:evaluate(args[i])
	end
	return fn(unpack(args))
end

local concat = table.concat

function Pair:__tostring()
	local array = listToArray(self)
	for i = 1, #array do
		array[i] = tostring(array[i])
	end
	return "(" .. concat(array, " ") .. ")"
end

return Pair
