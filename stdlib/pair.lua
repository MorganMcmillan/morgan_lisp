local Pair = require("Pair")

local function list(item, ...)
	if select("#", ...) == 0 and item == nil then
		return nil
	else
		return Pair:new(item, list(...))
	end
end

local function nth(pair, n)
	if pair == nil then
		return nil
	elseif n == 0 then
		return pair[1]
	else
		return nth(pair[2], n - 1)
	end
end

local function last(pair)
	if pair == nil then
		return nil
	elseif pair[2] == nil then
		return pair[1]
	else
		return last(pair[2])
	end
end

local function butlast(pair)
	if pair == nil or pair[2] == nil then
		return nil
	else
		return Pair:new(pair[1], butlast(pair[2]))
	end
end

local function take(pair, n)
	if pair == nil or n == 0 then
		return nil
	else
		return Pair:new(pair[1], take(pair[2], n - 1))
	end
end

local function takeWhile(pair, predicate)
	if pair == nil or not predicate(pair[1]) then
		return nil
	else
		return Pair:new(pair[1], takeWhile(pair[2], predicate))
	end
end

local function drop(pair, n)
	if pair == nil then
		return nil
	elseif n ~= 0 then
		return drop(pair[2], n - 1)
	else
		return pair
	end
end

local function dropWhile(pair, predicate)
	if pair == nil then
		return nil
	elseif predicate(pair[1]) then
		return dropWhile(pair[2], predicate)
	else
		return pair
	end
end

local function map(pair, fn)
	if pair == nil then
		return
	else
		return Pair:new(fn(pair[1]), map(pair[2], fn))
	end
end

local function filter(pair, predicate)
	if pair == nil then
		return nil
	elseif predicate(pair[1]) then
		return Pair:new(pair[1], filter(pair[2], predicate))
	else
		return filter(pair[2], predicate)
	end
end

local function reduce(pair, acc, fn)
	if pair == nil then
		return acc
	else
		return reduce(pair[2], fn(acc, pair[1]), fn)
	end
end

local function fold(pair, fn)
	if pair == nil then
		return nil
	else
		return reduce(pair[2], pair[1], fn)
	end
end

return {
	list = list,
	cons = function(first, second)
		return Pair:new(first, second)
	end,
	car = function(p)
		return p[1]
	end,
	cdr = function(p)
		return p[2]
	end,
	nth = nth,
	last = last,
	butlast = butlast,
	take = take,
	takeWhile = takeWhile,
	drop = drop,
	dropWhile = dropWhile,
	map = map,
	filter = filter,
	reduce = reduce,
	fold = fold,
}
