local jestGlobals = require('@pkg/@jsdotlua/jest-globals')

local Title = require('../Title')

local expect = jestGlobals.expect
local it = jestGlobals.it

local function t(testName: string, input: string, expected: string)
    it(`'{input}' converts to '{expected}' ({testName})`, function()
        expect(Title.toTitleCase(input)).toBe(expected)
    end)
end

t('test1', 'CamelCase', 'Camel Case')
t('test2', 'This is Human case.', 'This Is Human Case')
t('test3', 'MixedUP CamelCase, with some Spaces', 'Mixed Up Camel Case With Some Spaces')
t('test4', 'mixed_up_ snake_case, with some _spaces', 'Mixed Up Snake Case With Some Spaces')
t('test5', 'kebab-case', 'Kebab Case')
t('test6', 'SHOUTY_SNAKE_CASE', 'Shouty Snake Case')
t('test7', 'snake_case', 'Snake Case')
t(
    'test8',
    'this-contains_ ALLKinds OfWord_Boundaries',
    'This Contains All Kinds Of Word Boundaries'
)
t('test9', 'XΣXΣ baﬄe', 'Xσxς Baﬄe')
t('test10', 'XMLHttpRequest', 'Xml Http Request')
