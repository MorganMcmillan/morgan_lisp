local function hasMetamethod(t, metamethod)
	local mt = getmetatable(t)
	if not mt then
		return false
	end
	return mt[metamethod]
end

local rep = string.rep

return {
	["+"] = function(...)
		local args = { ... }
		local sum = 0
		for i = 1, #args do
			sum = sum + args[i]
		end
		return sum
	end,
	["-"] = function(a, ...)
		local args = { ... }
		if #args == 0 then
			return a
		end
		for i = 1, #args do
			a = a - args[i]
		end
		return a
	end,
	["*"] = function(...)
		local args = { ... }
		local product = 1
		for i = 1, #args do
			product = product * args[i]
		end
		return product
	end,
	["/"] = function(a, ...)
		local args = { ... }
		for i = 1, #args do
			a = a / args[i]
		end
		return a
	end,
	["%"] = function(a, b)
		return a % b
	end,
	["++"] = function(a, ...)
		local args = { ... }
		if type(a) == "table" and not hasMetamethod(a, "__concat") then
			local out = {}
			for i = 1, #a do
				out[i] = a[i]
			end
			for i = 1, #args do
				local arg = args[i]
				for j = 1, #arg do
					out[#out + 1] = arg[j]
				end
			end
			return out
		else
			for i = 1, #args do
				a = a .. args[i]
			end
			return a
		end
	end,
	["**"] = function(a, n)
		if type(a) == "table" then
			local out = {}
			for _ = 1, n do
				for j = 1, #a do
					out[#out + 1] = a[j]
				end
			end
		else
			return rep(a, n)
		end
	end,
	["#"] = function(a)
		return #a
	end,
	["^"] = function(a, b)
		return a ^ b
	end,
	-- Comparason operators
	["="] = function(a, b)
		return a == b
	end,
	["not="] = function(a, b)
		return a ~= b
	end,
	["<"] = function(a, b)
		return a < b
	end,
	["<="] = function(a, b)
		return a <= b
	end,
	[">"] = function(a, b)
		return a > b
	end,
	[">="] = function(a, b)
		return a >= b
	end,
	-- Note: `and` and `or` are implemented as builtins so they can have lazy evaluation\
	["not"] = function(a)
		return not a
	end,
}
