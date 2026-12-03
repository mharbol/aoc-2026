local M = {}

---@alias roygbvChar 'r'|'o'|'y'|'g'|'b'|'v' any of the characters in 'roygbv'

--- The base roygbv repeated pattern
---@type string
local ROYGBV <const> = 'roygbv'

---@type integer
local NUM_CHARS <const> = #ROYGBV

--- Associate characters with their indices
---@type table<roygbvChar, integer>
local roygbv_table = {}
for idx = 1, NUM_CHARS do
    roygbv_table[ROYGBV:sub(idx, idx)] = idx
end

--- Get roygbv index from a char
---@param char roygbvChar the character
---@return integer the index
local function roygbvToIdx(char)
    return roygbv_table[char]
end

--- Get roygbv char from an index
---@param idx integer the character
---@return roygbvChar char the character
local function idxToRoygbv(idx)
    return ROYGBV:sub(idx, idx)
end

--- Calculate the distance in roygbv from the start to the end
--- @param start_char roygbvChar the starting character
--- @param end_char roygbvChar the ending character
--- @return integer distance the distance travelled
local function roygbvDistance(start_char, end_char)
    local distance = (roygbvToIdx(end_char) - roygbvToIdx(start_char)) % NUM_CHARS
    if 0 ~= distance then
        return distance
    else
        return NUM_CHARS
    end
end

--- Run the robot waypoint program
---@param program string the roygbv program
---@return integer distance the distance the robot travels
local function runProgram(program)
    local curr_roygbv_idx = 1
    local distance = 0
    for idx = 1, #program do
        local step = roygbvDistance(idxToRoygbv(curr_roygbv_idx), program:sub(idx, idx))
        curr_roygbv_idx = (curr_roygbv_idx + step) % NUM_CHARS
        if 0 == curr_roygbv_idx then
            curr_roygbv_idx = NUM_CHARS
        end
        distance = distance + step
    end
    return distance
end

--- Solution to Day 2 part 1
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part1(lines)
    return runProgram(lines[1])
end

--- Solution to Day 2 part 2
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part2(lines)
    return "" -- TODO
end

return M
