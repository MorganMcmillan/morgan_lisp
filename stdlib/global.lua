local utils = require("utils")

local isClass = utils.isClass

return {
	["number?"] = function(value)
		return type(value) == "number"
	end,
	["string?"] = function(value)
		return type(value) == "string"
	end,
	["boolean?"] = function(value)
		return type(value) == "boolean"
	end,
	["nil?"] = function(value)
		return value == nil
	end,
	pprint = require("pprint"),
	["true"] = true,
	["false"] = false,
	["symbol?"] = function(value)
		return isClass(value, "Symbol")
	end,
}
