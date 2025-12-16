local Utils = require('./utils')

-- converts a string to shouty kebab case ("SHOUTY-KEBAB-CASE")
local function toShoutyKebabCase(str: string): string
    return Utils.transform(str, Utils.uppercase, '-')
end

return {
    toShoutyKebabCase = toShoutyKebabCase,
}
