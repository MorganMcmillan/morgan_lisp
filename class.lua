-- Lua doesn't natively support OOP, so it needs to be programmed in manually using language constructs

---@class class
---@field name string
---@field super class
---@field __extend fun(self, subclass: class) called whenever the class is extended
---@field init fun(self, ...)
local class = {
    name = "class",
    init = function() end,
    __extend = function() end
}

function class:__tostring()
    return "class '" .. self.name .. "'"
end

--- Extends a base class
--- @generic T
--- @param self T | class
--- @return T
function class:extend(name)
    local heir = {}

    -- Copy all methods
    for k, v in next, self do
        heir[k] = v
    end

    heir.name = name
    heir.__index = heir
    heir.super = self

    self:__extend(heir)

    return heir
end

---Applies a mixin to the class, allowing code reuse without inheritance
---@param mixin table
---@return self
function class:with(mixin)
    for k, f in next, mixin do
        self[k] = f
    end
    return self
end

--- Create a new instance of this class, calling `init` with parameters if it exists
--- @generic T
--- @param self T | class
--- @return T
function class:new(...)
    local instance = setmetatable({}, self)
    self.init(instance, ...)
    return instance
end

--- Create a new instance of this class without calling `init`
--- @generic T
--- @param self T | class
--- @param object? T
--- @return self
function class:create(object)
    return setmetatable(object or {}, self)
end

class.cast = setmetatable

return class
