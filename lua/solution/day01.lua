local M = {}

--- Solution to Day 1 part 1
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part1(lines)
    local ids = {}
    for _, val in ipairs(lines) do
        ids[val] = (ids[val] or 0) + 1
    end
    local list = {}
    for k, v in pairs(ids) do
        table.insert(list, { key = k, value = v })
    end
    table.sort(list, function(lhs, rhs)
        return lhs.value > rhs.value
    end)
    return math.tointeger(list[1].key) * math.tointeger(list[2].key) * math.tointeger(list[3].key)
end

--- Solution to Day 1 part 2
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part2(lines)
    return "" -- TODO
end

return M
