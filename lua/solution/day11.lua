local M = {}

local aoc = require('aoc')

--- Parse the condition which activates this line. If there is no condition, then it defaults to true.
---@param tokens string[] the tokens of this input line
---@return fun(acc: integer): boolean # returns true if the condition is met, otherwise false
local function parseCondition(tokens)
    if 5 == #tokens then -- no condition case
        ---@diagnostic disable-next-line: unused-local
        return function(acc) return true end
    else
        local rhs <const> = math.tointeger(tokens[9])
        if '<' == tokens[8] then
            return function(acc) return acc < rhs end
        else
            return function(acc) return acc > rhs end
        end
    end
end

--- Parse the forward operation this line specifies.
---@param tokens string[] the tokens of this input line
---@return fun(acc: integer): integer # returns the result of the operation
local function parseForwardOperation(tokens)
    if '+' == tokens[4] then
        local rhs <const> = math.tointeger(tokens[5])
        return function(acc) return acc + rhs end
    else
        local lhs <const> = math.tointeger(tokens[3])
        return function(acc) return lhs - acc end
    end
end

--- Parse the line of the input to its corresponding direct instruction
---@param line string the line of the input
---@return fun(acc: integer): integer # function representing the forward result for this line
local function parseForwardInstruction(line)
    local tokens <const> = aoc.split(line, ' ')
    local forward_op <const> = parseForwardOperation(tokens)
    local condition <const> = parseCondition(tokens)
    return function(acc)
        if condition(acc) then
            return forward_op(acc)
        else
            return acc
        end
    end
end

--- Solution to Day 11 part 1
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part1(lines)
    local acc = 2026
    for _, line in ipairs(lines) do
        acc = parseForwardInstruction(line)(acc)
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
