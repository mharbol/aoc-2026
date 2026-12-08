local M = {}

local function split(str, sep)
    local items = {}
    for match in string.gmatch(str, '([^' .. sep .. ']+)') do
        table.insert(items, match)
    end
    return items
end

--- comment
--- @param lines any
--- @return table<string, string>
local function parseGrid(lines)
    local grid = {}
    for _, line in ipairs(lines) do
        local from <const> = line:sub(1, line:find('-', 1, true) - 1)
        local to <const> = split(line:sub(line:find('-', 1, true) + 1, -1), ',')
        if nil == grid[from] then
            grid[from] = {}
        end
        for _, to_val in ipairs(to) do
            grid[from][to_val] = true
            if nil == grid[to_val] then
                grid[to_val] = {}
            end
            grid[to_val][from] = true
        end
    end
    return grid
end

local function getOuterEdge(grid)
    local ret = {}
    for val, adj in pairs(grid) do
        local count = 0
        for _ in pairs(adj) do
            count = count + 1
        end
        if count < 4 then
            table.insert(ret, val)
        end
    end
    return ret
end

local function reduceGrid(grid)
    local outer = getOuterEdge(grid)
    while #outer > 1 do
        for _, the_outer in ipairs(outer) do
            grid[the_outer] = nil
            for val in pairs(grid) do
                grid[val][the_outer] = nil
            end
        end
        outer = getOuterEdge(grid)
    end
end

local function assignCoordinates(coords, grid)
    return false
end

--- Solution to Day 6 part 1
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part1(lines)
    local grid = parseGrid(lines)
    reduceGrid(grid)
    return next(grid) or ""
end

--- Solution to Day 6 part 2
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part2(lines)
    local grid = parseGrid(lines)
    local coords = {}
    coords['11,20'] = '1'
    coords['10,22'] = '2'
    coords['12,20'] = '3'
    assignCoordinates(coords, grid)
    return "" -- TODO
end

return M
