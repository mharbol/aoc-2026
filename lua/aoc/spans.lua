local M = {}

--- Span
---@class span
---@field start integer the inclusive start of the span
---@field stop integer the inclusive end of the span
---@operator len: integer
local span = {}
span.__index = span

---@diagnostic disable-next-line
span.__type = 'span'

local raw_type = type
--- Returns the type of its only argument, coded as a string.
--- The possible results of this function are `"nil"` (a string, not the value `nil`),
--- `"number"`, `"string"`, `"boolean"`, `"table"`, `"function"`, `"thread"`, `"userdata"`,
--- `"span"`, and `"spanset"`.
---@param obj any
---@return string # the type
local function type(obj)
    local mt = getmetatable(obj)
    if mt and mt.__type then
        return mt.__type
    else
        return raw_type(obj)
    end
end

--- Create a new span instance.
---@param start integer the inclusive start of this span
---@param stop? integer the inclusive end of this span
---@return span # the new span instance
function span.new(start, stop)
    local self = setmetatable({ start = start, stop = stop or start }, span)
    assert(self.start <= self.stop,
        'Start value must be less than or equal to end value. start: ' .. self.start .. ' stop: ' .. self.stop)
    return self
end

--- Check equality between two spans
---@param rhs span the right hand side span to compare against
---@return boolean # true if spans equal, otherwise false
function span:__eq(rhs)
    return self.start == rhs.start and self.stop == rhs.stop
end

--- Check if this span is less than the other, first by start then by stop.
---@param rhs span the right hand side of the operatio
---@return boolean # true if this span is less than rhs, otherwise false
function span:__lt(rhs)
    if self.start < rhs.start then
        return true
    elseif self.start == rhs.start then
        return self.stop < rhs.stop
    else
        return false
    end
end

--- Check if this span is less than or equal to the other, first by start then by stop.
---@param rhs span the right hand side of the operatio
---@return boolean # true if this span is less than rhs, otherwise false
---@diagnostic disable-next-line
function span:__le(rhs)
    return self == rhs or self < rhs
end

--- Compute the length of this span
---@param self span
---@return integer # the length
function span.__len(self)
    return self.stop - self.start + 1
end

--- Combine two spans
---@param self span
---@param rhs span
---@return span
---@return span?
function span.combine(self, rhs)
    local left, right
    if self < rhs then
        left, right = self, rhs
    else
        left, right = rhs, self
    end
    if left.stop < right.start and left.stop + 1 ~= right.start then
        return span.new(left.start, left.stop), span.new(right.start, right.stop)
    elseif right.stop >= left.stop or left.stop + 1 == right.start then
        return span.new(left.start, math.max(right.stop, left.stop))
    else
        return span.new(left.start, left.stop)
    end
end

---@diagnostic disable-next-line
function span:__tostring()
    return '[' .. self.start .. ',' .. self.stop .. ']'
end

function span:__concat(rhs)
    return tostring(self) .. tostring(rhs)
end

M.span = span

--[[
-- Tests for span and spanset:
--]]
-- span creation
local s = span.new(3, 7)
assert(3 == s.start and 7 == s.stop)

s = span.new(1)
assert(1 == s.start and 1 == s.stop)

local success = pcall(span.new, 5, 4)
assert(not success)
success = pcall(span.new)
assert(not success)

-- span comparison
assert(span.new(3) < span.new(3, 5))
assert(span.new(1, 6) < span.new(2, 4))
assert(not (span.new(1, 6) > span.new(2, 4)))
assert(span.new(3, 4) < span.new(3, 5))
assert(not (span.new(3, 4) > span.new(3, 5)))
assert(span.new(3, 4) ~= span.new(3, 5))
assert(span.new(3, 6) > span.new(3, 5))
assert(not (span.new(3, 6) < span.new(3, 5)))
assert(span.new(3, 6) <= span.new(4, 5))
assert(not (span.new(3, 6) >= span.new(4, 5)))
assert(span.new(3, 400) <= span.new(4, 5))
assert(not (span.new(3, 400) >= span.new(4, 5)))
assert(span.new(3, 4) <= span.new(3, 4))
assert(span.new(3, 4) >= span.new(3, 4))
assert(span.new(3, 4) == span.new(3, 4))
assert(not (span.new(3, 4) ~= span.new(3, 4)))

-- tostring and type
assert('[3,3]' == tostring(span.new(3)))
assert('[3,6]' == tostring(span.new(3, 6)))
assert('span' == type(span.new(1)))
assert('number' == type(1))

-- span size
assert(1 == #span.new(4))
assert(2 == #span.new(4, 5))
assert(2 == #span.new(4, 5))
assert(209275799221 == #span.new(26452573676, 235728372896))

-- span combination
-- tests the following cases
--
--     1 2 3 4 5 6 7 8 9
-- l : 1---------6          -- the base "left" for testing
-- r1:   2---4              -- fully enclosed by l: [1,6]+[2,4]->[1,6]
-- r2:     3---------8      -- l covers r start, r stop extends past: [1,6]+[3,8]->[1,8]
-- r3:       4---6          -- l covers r completely, r stops at l stop: [1,6]+[4,6]->[1,6]
-- r4: 1---------6          -- l == r: [1,6]+[1,6]->[1,6]
-- r5:           6---8      -- l covers r start only: [1,6]+[6,8]->[1,8]
-- r6:               8-9    -- l and r totally separate: [1,6]+[8,9]->[1,6],[8,9]
-- r7:             7---9    -- l and r separate but differ by 1: [1,6]+[7,9]->[1,9]

local l = span.new(1, 6)
local r1 = span.new(2, 4)
local r2 = span.new(3, 8)
local r3 = span.new(4, 6)
local r4 = span.new(1, 6)
local r5 = span.new(6, 8)
local r6 = span.new(8, 9)
local r7 = span.new(7, 9)

assert(span.new(1, 6) == l:combine(r1))
assert(span.new(1, 6) == r1:combine(l))
assert(span.new(1, 8) == l:combine(r2))
assert(span.new(1, 8) == r2:combine(l))
assert(span.new(1, 6) == l:combine(r3))
assert(span.new(1, 6) == r3:combine(l))
assert(span.new(1, 6) == l:combine(r4))
assert(span.new(1, 6) == r4:combine(l))
assert(span.new(1, 8) == l:combine(r5))
assert(span.new(1, 8) == r5:combine(l))
assert(span.new(1, 6), span.new(8, 9) == l:combine(r6))
assert(span.new(1, 6), span.new(8, 9) == r6:combine(l))
assert(span.new(1, 9) == l:combine(r7))
assert(span.new(1, 9) == r7:combine(l))
assert(span.new(4, 9) == r3:combine(r7))
assert(span.new(4, 9) == r7:combine(r3))

return M
