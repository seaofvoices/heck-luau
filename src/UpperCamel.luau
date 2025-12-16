local Utils = require('./utils')

-- converts a string to upper camel case ("UpperCamelCase")
local function toUpperCamelCase(str: string): string
    return Utils.transform(str, Utils.capitalize, '')
end

return {
    toUpperCamelCase = toUpperCamelCase,
}
