import 'package:build/build.dart';
import 'package:carburetor/provide.dart';
import 'package:carburetor_build/src/model/json.dart';
import 'package:json_annotation/json_annotation.dart';

part 'provide.g.dart';

class ProvideJsonConverter extends JsonConverter<CarburetorProvide, Json> {
  static const _kSingleton = 'singleton';
  static const _kLazy = 'lazy';
  static const _kWeak = 'weak';
  static const _kAsync = 'async';
  static const _kAllowSuperTypes = 'allowSuperTypes';

  const ProvideJsonConverter();

  @override
  Json toJson(CarburetorProvide provide) {
    return {
      _kSingleton: provide.singleton,
      _kLazy: provide.lazy, //
      _kWeak: provide.weak, //
      _kAsync: provide.async, //
      _kAllowSuperTypes: provide.allowSuperTypes, //
    };
  }

  @override
  CarburetorProvide fromJson(Json json) {
    return CarburetorProvide(
      singleton: json[_kSingleton] as bool? ?? false,
      lazy: json[_kLazy] as bool? ?? false, //
      weak: json[_kWeak] as bool? ?? false, //
      async: json[_kAsync] as bool? ?? false, //
      allowSuperTypes: json[_kAllowSuperTypes] as bool?, //
    );
  }
}

class AssetIdJsonConverter extends JsonConverter<AssetId, String> {
  const AssetIdJsonConverter();

  @override
  String toJson(AssetId assetId) => assetId.toString();

  @override
  AssetId fromJson(String json) => AssetId.parse(json);
}

@JsonSerializable(converters: [ProvideJsonConverter(), AssetIdJsonConverter()])
class ProvideInfo {
  final CarburetorProvide provide;
  final ProvideClass clazz;
  final ProvideConstructor constructor;
  final List<ProvideClassParent> inheritance;

  const ProvideInfo({required this.provide, required this.clazz, required this.constructor, required this.inheritance});
  factory ProvideInfo.fromJson(Json json) => _$ProvideInfoFromJson(json);

  Json toJson() => _$ProvideInfoToJson(this);
}

@JsonSerializable()
class ProvideClass {
  final String name;
  final Uri uri;
  const ProvideClass({required this.name, required this.uri});
  factory ProvideClass.fromJson(Json json) => _$ProvideClassFromJson(json);

  Json toJson() => _$ProvideClassToJson(this);

  @override
  String toString() => name;

  @override
  int get hashCode => Object.hash(name, uri);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProvideClass && other.name == name && other.uri == uri;
  }
}

@JsonSerializable()
class ProvideClassParent extends ProvideClass {
  const ProvideClassParent({required super.name, required super.uri});
  factory ProvideClassParent.fromJson(Json json) => _$ProvideClassParentFromJson(json);
  @override
  Json toJson() => _$ProvideClassParentToJson(this);
}

@JsonSerializable()
class ProvideConstructor {
  final String name;
  final List<ProvideConstructorParameter> parameters;

  const ProvideConstructor({required this.name, required this.parameters});
  factory ProvideConstructor.fromJson(Json json) => _$ProvideConstructorFromJson(json);

  Json toJson() => _$ProvideConstructorToJson(this);
}

@JsonSerializable()
class ProvideConstructorParameter {
  final String? name;
  final ProvideClass type;

  const ProvideConstructorParameter({required this.name, required this.type});
  factory ProvideConstructorParameter.fromJson(Json json) => _$ProvideConstructorParameterFromJson(json);

  Json toJson() => _$ProvideConstructorParameterToJson(this);
}
