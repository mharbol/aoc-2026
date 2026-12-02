local M = {}

local ROYGBV <const> = 'roygbv'
local NUM_CHARS <const> = #ROYGBV
local roygbv_table = {}
for idx = 1, NUM_CHARS do
    roygbv_table[ROYGBV:sub(idx, idx)] = idx
end

local function roygbvToIdx(char)
    return roygbv_table[char]
end

local function idxToRoygbv(idx)
    return ROYGBV:sub(idx, idx)
end

local function calcCharDistance(start_char, end_char)
    local distance = (roygbvToIdx(end_char) - roygbvToIdx(start_char)) % NUM_CHARS
    if 0 ~= distance then
        return distance
    else
        return NUM_CHARS
    end
end

--- Solution to Day 2 part 1
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part1(lines)
    local program <const> = lines[1]
    local curr_roygbv_idx = 1
    local distance = 0
    for idx = 1, #program do
        local step = calcCharDistance(idxToRoygbv(curr_roygbv_idx), program:sub(idx, idx))
        curr_roygbv_idx = (curr_roygbv_idx + step) % NUM_CHARS
        if 0 == curr_roygbv_idx then
            curr_roygbv_idx = NUM_CHARS
        end
        distance = distance + step
    end
    return distance
end

--- Solution to Day 2 part 2
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part2(lines)
    return "" -- TODO
end

return M
