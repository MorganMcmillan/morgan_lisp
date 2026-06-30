local Pair = require("Pair")
local Symbol = require("Symbol")
local isClass = require("utils").isClass

local sub = string.sub
local listFromArray = Pair.fromArray

--- Converts a string of characters into a set
--- @param s string
--- @return table<string, true>
local function makeCharSet(s)
	local set = {}
	for i = 1, #s do
		set[sub(s, i, i)] = true
	end
	return set
end

local whitespace = makeCharSet(" \t\r\n,")
local newline = makeCharSet("\r\n")

local sSymbolStarter = "aAbBcCdDeEfFgGhHiIjJkKlLmMnNoOpPqQrRsStTuUvVwWxXyYzZ!@#$%^&*_-+=<>/"
local symbolStarter = makeCharSet(sSymbolStarter)
local symbol = makeCharSet(sSymbolStarter .. "1234567890?!")

local numberStarter = makeCharSet("0123456789")
local number = makeCharSet("0123456789")
-- charSets.hexDigit = makeCharSet("0123456789aAbBcCdDeEfF")

-- not dealing with full string parsing for this one
local nonString = makeCharSet('"')

local function takeWhile(i, src, charset)
	local init = i
	while charset[sub(src, i, i)] do
		i = i + 1
	end
	return sub(src, init, i - 1), i
end

local function skipUntil(i, src, charset)
	while not charset[sub(src, i, i)] do
		i = i + 1
	end
	return i
end

local function parseSExpression(i, src, env, macros)
	local expressions = {}
	while sub(src, i, i) ~= ")" do
		expressions[#expressions + 1], i = parseAny(i, src, env, macros)
	end
	return expressions, i + 1
end

local function parseSymbol(i, src)
	local name
	name, i = takeWhile(i, src, symbol)
	return Symbol:new(name), i
end

local function parseNumber(i, src)
	local digits
	digits, i = takeWhile(i, src, number)
	return tonumber(digits), i
end

local function parseString(i, src)
	local init = i
	while sub(src, i, i) ~= '"' do
		i = i + 1
	end
	return sub(src, init, i - 1), i + 1
end

local function parseQuote(i, src)
	local value
	value, i = parseAny(i, src)
	return Pair:new(Symbol:new("quote"), Pair:new(value, nil)), i
end

---@diagnostic disable-next-line: lowercase-global
function parseAny(i, src, env, macros)
	local c = sub(src, i, i)
	if whitespace[c] then
		_, i = takeWhile(i, src, whitespace)
		return nil, i
	elseif c == ";" then
		i = skipUntil(i, src, newline)
		return nil, i + 1
	elseif c == "(" then
		i = i + 1
		local expr
		expr, i = parseSExpression(i, src, env, macros)
		--- @type Symbol
		local firstExpr = expr[1]
		if env and isClass(firstExpr, "Symbol") then
			local macro = macros[firstExpr.name]
			if macro then
				return macro(env, unpack(expr, 2)), i
			end
		end
		local l = listFromArray(expr)
		return l, i
	elseif symbolStarter[c] then
		return parseSymbol(i, src)
	elseif numberStarter[c] then
		return parseNumber(i, src)
	elseif c == '"' then
		i = i + 1
		return parseString(i, src)
	elseif c == "'" then
		i = i + 1
		return parseQuote(i, src)
	end
	if c == "" then
		c = "EOF"
	end
	error("Unrecognized character: '" .. c .. "'.")
end

--- @param src string
--- @param env Environment
--- @param macros table<string, fun(Environment, ...)>
local function parse(src, env, macros)
	local i = 1
	local len = #src
	local value = nil
	local sExpressions = {}
	while i <= len do
		value, i = parseAny(i, src, env, macros)
		sExpressions[#sExpressions + 1] = value
	end

	return sExpressions
end

return parse
