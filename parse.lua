local Pair = require("Pair")
local Symbol = require("Symbol")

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

local sSymbolStarter = "aAbBcCdDeEfFgGhHiIjJkKlLmMnNoOpPqQrRsStTuUvVwWxXyYzZ_"
local symbolStarter = makeCharSet(sSymbolStarter)
local symbol = makeCharSet(sSymbolStarter .. "1234567890-?!")

local numberStarter = makeCharSet("123456789")
local number = makeCharSet("0123456789")
-- charSets.hexDigit = makeCharSet("0123456789aAbBcCdDeEfF")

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

local function parseSExpression(i, src)
	local expressions = {}
	while sub(src, i, i) ~= ")" do
		expressions[#expressions + 1], i = parseAny()
	end
	return expressions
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
	--TODO:
end

local function parseQuote(i, src)
	local value
	local c = sub(src, i, i)
	if c == "(" then
		i = i + 1
		value, i = parseSExpression(i, src)
		value = listFromArray(value)
	elseif symbolStarter[c] then
		value, i = parseSymbol(i, src)
	elseif numberStarter[c] then
		value, i = parseNumber(i, src)
	elseif c == '"' then
		i = i + 1
		value, i = parseString(i, src)
	end
	return Pair:new(Symbol:new("quote"), Pair:new(value, nil)), i
end

---@diagnostic disable-next-line: lowercase-global
function parseAny(i, src, env, macros)
	local c = sub(src, i, i)
	if whitespace[c] then
		_, i = takeWhile(src, i, whitespace)
		return nil, i
	elseif c == ";" then
		i = skipUntil(src, i, newline)
		return nil, i
	elseif c == "(" then
		i = i + 1
		local expr
		expr, i = parseSExpression(i, src)
		local macro = macros[expr[1]]
		if macro then
			return macro(env, unpack(expr, 2)), i
		end
		return listFromArray(expr)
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
		---@diagnostic disable-next-line: cast-local-type
		value, i = parseAny(i, src, env, macros)
		sExpressions[#sExpressions + 1] = value
	end

	return value
end

return parse
