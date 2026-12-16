local M = {}

local aoc = require('aoc')

local function parseSubAcc(chars)
    local lhs <const> = math.tointeger(chars[3])
    return function(acc) return lhs - acc end
end

local function parseAddAcc(chars)
    local rhs <const> = math.tointeger(chars[5])
    return function(acc) return acc + rhs end
end

local function parseAddSubAcc(chars)
    if '+' == chars[4] then
        return parseAddAcc(chars)
    else
        return parseSubAcc(chars)
    end
end

local function parseLgAcc(chars)
    local op_func = parseAddSubAcc(chars)
    local rhs <const> = math.tointeger(chars[9])
    if '<' == chars[8] then
        return function(acc)
            if acc < rhs then
                return op_func(acc)
            else
                return acc
            end
        end
    else
        return function(acc)
            if acc > rhs then
                return op_func(acc)
            else
                return acc
            end
        end
    end
end

local function parseInstruction(line)
    local chars <const> = aoc.split(line, ' ')
    if 5 == #chars then
        return parseAddSubAcc(chars)
    else
        return parseLgAcc(chars)
    end
end

local function parseLines(lines)
    local operations = {}
    for _, line in ipairs(lines) do
        table.insert(operations, parseInstruction(line))
    end
    return operations
end

--- Solution to Day 11 part 1
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part1(lines)
    local ops <const> = parseLines(lines)
    local acc = 2026
    for _, op in ipairs(ops) do
        acc = op(acc)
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
