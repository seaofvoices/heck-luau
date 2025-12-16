local jestGlobals = require('@pkg/@jsdotlua/jest-globals')

local Heck = require('..')

local expect = jestGlobals.expect
local it = jestGlobals.it
local describe = jestGlobals.describe

local testString = 'camelCase'

describe('toSnakeCase', function()
    it('should convert to snake_case', function()
        expect(Heck.toSnakeCase(testString)).toBe('camel_case')
    end)
end)

describe('toUpperCamelCase', function()
    it('should convert to UpperCamelCase', function()
        expect(Heck.toUpperCamelCase('snake_case')).toBe('SnakeCase')
    end)
end)

describe('toLowerCamelCase', function()
    it('should convert to lowerCamelCase', function()
        expect(Heck.toLowerCamelCase('snake_case')).toBe('snakeCase')
    end)
end)

describe('toKebabCase', function()
    it('should convert to kebab-case', function()
        expect(Heck.toKebabCase(testString)).toBe('camel-case')
    end)
end)

describe('toShoutySnakeCase', function()
    it('should convert to SHOUTY_SNAKE_CASE', function()
        expect(Heck.toShoutySnakeCase(testString)).toBe('CAMEL_CASE')
    end)
end)

describe('toShoutyKebabCase', function()
    it('should convert to SHOUTY-KEBAB-CASE', function()
        expect(Heck.toShoutyKebabCase(testString)).toBe('CAMEL-CASE')
    end)
end)

describe('toTitleCase', function()
    it('should convert to Title Case', function()
        expect(Heck.toTitleCase(testString)).toBe('Camel Case')
    end)
end)

describe('toTrainCase', function()
    it('should convert to Train-Case', function()
        expect(Heck.toTrainCase(testString)).toBe('Camel-Case')
    end)
end)
