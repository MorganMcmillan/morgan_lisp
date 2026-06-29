--- @class Symbol: Expr
--- @field name string
local Symbol = {}

function Symbol:new(name)
	return setmetatable({
		name = name,
	}, self)
end

function Symbol:evaluate(env)
	return env[self.name]
end
