local M = {}

local aoc = require('aoc')

local function parseForwardOperation(chars)
    if '+' == chars[4] then
        local rhs <const> = math.tointeger(chars[5])
        return function(acc) return acc + rhs end
    else
        local lhs <const> = math.tointeger(chars[3])
        return function(acc) return lhs - acc end
    end
end

local function parseCondition(chars)
    local rhs <const> = math.tointeger(chars[9])
    if '<' == chars[8] then
        return function(acc) return acc < rhs end
    else
        return function(acc) return acc > rhs end
    end
end

local function parseForwardInstruction(line)
    local chars <const> = aoc.split(line, ' ')
    local forward_func <const> = parseForwardOperation(chars)
    if 5 == #chars then
        return forward_func
    else
        local condition <const> = parseCondition(chars)
        return function(acc)
            if condition(acc) then
                return forward_func(acc)
            else
                return acc
            end
        end
    end
end

local function parseForwardLines(lines)
    local operations = {}
    for _, line in ipairs(lines) do
        table.insert(operations, parseForwardInstruction(line))
    end
    return operations
end

--- Solution to Day 11 part 1
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part1(lines)
    local acc = 2026
    for _, fwd_op in ipairs(parseForwardLines(lines)) do
        acc = fwd_op(acc)
    end
    return acc
end

--- Solution to Day 11 part 2
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part2(lines)
    return "" -- TODO
end

return M
