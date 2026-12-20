
## 3.1.2
- build: allow `build: '>=4.0.4 <6.0.0'`

## 3.1.1
- feat: added support to `fast_immutable_collection` package
- feat: allow default values on query parameters
- fix: force non nullable list/set on query parameters

## 3.0.2
- chore: improved message error when parsing is not supported

## 3.0.1
- build: require `analyzer: '>=10.0.0 <15.0.0'`

## 3.0.0
- fix!: a camel case is used for query parameter 
- feat: allow Dart `Set` type
- feat: added support to `Decimal`, `Rational` and `Fixed` types
- feat: added support enums for query parameters
- feat: added support for custom type are using `fromJson` constructor or `toJson` method 

## 2.0.3
- build: allow `analyzer: '>=10.0.0 <13.0.0'`
- build: allow `build: ^4.0.4`
- build: allow `source_gen: ^4.1.2`

## 2.0.2
- build: allow `analyzer: '>=8.1.1 <11.0.0'`

## 2.0.1
- build: bumped `analyzer: ^9.0.0`
- build: bumped `build: ^4.0.3`
- build: bumped `source_gen: ^4.1.1`

## 2.0.0
- build: bumped `open_api_specification` to `3.0.0`

## 1.0.1
- build: allow `build: '>=3.0.0 <5.0.0'`
- build: allow `source_gen: '>=3.1.0 <5.0.0'`
- build: bumped `analyzer` dependency to `>=7.4.0 <9.0.0`
- build: bumped `code_builder` dependency to `^4.4.0`

## 1.0.0
- build: bumped dart sdk version to `^3.8.0`
- build(generator): required analyzer `>=7.4.0 <9.0.0`
- build(generator): switch to analyzer element2 model and build `^3.0.0`
- feat!: code generation has been aligned with shelf_router
- feat: added support for parsing the body for any json value
- feat!: creating a single Router for all your Routers has been removed in favor of using
@Route.mount(prefix) on a getter of your service. Therefore the annotation for the prefix is no longer necessary.

## 0.1.0

- Initial version.
