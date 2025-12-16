local function splitString(str: string, condition: (string) -> boolean): { string }
    local result = {}
    local currentWord = 0

    for position, c in utf8.codes(str) do
        local character = utf8.char(c)

        if condition(character) then
            table.insert(result, string.sub(str, currentWord + 1, position - 1))
            currentWord = position + #character - 1
        end
    end

    local length = #str

    if length == 0 then
        return { '' }
    elseif currentWord <= length then
        table.insert(result, string.sub(str, currentWord + 1))
    end

    return result
end

return splitString
