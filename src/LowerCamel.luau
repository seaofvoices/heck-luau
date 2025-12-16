local Utils = require('./utils')

-- converts a string to lower camel case ("lowerCamelCase")
local function toLowerCamelCase(str: string): string
    local first = true
    return Utils.transform(str, function(chars, start, end_, formatter)
        if first then
            first = false
            Utils.lowercase(chars, start, end_, formatter)
        else
            Utils.capitalize(chars, start, end_, formatter)
        end
    end, nil)
end

return {
    toLowerCamelCase = toLowerCamelCase,
}
