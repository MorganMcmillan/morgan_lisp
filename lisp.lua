local pprint = require("pprint")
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
		local statement = parse(input, runtimeEnv, runtime.macros)
		local result = statement[1]:evaluate(runtimeEnv)
		pprint(result)

		input = io.read()
	end
end
