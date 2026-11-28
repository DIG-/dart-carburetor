import 'package:carburetor_build/src/model/provide.dart';

class CreatorContext {
  static const _kMappingValues = 'abcdefghijklmnopqrstuvwxyz';

  final Map<Uri, String> _mapping;
  final Map<ProvideClass, ProvideInfo> _classes;

  const CreatorContext._(this._mapping, this._classes);

  factory CreatorContext.fromProviders(List<ProvideInfo> providers) {
    final mapping = <Uri, String>{};
    final classes = <ProvideClass, ProvideInfo>{};
    for (final provider in providers) {
      mapping.putIfNotPresent(provider.clazz.uri);
      classes[provider.clazz] = provider;

      for (final superType in provider.inheritance) {
        mapping.putIfNotPresent(superType.uri);
        if (classes.containsKey(superType)) {
          throw DuplicateTypeException(
            clazz: provider.clazz,
            type: superType,
            previousClass: classes[superType]!.clazz,
          );
        }
        classes[superType] = provider;
      }
    }
    return CreatorContext._(mapping, classes);
  }

  static String _generatePackageAlias(int length) {
    if (length == 0) {
      return '${_kMappingValues[0]}${_kMappingValues[0]}';
    }
    final buffer = StringBuffer();
    while (length > 0) {
      final index = length % _kMappingValues.length;
      buffer.write(_kMappingValues[index]);
      length ~/= _kMappingValues.length;
    }
    if (buffer.length == 1) {
      return '${_kMappingValues[0]}${buffer.toString()}';
    }
    return buffer.toString();
  }

  Map<Uri, String> getPackageImportMapping() => _mapping;

  String getPackageAlias({Uri? uri, final ProvideClass? clazz, final ProvideInfo? info}) {
    uri ??=
        clazz?.uri ??
        info?.clazz.uri ?? //
        (throw ArgumentError('At least one of uri, clazz or info must be provided'));
    return _mapping[uri] ?? (throw PackageNotFoundException(uri));
  }

  Iterable<ProvideInfo> getProviders() => _DistinctClassesIterable(_classes.values);

  Iterable<MapEntry<ProvideClass, ProvideInfo>> getMappingProviders() => _classes.entries;

  ProvideInfo getProvider({required ProvideClass clazz}) => _classes[clazz] ?? (throw ProviderNotFoundException(clazz));
}

class PackageNotFoundException implements Exception {
  final Uri uri;

  const PackageNotFoundException(this.uri);

  @override
  String toString() => 'Package not found: $uri';
}

class ProviderNotFoundException implements Exception {
  final ProvideClass clazz;

  const ProviderNotFoundException(this.clazz);

  @override
  String toString() => 'Provider not found: $clazz';
}

class DuplicateTypeException implements Exception {
  final ProvideClass clazz;
  final ProvideClass type;
  final ProvideClass previousClass;

  const DuplicateTypeException({required this.clazz, required this.type, required this.previousClass});

  @override
  String toString() => 'Failed to assign $clazz as $type, previous class was $previousClass';
}

extension on Map<Uri, String> {
  String putIfNotPresent(Uri uri) {
    return putIfAbsent(uri, () => CreatorContext._generatePackageAlias(length));
  }
}

class _DistinctClassesIterable<T> extends Iterable<T> {
  final Iterable<T> _distinctClasses;

  _DistinctClassesIterable(this._distinctClasses);

  @override
  Iterator<T> get iterator => _DistinctClassesIterator(_distinctClasses.iterator);
}

class _DistinctClassesIterator<T> implements Iterator<T> {
  final Iterator<T> _iterator;
  final Set<T> _seen = {};

  _DistinctClassesIterator(this._iterator);

  @override
  T get current => _iterator.current;

  @override
  bool moveNext() {
    while (_iterator.moveNext()) {
      if (_seen.add(_iterator.current)) {
        return true;
      }
    }
    return false;
  }
}
