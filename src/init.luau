local Kebab = require('./Kebab')
local LowerCamel = require('./LowerCamel')
local ShoutyKebab = require('./ShoutyKebab')
local ShoutySnake = require('./ShoutySnake')
local Snake = require('./Snake')
local Title = require('./Title')
local Train = require('./Train')
local UpperCamel = require('./UpperCamel')

return {
    toSnakeCase = Snake.toSnakeCase,
    toUpperCamelCase = UpperCamel.toUpperCamelCase,
    toPascalCase = UpperCamel.toUpperCamelCase,
    toLowerCamelCase = LowerCamel.toLowerCamelCase,
    toKebabCase = Kebab.toKebabCase,
    toShoutySnakeCase = ShoutySnake.toShoutySnakeCase,
    toShoutyKebabCase = ShoutyKebab.toShoutyKebabCase,
    toTitleCase = Title.toTitleCase,
    toTrainCase = Train.toTrainCase,
}
