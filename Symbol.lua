--- @class Symbol: class, Expr
--- @field name string
local Symbol = require("class"):extend("Symbol")

function Symbol:new(name)
	return setmetatable({
		name = name,
	}, self)
end

function Symbol:evaluate(env)
	return env:get(self.name)
end

return Symbol
