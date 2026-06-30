local floor = math.floor

return {
	["integer?"] = function(i)
		return i == floor(i)
	end,
	["pos?"] = function(i)
		return i >= 0
	end,
	["neg?"] = function(i)
		return i < 0
	end,
	["even?"] = function(i)
		return i % 2 == 0
	end,
	["odd?"] = function(i)
		return i % 2 ~= 0
	end,
	["divisible-by?"] = function(num, denom)
		return num % denom == 0
	end,
	["inc"] = function(i)
		return i + 1
	end,
	["dec"] = function(i)
		return i - 1
	end,
}
