local parse = require("parse")
local runtime = require("stdlib.init")
local Environment = require("Environment")

local filename = arg[1]

local globalEnv = Environment:new(nil, _G)
local runtimeEnv = Environment:new(globalEnv, runtime.env)

if filename then
	local f = assert(io.open(filename, "r"))
	local contents = f:read("*a")
	f:close()

	local program = parse(contents, runtimeEnv, runtime.macros)
	for _, statement in ipairs(program) do
		statement:evaluate(runtimeEnv)
	end
else
	-- Enter REPL
	print("Type .q to exit.")
	local input = io.read()
	while input ~= ".q" do
		local ok, statement = pcall(parse, input, runtimeEnv, runtime.macros)
		if ok then
			local ok, result = pcall(runtimeEnv.evaluate, runtimeEnv, statement[1])
			if ok then
				print(result)
			else
				print("Runtime error:", result)
			end
		else
			print("Parse error:", statement)
		end

		input = io.read()
	end
end
