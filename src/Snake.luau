local Utils = require('./utils')

-- converts a string to snake case ("snake_case_example")
local function toSnakeCase(str: string): string
    return Utils.transform(str, Utils.lowercase, '_')
end

return {
    toSnakeCase = toSnakeCase,
}
