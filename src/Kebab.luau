local Utils = require('./utils')

-- converts a string to kebab case ("kebab-case")
local function toKebabCase(str: string): string
    return Utils.transform(str, Utils.lowercase, '-')
end

return {
    toKebabCase = toKebabCase,
}
