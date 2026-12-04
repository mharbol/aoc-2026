local M = {}

local function checkSeqSzIdx(sz, idx, line)
    local ch = '?'
    while idx <= #line do
        local line_char <const> = line:sub(idx, idx)
        if '?' ~= line_char then
            if '?' == ch then
                ch = line_char
            elseif line_char ~= ch then
                return false
            end
        end
        idx = idx + sz
    end
    return true
end

local function checkSeqSz(sz, line)
    for idx = 1, sz do
        if not checkSeqSzIdx(sz, idx, line) then
            return false
        end
    end
    return true
end

local function minSeqSz(line)
    local sz = 1
    while not checkSeqSz(sz, line) do
        sz = sz + 1
    end
    return sz
end

--- Solution to Day 4 part 1
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part1(lines)
    local acc = 0
    for _, line in ipairs(lines) do
        acc = acc + minSeqSz(line)
    end
    return acc
end

--- Solution to Day 4 part 2
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part2(lines)
    return minSeqSz(table.concat(lines))
end

return M
