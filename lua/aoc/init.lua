local aoc = {}

--- Split a string on a separator.
---@param str string the string
---@param sep string the separating pattern
---@return string[]
function aoc.split(str, sep)
    local items = {}
    for match in str:gmatch('([^' .. sep .. ']+)') do
        table.insert(items, match)
    end
    return items
end

--- Get an array of characters from a string
---@param str string the string
---@return string[] # the array of characters
function aoc.to_chars(str)
    local chars = {}
    for ch in str:gmatch('.') do
        table.insert(chars, ch)
    end
    return chars
end

return aoc
