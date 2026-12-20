
## 3.6.2
- build: allow `build: '>=4.0.4 <6.0.0'`

## 3.6.1
- fix: do not force required query parameter if it has default value

## 3.6.0
- feat: added support to `fast_immutable_collections` and `built_collections`

## 3.5.1
- fix: fixed support to custom primitive types serialization

## 3.5.0
- feat: added support to `Stream<Uint8List>` response
- feat: added ability to disable open api spec generation via `enabled` flag on `build.yaml` file
- feat: added `output_path` to specify destination of open api spec files folder

## 3.4.0
- fix: do not register private class fields on schema
- feat: added support to Schema.allOff field analyzing the class extended supertype
- feat: added support to polymorphism via discriminator and sealed class

## 3.3.1
- build: require `analyzer: '>=10.0.0 <15.0.0'`

## 3.3.0
- feat: allow Dart `Set` type
- feat: added support to `Decimal`, `Rational` and `Fixed` types
- feat: added support enums for query parameters
- feat: added support for custom type are using `fromJson` constructor or `toJson` method
- fix: parsing named path parameters
- feat: added support for extension types

## 3.2.3
- build: allow `analyzer: '>=10.0.0 <13.0.0'`
- build: allow `build: ^4.0.4`
- build: allow `source_gen: ^4.1.2`

## 3.2.2
- build: allow `analyzer: '>=8.1.1 <11.0.0'`

## 3.2.1
- build: bumped `analyzer: ^9.0.0`
- build: bumped `build: ^4.0.3`
- build: bumped `source_gen: ^4.1.1`

## 3.2.0
- feat: added support to `JsonEnum.valueField` from `json_serializable` package
- fix!: fixed incorrect mapping specs for `JsonResponse` type

## 3.1.1
- build: allow `build: '>=3.0.0 <5.0.0'`
- build: allow `source_gen: '>=3.1.0 <5.0.0'`
- build: bumped `analyzer` dependency to `>=7.4.0 <9.0.0`

## 3.1.0
- feat: added support for class/object documentation

## 3.0.0
- feat: The OpenApi for the entire project are generated directly in the public/* folder
- build: bumped dart sdk version to `^3.8.0`
- build(generator): required analyzer `>=7.4.0 <9.0.0`
- build(generator): switch to analyzer element2 model and build `^3.0.0`
- feat!: routing has been left to the shelf_router and shelf_routing packages so the Routes annotation has been removed
- feat!: now to generate the specs you will need to annotate a class with @OpenApi()
- feat(generator): added support to returns Stream and bytes on routes

## 2.0.0
- feat: The OpenApi for the entire project are generated directly in the public/open_api.yaml file

## 1.1.0
- fix(shelf_open_api_generator): Skip invalid libraries.
- feat: Updated SDK constraint to >=3.0.0 <4.0.0.

## 1.0.0
- feat: First release of shelf_open_api and shelf_open_api_generator
