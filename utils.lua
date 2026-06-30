local function isClass(value, t)
	return type(value) == "table" and value.__name == t
end

local function assertIsClass(value, t, message)
	assert(isClass(value, t), message)
end

return {
	isClass = isClass,
	assertIsClass = assertIsClass,
}
