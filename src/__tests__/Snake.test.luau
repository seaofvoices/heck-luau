local jestGlobals = require('@pkg/@jsdotlua/jest-globals')

local Snake = require('../Snake')

local expect = jestGlobals.expect
local it = jestGlobals.it

local function t(testName: string, input: string, expected: string)
    it(`'{input}' converts to '{expected}' ({testName})`, function()
        expect(Snake.toSnakeCase(input)).toBe(expected)
    end)
end

t('test1', 'CamelCase', 'camel_case')
t('test2', 'This is Human case.', 'this_is_human_case')
t('test3', 'MixedUP CamelCase, with some Spaces', 'mixed_up_camel_case_with_some_spaces')
t('test4', 'mixed_up_ snake_case with some _spaces', 'mixed_up_snake_case_with_some_spaces')
t('test5', 'kebab-case', 'kebab_case')
t('test6', 'SHOUTY_SNAKE_CASE', 'shouty_snake_case')
t('test7', 'snake_case', 'snake_case')
t(
    'test8',
    'this-contains_ ALLKinds OfWord_Boundaries',
    'this_contains_all_kinds_of_word_boundaries'
)
t('test9', 'XΣXΣ baﬄe', 'xσxς_baﬄe')
t('test10', 'XMLHttpRequest', 'xml_http_request')
t('test11', 'FIELD_NAME11', 'field_name11')
t('test12', '99BOTTLES', '99bottles')
t('test13', 'FieldNamE11', 'field_nam_e11')
t('test14', 'abc123def456', 'abc123def456')
t('test16', 'abc123DEF456', 'abc123_def456')
t('test17', 'abc123Def456', 'abc123_def456')
t('test18', 'abc123DEf456', 'abc123_d_ef456')
t('test19', 'ABC123def456', 'abc123def456')
t('test20', 'ABC123DEF456', 'abc123def456')
t('test21', 'ABC123Def456', 'abc123_def456')
t('test22', 'ABC123DEf456', 'abc123d_ef456')
t('test23', 'ABC123dEEf456FOO', 'abc123d_e_ef456_foo')
t('test24', 'abcDEF', 'abc_def')
t('test25', 'ABcDE', 'a_bc_de')
