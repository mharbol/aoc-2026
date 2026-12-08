local aoc = require('aoc')

local M = {}

local function doLocationAt(line_strs, locations)
    local location <const> = line_strs[1]
    local coords <const> = aoc.split(line_strs[#line_strs], ',')
    local x <const> = math.tointeger(coords[1])
    local y <const> = math.tointeger(coords[2])
    locations[location] = { x = x, y = y }
    return true
end

local function doLocationFrom(line_strs, locations)
    local location <const> = line_strs[1]
    local the_from <const> = line_strs[#line_strs]
    local from_coords <const> = locations[the_from]
    if nil == from_coords then
        return false
    else
        local coord_adders <const> = aoc.split(line_strs[3], ',')
        local dx <const> = math.tointeger(coord_adders[1])
        local dy <const> = math.tointeger(coord_adders[2])
        locations[location] = { x = from_coords.x + dx, y = from_coords.y + dy }
        return true
    end
end

local function doLocationBetween(line_strs, locations)
    local location <const> = line_strs[1]
    local between_1 <const> = locations[line_strs[4]]
    local between_2 <const> = locations[line_strs[6]]
    if nil == between_1 or nil == between_2 then
        return false
    else
        locations[location] = { x = (between_1.x + between_2.x) // 2, y = (between_1.y + between_2.y) // 2 }
        return true
    end
end

local function doLocation(line_strs, locations)
    if 'at' == line_strs[3] then
        return doLocationAt(line_strs, locations)
    elseif 'between' == line_strs[3] then
        return doLocationBetween(line_strs, locations)
    elseif 'from' == line_strs[4] then
        return doLocationFrom(line_strs, locations)
    else
        print('AAAAAAHHHHHH!!!!')
        return false
    end
end

local function parseAllLocations(lines)
    local lines_arrs = {}
    for _, line in ipairs(lines) do
        table.insert(lines_arrs, aoc.split(line, ' '))
    end

    local locations = {}
    local old_len = -1
    while old_len ~= #lines_arrs do
        local new_lines = {}
        for _, line_arr in ipairs(lines_arrs) do
            if not doLocation(line_arr, locations) then
                table.insert(new_lines, line_arr)
            end
        end
        old_len = #lines_arrs
        lines_arrs = new_lines
    end
    return locations, lines_arrs
end

--- Solution to Day 7 part 1
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part1(lines)
    local locations = parseAllLocations(lines)
    return locations['SHOVEL'].x .. ',' .. locations['SHOVEL'].y
end

--- Solution to Day 7 part 2
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part2(lines)
    local locations, lines_arrs = parseAllLocations(lines)
    for key, value in pairs(lines_arrs) do
        print(table.concat(value, ' '))
    end
    return "" -- TODO
end

return M
