local M = {}

---@alias roygbvChar 'r'|'o'|'y'|'g'|'b'|'v' any of the characters in 'roygbv'

--- The base roygbv repeated pattern
---@type string
local ROYGBV <const> = 'roygbv'

--- The number of characters in 'roygbv' (6)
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
---@param idx integer the character index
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

--- Get the next best character to go to after exhausting the current one
--- @param curr_char roygbvChar
--- @param available_chars table<roygbvChar, integer> table mapping available chars to their current counts
--- @return roygbvChar best_char the best charater
--- @return integer best_dist the distance travelled to that character
local function bestNextRoygbv(curr_char, available_chars)
    local best_char = 'r'
    local best_dist = -1
    for ch, _ in pairs(available_chars) do
        local calc_dist <const> = roygbvDistance(curr_char, ch)
        if calc_dist > best_dist then
            best_char = ch
            best_dist = calc_dist
        end
    end
    return best_char, best_dist
end

--- Get the size of a table
--- @param tab table a key-value table
--- @return integer size the size of the table
local function kvTableSize(tab)
    local c = 0
    for _ in pairs(tab) do
        c = c + 1
    end
    return c
end

--- Solution to Day 2 part 1
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part1(lines)
    local program <const> = lines[1]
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

--- Solution to Day 2 part 2
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part2(lines)
    local program <const> = lines[1]
    local char_counts = {}
    local distance = 0

    for idx = 1, #program do
        local ch <const> = program:sub(idx, idx)
        char_counts[ch] = (char_counts[ch] or 0) + 1
    end

    local curr_char = 'r'
    while kvTableSize(char_counts) > 0 do
        local char, dist = bestNextRoygbv(curr_char, char_counts)
        curr_char = char
        distance = distance + dist + NUM_CHARS * (char_counts[curr_char] - 1)
        char_counts[curr_char] = nil
    end

    return distance
end

return M
