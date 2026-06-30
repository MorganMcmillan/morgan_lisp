local pprint = require("pprint")
local parse = require("parse")
local runtime = require("stdlib.init")
local Environment = require("Environment")

local filename = arg[1]

local f = assert(io.open(filename, "r"))
local contents = f:read("*a")
f:close()

local env = Environment:new(nil, runtime.env)

print(env:get("define"))

local program = parse(contents, env, runtime.macros)
pprint(program)
for _, statement in ipairs(program) do
	pprint(statement:evaluate(env))
end

print(env:get("foo"))
