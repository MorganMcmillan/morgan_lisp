local parse = require("parse")
local runtime = require("stdlib")

local filename = arg[1]

local f = assert(io.open(filename, "r"))
local contents = f:read("*a")
f:close()

local program = parse(contents, runtime.env, runtime.macros)
program:evaluate(runtime.env)
