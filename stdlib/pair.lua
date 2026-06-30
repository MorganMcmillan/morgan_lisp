local Pair = require("Pair")

local function list(item, ...)
	if select("#", ...) == 0 and item == nil then
		return nil
	else
		return Pair:new(item, list(...))
	end
end

local function doRepeat(n, item)
	if n == 0 then
		return nil
	else
		return Pair:new(item, doRepeat(n - 1, item))
	end
end

local function repeatedly(n, fn)
	if n == 0 then
		return nil
	else
		return Pair:new(fn(), repeatedly(n - 1, fn))
	end
end

local function range(i, last, step)
	if i > last then
		return nil
	else
	end
	return Pair:new(i, range(i + step, last, step))
end

local function rangeReverse(i, last, step)
	if i < last then
		return nil
	else
		return Pair:new(i, range(i + step, last, step))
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
		return nil
	else
		return Pair:new(fn(pair[1]), map(pair[2], fn))
	end
end

local function forEach(pair, fn)
	if pair == nil then
		return nil
	else
		fn(pair[1])
		return forEach(pair[2], fn)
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

local function len(pair, count)
	if pair == nil then
		return count
	else
		return len(pair[2], count + 1)
	end
end

local function reverse(pair, acc)
	if pair == nil then
		return nil
	else
		return reverse(pair[2], Pair:new(pair[1], acc))
	end
end

local function append(pair1, pair2)
	if pair1 == nil then
		return pair2
	else
		return Pair:new(pair1[1], append(pair1[2], pair2))
	end
end

local function isEmpty(pair)
	return pair ~= nil and pair[1] == nil and pair[2] == nil
end

local function any(pair, predicate)
	if pair == nil then
		return false
	elseif predicate(pair[1]) then
		return true
	else
		return any(pair[2], predicate)
	end
end

local function all(pair, predicate)
	if pair == nil then
		return true
	elseif not predicate(pair[1]) then
		return false
	else
		return all(pair[2], predicate)
	end
end

local function isEqual(pair1, pair2)
	if pair1 == nil then
		if pair2 == nil then
			return true
		else
			return false
		end
	elseif pair2 == nil then
		return false
	elseif pair1[1] == pair2[1] then
		return isEqual(pair1[2], pair2[2])
	end
end

local function compare(pair1, pair2)
	if pair1 == nil then
		if pair2 == nil then
			return 0
		else
			return -1
		end
	elseif pair2 == nil then
		return 1
	else
		return compare(pair1[2], pair2[2])
	end
end

return {
	list = list,
	cons = function(first, second)
		return Pair:new(first, second)
	end,
	["repeat"] = doRepeat,
	repeatedly = repeatedly,
	range = function(first, last, step)
		if last == nil then
			last = first
			first = 0
		end

		step = step or 1
		if step < 0 then
			return rangeReverse(first, last, step)
		else
			return range(first, last, step)
		end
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
	["take-while"] = takeWhile,
	drop = drop,
	["drop-while"] = dropWhile,
	map = map,
	["for-each"] = forEach,
	filter = filter,
	reduce = reduce,
	fold = fold,
	len = function(pair)
		return len(pair, 0)
	end,
	reverse = function(pair)
		return reverse(pair, Pair:new())
	end,
	append = append,
	["pair?"] = function(value)
		-- TODO: replace with a utility `isClass`
		return type(value) == "table" and value.__name == "Pair"
	end,
	["empty?"] = isEmpty,
	["any?"] = any,
	["all?"] = all,
	["pair-equal?"] = isEqual,
	["pair-cmp"] = compare,
}
