local M = {}

local function split(str, sep)
    local items = {}
    for match in string.gmatch(str, '([^' .. sep .. ']+)') do
        table.insert(items, match)
    end
    return items
end

local function parseOps(operations)
    local funcs = {}
    for _, op in ipairs(operations) do
        if '[oct]' == op then
            table.insert(funcs, function(n)
                return math.tointeger(string.format('%o', n))
            end)
        elseif '[bksp]' == op then
            table.insert(funcs, function(n)
                return n // 10
            end)
        elseif op:find('*', 1, true) ~= nil then
            local mul <const> = op:sub(op:find('*', 1, true) + 1, #op - 1)
            table.insert(funcs, function(n)
                return n * mul
            end)
        elseif op:find('/', 1, true) ~= nil then
            local div <const> = op:sub(op:find('/', 1, true) + 1, #op - 1)
            table.insert(funcs, function(n)
                return n // div
            end)
        elseif op:find('->', 1, true) ~= nil then
            local from <const> = op:sub(2, 2)
            local to <const> = op:sub(5, 5)
            table.insert(funcs, function(n)
                return math.tointeger(tostring(n):gsub(from, to))
            end)
        else
            local append <const> = math.tointeger(op:sub(2, 2))
            table.insert(funcs, function(n)
                return n * 10 + append
            end)
        end
    end
    return funcs
end

local function doOps(n, ops, times, results)
    results[n] = true
    if 0 == times then
        return
    end
    for _, op in ipairs(ops) do
        doOps(op(n), ops, times - 1, results)
    end
end

local function getAll4DigitResults(n, ops, results)
    if 10000 <= n or results[n] then
        return
    end
    results[n] = true
    for _, op in ipairs(ops) do
        getAll4DigitResults(op(n), ops, results)
    end
end

--- Solution to Day 5 part 1
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part1(lines)
    local ops = parseOps(split(lines[1], ' '))
    local results = {}

    doOps(0, ops, 3, results)

    local acc = 0
    for val, _ in pairs(results) do
        acc = acc + val
    end
    return acc
end

--- Solution to Day 5 part 2
---@param lines string[] the lines of the problem
---@return integer|string solution the solution
function M.part2(lines)
    local ops = parseOps(split(lines[1], ' '))
    local results = {}

    getAll4DigitResults(0, ops, results)

    local acc = 0
    for val, _ in pairs(results) do
        acc = acc + val
    end
    return acc
end

return M
