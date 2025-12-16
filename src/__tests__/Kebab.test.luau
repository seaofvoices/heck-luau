local jestGlobals = require('@pkg/@jsdotlua/jest-globals')

local Kebab = require('../Kebab')

local expect = jestGlobals.expect
local it = jestGlobals.it

local function t(testName: string, input: string, expected: string)
    it(`'{input}' converts to '{expected}' ({testName})`, function()
        expect(Kebab.toKebabCase(input)).toBe(expected)
    end)
end

t('test1', 'CamelCase', 'camel-case')
t('test2', 'This is Human case.', 'this-is-human-case')
t('test3', 'MixedUP CamelCase, with some Spaces', 'mixed-up-camel-case-with-some-spaces')
t('test4', 'mixed_up_ snake_case with some _spaces', 'mixed-up-snake-case-with-some-spaces')
t('test5', 'kebab-case', 'kebab-case')
t('test6', 'SHOUTY_SNAKE_CASE', 'shouty-snake-case')
t('test7', 'snake_case', 'snake-case')
t(
    'test8',
    'this-contains_ ALLKinds OfWord_Boundaries',
    'this-contains-all-kinds-of-word-boundaries'
)
t('test9', 'XΣXΣ baﬄe', 'xσxς-baﬄe')
t('test10', 'XMLHttpRequest', 'xml-http-request')
t(
    'test11',
    'لِنَذْهَبْ إِلَى السِّيْنَمَا',
    'لِنَذْهَبْ-إِلَى-السِّيْنَمَا'
)
-- Japanese and Chinese do not have word separation.
t('test12', 'ファイルを読み込み', 'ファイルを読み込み')
t('test13', '祝你一天过得愉快', '祝你一天过得愉快')
