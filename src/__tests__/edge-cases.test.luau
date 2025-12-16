local Heck = require('../init')
local jestGlobals = require('@pkg/@jsdotlua/jest-globals')

local expect = jestGlobals.expect
local it = jestGlobals.it
local describe = jestGlobals.describe

describe('Edge Cases and Unicode Handling', function()
    describe('Empty and Nil Inputs', function()
        it('should handle empty string', function()
            expect(Heck.toSnakeCase('')).toBe('')
            expect(Heck.toUpperCamelCase('')).toBe('')
            expect(Heck.toLowerCamelCase('')).toBe('')
            expect(Heck.toKebabCase('')).toBe('')
            expect(Heck.toShoutySnakeCase('')).toBe('')
            expect(Heck.toShoutyKebabCase('')).toBe('')
            expect(Heck.toTitleCase('')).toBe('')
            expect(Heck.toTrainCase('')).toBe('')
        end)

        it('should handle nil input', function()
            local nilString: string = nil :: any
            expect(Heck.toSnakeCase(nilString)).toBe('')
            expect(Heck.toUpperCamelCase(nilString)).toBe('')
            expect(Heck.toLowerCamelCase(nilString)).toBe('')
            expect(Heck.toKebabCase(nilString)).toBe('')
            expect(Heck.toShoutySnakeCase(nilString)).toBe('')
            expect(Heck.toShoutyKebabCase(nilString)).toBe('')
            expect(Heck.toTitleCase(nilString)).toBe('')
            expect(Heck.toTrainCase(nilString)).toBe('')
        end)
    end)

    describe('Special Characters', function()
        it('should handle strings with numbers', function()
            expect(Heck.toSnakeCase('camelCase123')).toBe('camel_case123')
            expect(Heck.toUpperCamelCase('snake_case_123')).toBe('SnakeCase123')
            expect(Heck.toLowerCamelCase('snake_case_123')).toBe('snakeCase123')
        end)

        it('should handle strings with special characters', function()
            expect(Heck.toSnakeCase('camelCase!@#')).toBe('camel_case')
            expect(Heck.toUpperCamelCase('snake_case_!@#')).toBe('SnakeCase')
            expect(Heck.toLowerCamelCase('snake_case_!@#')).toBe('snakeCase')
        end)
    end)

    describe('Unicode Support', function()
        it('should handle Unicode characters', function()
            expect(Heck.toSnakeCase('camelCase你好')).toBe('camel_case你好')
            expect(Heck.toUpperCamelCase('snake_case_你好')).toBe('SnakeCase你好')
            expect(Heck.toLowerCamelCase('snake_case_你好')).toBe('snakeCase你好')
        end)

        it('should handle mixed Unicode and ASCII', function()
            expect(Heck.toSnakeCase('camelCase你好World')).toBe('camel_case你好_world')
            expect(Heck.toUpperCamelCase('snake_case_你好_world')).toBe('SnakeCase你好World')
            expect(Heck.toLowerCamelCase('snake_case_你好_world')).toBe('snakeCase你好World')
        end)
    end)

    describe('Multiple Word Boundaries', function()
        it('should handle multiple consecutive word boundaries', function()
            expect(Heck.toSnakeCase('camelCase__with__multiple__boundaries')).toBe(
                'camel_case_with_multiple_boundaries'
            )
            expect(Heck.toKebabCase('camelCase--with--multiple--boundaries')).toBe(
                'camel-case-with-multiple-boundaries'
            )
        end)

        it('should handle mixed word boundaries', function()
            expect(Heck.toSnakeCase('camelCase-with_mixed-boundaries')).toBe(
                'camel_case_with_mixed_boundaries'
            )
            expect(Heck.toKebabCase('camelCase-with_mixed-boundaries')).toBe(
                'camel-case-with-mixed-boundaries'
            )
        end)
    end)

    describe('Single Character Words', function()
        it('should handle single character words', function()
            expect(Heck.toSnakeCase('a_b_c')).toBe('a_b_c')
            expect(Heck.toUpperCamelCase('a_b_c')).toBe('ABC')
            expect(Heck.toLowerCamelCase('a_b_c')).toBe('aBC')
        end)
    end)
end)
