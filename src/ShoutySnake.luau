local Utils = require('./utils')

-- converts a string to shouty snake case ("SHOUTY_SNAKE_CASE")
local function toShoutySnakeCase(str: string): string
    return Utils.transform(str, Utils.uppercase, '_')
end

return {
    toShoutySnakeCase = toShoutySnakeCase,
}
