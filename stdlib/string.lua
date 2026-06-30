local format = string.format

return {
	["str-repeat"] = string.rep,
	["str-reverse"] = string.reverse,
	byte = string.byte,
	char = string.char,
	["str-find"] = string.find,
	format = format,
	printf = function(fmt, ...)
		print(format(fmt, ...))
	end,
	lower = string.lower,
	upper = string.upper,
	sub = string.sub,
}
