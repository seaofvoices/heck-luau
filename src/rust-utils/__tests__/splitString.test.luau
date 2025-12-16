local jestGlobals = require('@pkg/@jsdotlua/jest-globals')

local splitString = require('../splitString')

local expect = jestGlobals.expect
local it = jestGlobals.it

type TestCase = {
    input: string,
    predicate: (string) -> boolean,
    expected: { string },
}

local function isSpace(c: string): boolean
    return c == ' '
end

local testCases: { [string]: TestCase } = {
    ['splits string on whitespace'] = {
        input = 'hello world',
        predicate = isSpace,
        expected = { 'hello', 'world' },
    },
    ['handles empty string'] = {
        input = '',
        predicate = isSpace,
        expected = { '' },
    },
    ['returns original string when no matches found'] = {
        input = 'hello',
        predicate = isSpace,
        expected = { 'hello' },
    },
    ['splits on consecutive delimiters'] = {
        input = 'hello  world',
        predicate = isSpace,
        expected = { 'hello', '', 'world' },
    },
    ['includes empty strings for leading/trailing delimiters'] = {
        input = ' hello world ',
        predicate = isSpace,
        expected = { '', 'hello', 'world', '' },
    },
    ['splits on unicode characters'] = {
        input = 'hello🌎world',
        predicate = function(c)
            return c == '🌎'
        end,
        expected = { 'hello', 'world' },
    },
    ['splits using custom predicate'] = {
        input = 'hello1world2test',
        predicate = function(c)
            return tonumber(c) ~= nil
        end,
        expected = { 'hello', 'world', 'test' },
    },
}

for name, testCase in testCases do
    it(name, function()
        local result = splitString(testCase.input, testCase.predicate)
        expect(result).toEqual(testCase.expected)
    end)
end
