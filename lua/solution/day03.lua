local M = {}

local function isTree(row, col, lines)
    return '#' == lines[row]:sub(col, col)
end

local function isInBounds(row, col, row_max, col_max)
    return 1 <= row and 1 <= col and row_max >= row and col_max >= col
end

local function isInBoundsTree(row, col, row_max, col_max, lines)
    return isInBounds(row, col, row_max, col_max) and isTree(row, col, lines)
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
    local num_rows <const> = #lines
    local num_cols <const> = #lines[1]
    local count = 0
    for row = 1, num_rows do
        for col = 1, num_cols do
            if isTree(row, col, lines) then
                local add_max <const> = math.min(num_rows - row, num_cols - col)
                for add = 1, add_max do
                    for k = 0, row - 1 do
                        if isInBoundsTree(row - k, col + add, num_rows, num_cols, lines) and
                            isInBoundsTree(row + add, col + k, num_rows, num_cols, lines) and
                            isInBoundsTree(row + add - k, col + add + k, num_rows, num_cols, lines)
                        then
                            count = count + 1
                        end
                    end
                end
            end
        end
    end
    return count
end

return M
