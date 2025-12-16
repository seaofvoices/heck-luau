local Utils = require('./utils')

-- converts a string to title case ("Title Case")
local function toTitleCase(str: string): string
    return Utils.transform(str, Utils.capitalize, ' ')
end

return {
    toTitleCase = toTitleCase,
}
