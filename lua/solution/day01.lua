local M = {}

--- Count the frequencies of each ID, sort by value, compute product of first three keys.
---@param lines string[] lines of the problem
---@param sort_func function the sorting comparison function
---@return integer product the product of the first three sorted IDs
local function getSortMulIds(lines, sort_func)
    local ids = {}
    for _, val in ipairs(lines) do
        ids[val] = (ids[val] or 0) + 1
    end
    local kv_list = {}
    for k, v in pairs(ids) do
        table.insert(kv_list, { key = k, value = v })
    end
    table.sort(kv_list, sort_func)
    return math.tointeger(kv_list[1].key) * math.tointeger(kv_list[2].key) * math.tointeger(kv_list[3].key)
end

--- Solution to Day 1 part 1
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part1(lines)
    return getSortMulIds(lines, function(lhs, rhs)
        return lhs.value > rhs.value
    end)
end

--- Solution to Day 1 part 2
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part2(lines)
    return getSortMulIds(lines, function(lhs, rhs)
        return lhs.value < rhs.value
    end)
end

return M
