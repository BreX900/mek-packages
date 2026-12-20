import 'dart:async';
import 'dart:io';

import 'package:code_builder/code_builder.dart';
import 'package:dart_style/dart_style.dart';
import 'package:open_api_client_generator/src/api_specs.dart';
import 'package:open_api_client_generator/src/builders/build_api_class.dart';
import 'package:open_api_client_generator/src/builders/build_schema_class.dart';
import 'package:open_api_client_generator/src/builders/unions_registry.dart';
import 'package:open_api_client_generator/src/client_codecs/client_codec.dart';
import 'package:open_api_client_generator/src/code_utils/codecs.dart';
import 'package:open_api_client_generator/src/options/context.dart';
import 'package:open_api_client_generator/src/options/options.dart';
import 'package:open_api_client_generator/src/plugins/plugin.dart';
import 'package:open_api_client_generator/src/serialization_codec/serialization_codec.dart';
import 'package:open_api_client_generator/src/type_codec.dart';
import 'package:open_api_client_generator/src/utils/lg.dart';
import 'package:open_api_specification/open_api.dart';
import 'package:open_api_specification/open_api_spec.dart';
import 'package:path/path.dart' as path_;

Future<void> generateApi({
  required Options options,
  required SerializationCodec serializationCodec,
  required ClientCodec clientCodec,
  List<TypeCodec> typeCodecs = const [],
  List<Plugin> plugins = const [],
  String? partFolder,
  DartFormatter? formatter,
}) async {
  final timer = DateTime.now();
  lg.finest('StartAt: $timer');

  final works = <Future<void>>[];
  final allPlugins = <Plugin>[
    if (clientCodec is Plugin) clientCodec as Plugin,
    if (serializationCodec is Plugin) serializationCodec as Plugin,
    if (serializationCodec.collectionCodec is Plugin) serializationCodec.collectionCodec as Plugin,
    ...plugins,
  ];
  await Future.wait(allPlugins.map((plugin) async => await plugin.onStart()));
  var specs = await readOpenApi(options.input);
  specs = allPlugins.fold(specs, (specs, plugin) => plugin.onSpecifications(specs));
  lg.finest('ReadSpecs: ${DateTime.now().difference(timer)}');

  var openApi = OpenApi.fromJson(specs);
  openApi = allPlugins.fold(openApi, (openApi, plugin) => plugin.onOpenApi(openApi));
  lg.finest('ParseSpecs: ${DateTime.now().difference(timer)}');

  final versions = openApi.openapi.split('.');
  if (versions.length != 3) {
    final majorVersion = int.parse(versions[0]);
    if (majorVersion < 3 || majorVersion > 3) {
      throw StateError('Openapi version not supported ${openApi.openapi}');
    }
  }

  final emitter = DartEmitter(
    orderDirectives: true,
    useNullSafetySyntax: true,
    allocator: Allocator(),
  );
  formatter ??= DartFormatter(pageWidth: 100, languageVersion: DartFormatter.latestLanguageVersion);

  final codecs = ApiCodecs(options: options);

  final context = Context(
    options: options,
    codecs: codecs,
    components: openApi.components,
    typeCodecs: typeCodecs,
  );

  // Api Class and data classes

  final apiFileName = '${options.outputApiFileTitle}.dart';
  final recordsRegistry = UnionsRegistry();
  final buildSchemaClass = BuildSchemaClass(context: context, recordsRegistry: recordsRegistry);
  final buildApiClass = BuildApiClass(
    context: context,
    clientCodec: clientCodec,
    dataCodec: serializationCodec,
    buildSchemaClass: buildSchemaClass,
    recordsRegistry: recordsRegistry,
  );

  var apiSpec = buildApiClass(openApi.paths);
  apiSpec = allPlugins.fold(apiSpec, (spec, plugin) => plugin.onApiClass(openApi, spec));

  final dataSpecs = buildSchemaClass.apiSpecs.map<Spec>((apiSpec) {
    switch (apiSpec) {
      case ApiClass():
        var spec = serializationCodec.buildDataClass(apiSpec);
        spec = allPlugins.fold(spec, (spec, plugin) => plugin.onDataClass(apiSpec.schema, spec));
        return spec;
      case ApiEnum():
        var spec = serializationCodec.buildDataEnum(apiSpec);
        spec = allPlugins.fold(spec, (spec, plugin) => plugin.onDataEnum(apiSpec.schema, spec));
        return spec;
    }
  });

  var partPath = '${path_.basenameWithoutExtension(apiFileName)}.g.dart';
  if (partFolder != null) partPath = path_.join(partFolder, partPath);

  var librarySpec = Library(
    (b) => b
      ..ignoreForFile.addAll(['type=lint', 'unused_import'])
      ..directives.add(Directive.import('dart:typed_data'))
      ..directives.add(Directive.part(partPath))
      ..body.add(apiSpec)
      ..body.addAll(dataSpecs)
      ..body.addAll(recordsRegistry.buildClasses()),
  );
  librarySpec = allPlugins.fold(librarySpec, (spec, plugin) => plugin.onLibrary(openApi, spec));

  final outputDirectory = Directory(options.outputFolder);
  if (!outputDirectory.existsSync()) outputDirectory.createSync(recursive: true);

  var content = formatter.format('${librarySpec.accept(emitter)}');
  content = '// GENERATED CODE - DO NOT MODIFY BY HAND\n\n// dart format off\n\n$content';
  works.add(File('${outputDirectory.path}/$apiFileName').writeAsString(content));

  for (final plugin in allPlugins) {
    final result = plugin.onFinish();
    if (result is Future<void>) works.add(result);
  }

  await Future.wait(works);
  lg.finest('TotalTime: ${DateTime.now().difference(timer)}');
}
