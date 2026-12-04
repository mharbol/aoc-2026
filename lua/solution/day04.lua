local M = {}

--- Check that an index of a sequence matches to the same character at each part of the barcode
---@param sz integer size of the sequence under test
---@param idx integer index in the sequence to test
---@param line string the barcode to create
---@return boolean # true if all characters in the barcode are the same or wildcards, otherwise false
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

--- Check if a sequence of a given size can create the barcode
---@param sz integer the size to test
---@param line string the barcode to produce
---@return boolean # true if size works, otherwise false
local function checkSeqSz(sz, line)
    for idx = 1, sz do
        if not checkSeqSzIdx(sz, idx, line) then
            return false
        end
    end
    return true
end

--- Compute the size of the smallest sequence
---@param line string the barcode to print
---@return integer size the size of the minimum sequence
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
