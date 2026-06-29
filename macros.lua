-- Macros are function-like forms that are evaluated at compile-time.
-- After all forms are parsed, a "form reader" evaluates each form according to certain rules

local Quote = require("Quote")
local Pair = require("Pair")
local Symbol = require("Symbol")

return {
	["quote"] = function(value)
		return Quote:new(value)
	end,
	["if"] = function(branches)
		local cond = branches[1]
		local trueBranch = assert(branches[2], "`if` must contain a true branch")[1]
		local falseBranch = nil
		if branches[2][2] then
			falseBranch = branches[2][2][1]
		end

		return Pair:new(
			Symbol:new("cond"),
			Pair:new(Pair:new(cond, trueBranch), Pair:new(Symbol:new("else"), falseBranch))
		)
	end,
}
