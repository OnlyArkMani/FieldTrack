// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'geofence_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$geofenceRepositoryHash() =>
    r'b2260019b82d4918986d9b938b6100a4565a0d78';

/// See also [geofenceRepository].
@ProviderFor(geofenceRepository)
final geofenceRepositoryProvider =
    AutoDisposeProvider<GeofenceRepository>.internal(
      geofenceRepository,
      name: r'geofenceRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$geofenceRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GeofenceRepositoryRef = AutoDisposeProviderRef<GeofenceRepository>;
String _$geofencesHash() => r'76465b6aebe6179d0796594ee14dc2464b0204ba';

/// See also [geofences].
@ProviderFor(geofences)
final geofencesProvider = AutoDisposeFutureProvider<List<GeofenceDto>>.internal(
  geofences,
  name: r'geofencesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$geofencesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GeofencesRef = AutoDisposeFutureProviderRef<List<GeofenceDto>>;
String _$geofenceDetailHash() => r'966ee77bd6411b2f1f31ddc5df00e563d9e64a20';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [geofenceDetail].
@ProviderFor(geofenceDetail)
const geofenceDetailProvider = GeofenceDetailFamily();

/// See also [geofenceDetail].
class GeofenceDetailFamily extends Family<AsyncValue<GeofenceDto>> {
  /// See also [geofenceDetail].
  const GeofenceDetailFamily();

  /// See also [geofenceDetail].
  GeofenceDetailProvider call(String id) {
    return GeofenceDetailProvider(id);
  }

  @override
  GeofenceDetailProvider getProviderOverride(
    covariant GeofenceDetailProvider provider,
  ) {
    return call(provider.id);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'geofenceDetailProvider';
}

/// See also [geofenceDetail].
class GeofenceDetailProvider extends AutoDisposeFutureProvider<GeofenceDto> {
  /// See also [geofenceDetail].
  GeofenceDetailProvider(String id)
    : this._internal(
        (ref) => geofenceDetail(ref as GeofenceDetailRef, id),
        from: geofenceDetailProvider,
        name: r'geofenceDetailProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$geofenceDetailHash,
        dependencies: GeofenceDetailFamily._dependencies,
        allTransitiveDependencies:
            GeofenceDetailFamily._allTransitiveDependencies,
        id: id,
      );

  GeofenceDetailProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final String id;

  @override
  Override overrideWith(
    FutureOr<GeofenceDto> Function(GeofenceDetailRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GeofenceDetailProvider._internal(
        (ref) => create(ref as GeofenceDetailRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<GeofenceDto> createElement() {
    return _GeofenceDetailProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GeofenceDetailProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GeofenceDetailRef on AutoDisposeFutureProviderRef<GeofenceDto> {
  /// The parameter `id` of this provider.
  String get id;
}

class _GeofenceDetailProviderElement
    extends AutoDisposeFutureProviderElement<GeofenceDto>
    with GeofenceDetailRef {
  _GeofenceDetailProviderElement(super.provider);

  @override
  String get id => (origin as GeofenceDetailProvider).id;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
