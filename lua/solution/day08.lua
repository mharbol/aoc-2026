local aoc = require('aoc')

local M = {}

--- Get the corresponding index in the seed of the far-flung index we are trying to find
---@param i integer the index in the expanded sequence
---@param k integer the length of the seed
---@return integer # the index of the character in the seed
local function getLowerIndex(i, k)
    if i <= k then
        return i
    else
        local N <const> = math.ceil((math.sqrt(1 + 8 * (i - k)) - 1) / 2)
        local I <const> = k + (N * (N + 1)) // 2
        -- assert((k + (N * (N - 1)) // 2) <= i and i <= I,
        --     "Fail 'I' check: I: " .. I .. ' I_less: ' .. (k + (N * (N - 1)) // 2) .. ' i: ' .. i)
        return getLowerIndex(N + (I - i), k)
    end
end

--- Get an array of all the seed indexes of the password characters
---@param pass_len integer? the length of the password
---@param k integer the size of the seed
---@param start integer? the starting index of the password
---@return integer[] # the indices
local function getPasswordIdxArray(pass_len, k, start)
    local ret_arr = {}
    for i = 0, pass_len - 1 do
        table.insert(ret_arr, getLowerIndex(start + i, k))
    end
    return ret_arr
end

--- Get the password from the given parameters
---@param seed string the seed for the password
---@param pass_start integer? the starting index of the password
---@param pass_len integer? length of the final password
---@return string # the password
local function getPassword(seed, pass_start, pass_len)
    local idxs <const> = getPasswordIdxArray(pass_len, #seed, pass_start)
    local ret_str = ''
    for _, idx in ipairs(idxs) do
        ret_str = ret_str .. seed:sub(idx, idx)
    end
    return ret_str
end

--- Parse the input
---@param lines string[] the given input
---@return string seed the password seed
---@return integer? pass_start when to start the password after expanding the seed
---@return integer? pass_len the length of the final password
local function parseInput(lines)
    local seed <const> = aoc.split(lines[1], ' ')[2]
    local pass_start <const> = math.tointeger(aoc.split(lines[2], ' ')[3])
    local pass_len <const> = math.tointeger(aoc.split(lines[3], ' ')[3])
    return seed, pass_start, pass_len
end

--- Solve the problem
---@param lines string[] the given input
---@param start_add integer how much to add to the password start value
---@return string # the password (solution)
local function solve(lines, start_add)
    local seed <const>, pass_start <const>, pass_len <const> = parseInput(lines)
    return getPassword(seed, pass_start + start_add, pass_len)
end

--- Solution to Day 8 part 1
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part1(lines)
    return solve(lines, 0)
end

--- Solution to Day 8 part 2
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part2(lines)
    return solve(lines, 100000000000000)
end

return M
