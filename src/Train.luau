local Utils = require('./utils')

-- converts a string to train case ("Train-Case")
local function toTrainCase(str: string): string
    return Utils.transform(str, Utils.capitalize, '-')
end

return {
    toTrainCase = toTrainCase,
}
