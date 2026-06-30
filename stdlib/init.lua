local libs = {
	require("stdlib.global"),
	require("stdlib.operators"),
	require("stdlib.numbers"),
	require("stdlib.pair"),
	require("stdlib.builtins"),
	require("stdlib.string"),
	math,
}

local env = {}

for i = 1, #libs do
	local lib = libs[i]
	for k, v in pairs(lib) do
		env[k] = v
	end
end

return {
	env = env,
	macros = require("stdlib.macros"),
}
