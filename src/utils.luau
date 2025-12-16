local character = require('@pkg/luau-character')

local splitString = require('./rust-utils/splitString')

local isAlphaNumeric = character.isAlphaNumeric
local isLowercase = character.isLowercase
local isUppercase = character.isUppercase
local toLowercase = character.toLowercase
local toUppercase = character.toUppercase

local function getCodepoints(str: string): { string }
    local codepoints = {}
    for _, c in utf8.codes(str) do
        table.insert(codepoints, utf8.char(c))
    end
    return codepoints
end

local function isNotAlphaNumeric(char: string): boolean
    return not isAlphaNumeric(char)
end

--[[
    Word mode enum for tracking the case of the last cased character.
]]
local WordMode = {
    -- No lowercase or uppercase characters in current word
    Boundary = 0,
    -- Previous cased character was lowercase
    Lowercase = 1,
    -- Previous cased character was uppercase
    Uppercase = 2,
}

local function transform(
    str: string,
    withWord: (
        chars: { string },
        start: number,
        end_: number,
        formatter: { string }
    ) -> (),
    boundary: string?
): string
    if type(str) ~= 'string' or str == '' then
        return ''
    end

    local words = splitString(str, isNotAlphaNumeric)
    local firstWord = true

    local formatter = {}

    for _, word in words do
        local init = 1
        local mode = WordMode.Boundary
        local wordChars = getCodepoints(word)

        for i, c in wordChars do
            local nextI = i + 1
            local nextChar = wordChars[nextI]

            if nextChar then
                -- The mode including the current character, assuming the
                -- current character does not result in a word boundary.
                local nextMode = if isLowercase(c)
                    then WordMode.Lowercase
                    elseif isUppercase(c) then WordMode.Uppercase
                    else mode

                -- Word boundary after if current is not uppercase and next
                -- is uppercase
                if nextMode == WordMode.Lowercase and isUppercase(nextChar) then
                    if not firstWord then
                        if boundary ~= nil then
                            table.insert(formatter, boundary)
                        end
                    end
                    withWord(wordChars, init, i, formatter)
                    firstWord = false
                    init = nextI
                    mode = WordMode.Boundary

                -- Otherwise if current and previous are uppercase and next
                -- is lowercase, word boundary before
                elseif mode == WordMode.Uppercase and isUppercase(c) and isLowercase(nextChar) then
                    if not firstWord then
                        if boundary ~= nil then
                            table.insert(formatter, boundary)
                        end
                    else
                        firstWord = false
                    end
                    withWord(wordChars, init, i - 1, formatter)
                    init = i
                    mode = WordMode.Boundary
                else
                    -- Otherwise no word boundary, just update the mode
                    mode = nextMode
                end
            else
                -- Collect trailing characters as a word
                if not firstWord then
                    if boundary ~= nil then
                        table.insert(formatter, boundary)
                    end
                else
                    firstWord = false
                end
                withWord(wordChars, init, i, formatter)
                break
            end
        end
    end

    return table.concat(formatter, '')
end

--[[
    Converts a string to lowercase.
    @param str string The input string
    @return string The lowercase string
]]
local function lowercase(chars: { string }, start: number, end_: number, formatter: { string })
    for i = start, end_ do
        local c = chars[i]
        if c == 'Σ' and chars[i + 1] == nil then
            table.insert(formatter, 'ς')
        else
            table.insert(formatter, toLowercase(c))
        end
    end
end

--[[
    Converts a string to uppercase.
    @param str string The input string
    @return string The uppercase string
]]
local function uppercase(chars: { string }, start: number, end_: number, formatter: { string })
    for i = start, end_ do
        local c = chars[i]
        table.insert(formatter, toUppercase(c))
    end
end

--[[
    Capitalizes the first character of a string.
    @param str string The input string
    @return string The capitalized string
]]
local function capitalize(chars: { string }, start: number, end_: number, formatter: { string })
    local first = chars[start]
    if first ~= nil then
        table.insert(formatter, toUppercase(first))
        if start < end_ then
            lowercase(chars, start + 1, end_, formatter)
        end
    end
end

return {
    transform = transform,
    lowercase = lowercase,
    uppercase = uppercase,
    capitalize = capitalize,
}
