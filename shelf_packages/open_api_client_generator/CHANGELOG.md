
## 1.6.3
- build: require `dart_style: ^3.1.4`

## 1.6.2
- fix: removed custom types imports from generated code

## 1.6.1
- fix: fixes incorrect mapping responses codes to returnable and throwable

## 1.6.0
- feat: added support to union types on multiple responses. See `valid-status-codes` on CLI or `Options.shouldReturns` arg

## 1.5.1
- fix: added `unused_import` to generated file and removed `dart format on`

## 1.5.0
- feat: added support to `application/octet-stream` content type
- chore: disable linting and formatting on generated file 

## 1.4.1
- feat: added support to sealed class and discriminator

## 1.4.1
- feat: added support to sealed class and discriminator

## 1.3.0
- fix: auto create output folder
- feat: added support to customize `part` path to generate files in another directory
- feat: allow Dart `Set` type
- feat: added support to `Decimal`, `Rational` and `Fixed` types using `TypeCodec` class
- feat: added support enums for query parameters
- feat: generate api class for dio client with optionals `fetch` dio method parameters

## 1.2.1
- fix: fixed issue with `part-folder` cli arg

## 1.2.0
- feat: added support to specify 'part' folder to handle the redirect generation code via build_runner
- build: allow `open_api_specification` to `>=3.0.0 <3.1.0`

## 1.1.2
- build: removed analyzer dependency

## 1.1.1
- build: bumped `open_api_specification` to `3.0.0`

## 1.1.0
- chore: removed support to dart http client generator
- build: bumped `analyzer` dependency to `>=7.4.0 <9.0.0`
- build: allow `code_builder: ^4.4.0`

## 1.0.1
- fix: fixed security field in open api operation

## 1.0.0
- feat: First release of open_api_client_generator
