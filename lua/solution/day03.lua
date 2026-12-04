local M = {}

local function isTree(row, col, lines)
    return lines[row] and '#' == lines[row]:sub(col, col)
end

local function loopAndGetAdd(lines, count_squares)
    local num_rows <const> = #lines
    local num_cols <const> = #lines[1]
    local count = 0
    for row = 1, num_rows do
        for col = 1, num_cols do
            if isTree(row, col, lines) then
                local add_max <const> = math.min(num_rows - row, num_cols - col)
                for add = 1, add_max do
                    count = count + count_squares(row, col, add)
                end
            end
        end
    end
    return count
end

--- Solution to Day 3 part 1
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part1(lines)
    return loopAndGetAdd(lines, function(row, col, add)
        if isTree(row + add, col, lines) and
            isTree(row, col + add, lines) and
            isTree(row + add, col + add, lines) then
            return 1
        else
            return 0
        end
    end)
end

--- Solution to Day 3 part 2
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part2(lines)
    return loopAndGetAdd(lines, function(row, col, add)
        local count = 0
        for k = 0, row - 1 do
            if isTree(row - k, col + add, lines) and
                isTree(row + add, col + k, lines) and
                isTree(row + add - k, col + add + k, lines)
            then
                count = count + 1
            end
        end
        return count
    end)
end

return M
