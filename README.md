<div align="center">

[![checks](https://github.com/seaofvoices/heck-luau/actions/workflows/test.yml/badge.svg)](https://github.com/seaofvoices/heck-luau/actions/workflows/test.yml)
![version](https://img.shields.io/github/package-json/v/seaofvoices/heck-luau)
[![GitHub top language](https://img.shields.io/github/languages/top/seaofvoices/heck-luau)](https://github.com/luau-lang/luau)
![license](https://img.shields.io/npm/l/@seaofvoices/heck-luau)
![npm](https://img.shields.io/npm/dt/@seaofvoices/heck-luau)
![Read on Medium](https://img.shields.io/badge/Read_on_Medium-%20?logo=medium&labelColor=%23000000&color=%23ffffff)

[![ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/seaofvoices)

</div>

# heck-luau

This library provides functionality to convert strings between different case formats while maintaining proper word boundary.

__Supported case formats__:

  - lowerCamelCase
  - UpperCamelCase (also called PascalCase)
  - snake_case
  - SHOUTY_SNAKE_CASE
  - kebab-case
  - SHOUTY-KEBAB-CASE
  - Title Case
  - Train-Case

This project is a Luau translation of the Rust crate heck: [withoutboats/heck](https://github.com/withoutboats/heck).

_This package follows the [Sea of Voices Luau Package Standard](https://github.com/seaofvoices/luau-package-standard)._

## Usage

```lua
local Heck = require("@pkg/@seaofvoices/heck-luau")

-- Convert to different case formats
local result = Heck.toSnakeCase("helloWorld") -- "hello_world"
local result = Heck.toLowerCamelCase("hello_world") -- "helloWorld"
local result = Heck.toUpperCamelCase("hello_world") -- "HelloWorld"
local result = Heck.toPascalCase("hello_world") -- "HelloWorld" (alias for toUpperCamelCase)
local result = Heck.toKebabCase("helloWorld") -- "hello-world"
local result = Heck.toShoutySnakeCase("helloWorld") -- "HELLO_WORLD"
local result = Heck.toShoutyKebabCase("helloWorld") -- "HELLO-WORLD"
local result = Heck.toTitleCase("helloWorld") -- "Hello World"
local result = Heck.toTrainCase("helloWorld") -- "Hello-World"
```

## Installation

Add `@seaofvoices/heck-luau` in your dependencies:

```bash
yarn add @seaofvoices/heck-luau
```

Or if you are using `npm`:

```bash
npm install @seaofvoices/heck-luau
```

### Pre-built Assets

Versions of this library are also pre-built and linked to [GitHub releases](https://github.com/seaofvoices/luau-character/releases):

- `heck.rbxm`: Roblox model file for Roblox Studio
- `heck.luau`: is a single-file version of the library

## Other Environments Support

If you would like to use this library on a Lua or Luau environment where it is currently incompatible, open an issue (or comment on an existing one) to request the appropriate modifications.

The library uses [darklua](https://github.com/seaofvoices/darklua) to process its code.

## License

This project is available under the MIT license. See [LICENSE.txt](LICENSE.txt) for details.
