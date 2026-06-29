--- @class Quote: class, Expr
--- @field value Expr
local Quote = require("class"):extend("Quote")

function Quote:new(value)
	return setmetatable({
		value = value,
	}, self)
end

function Quote:evaluate()
	return self.value
end

return Quote
