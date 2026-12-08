local aoc = {}

function aoc.split(str, sep)
    local items = {}
    for match in string.gmatch(str, '([^' .. sep .. ']+)') do
        table.insert(items, match)
    end
    return items
end

return aoc
