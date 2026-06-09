// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compliance_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$complianceRepositoryHash() =>
    r'af362a789781527898bda35b848c02d6c3124bc9';

/// See also [complianceRepository].
@ProviderFor(complianceRepository)
final complianceRepositoryProvider =
    AutoDisposeProvider<ComplianceRepository>.internal(
      complianceRepository,
      name: r'complianceRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$complianceRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ComplianceRepositoryRef = AutoDisposeProviderRef<ComplianceRepository>;
String _$complianceSnapshotHash() =>
    r'8176738d06bd7c827313650695686b7463f55eb5';

/// See also [complianceSnapshot].
@ProviderFor(complianceSnapshot)
final complianceSnapshotProvider =
    AutoDisposeFutureProvider<ComplianceSnapshot>.internal(
      complianceSnapshot,
      name: r'complianceSnapshotProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$complianceSnapshotHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ComplianceSnapshotRef =
    AutoDisposeFutureProviderRef<ComplianceSnapshot>;
String _$complianceViolationsHash() =>
    r'c20cb7394a6261ad5ab1499021d54ad4ddbe88a2';

/// See also [complianceViolations].
@ProviderFor(complianceViolations)
final complianceViolationsProvider =
    AutoDisposeFutureProvider<List<ComplianceViolation>>.internal(
      complianceViolations,
      name: r'complianceViolationsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$complianceViolationsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ComplianceViolationsRef =
    AutoDisposeFutureProviderRef<List<ComplianceViolation>>;
String _$violationDetailHash() => r'2f2ff0f173c802144fc3c68f6c58be6ce96c3555';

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

/// See also [violationDetail].
@ProviderFor(violationDetail)
const violationDetailProvider = ViolationDetailFamily();

/// See also [violationDetail].
class ViolationDetailFamily extends Family<AsyncValue<ComplianceViolation>> {
  /// See also [violationDetail].
  const ViolationDetailFamily();

  /// See also [violationDetail].
  ViolationDetailProvider call(String id) {
    return ViolationDetailProvider(id);
  }

  @override
  ViolationDetailProvider getProviderOverride(
    covariant ViolationDetailProvider provider,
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
  String? get name => r'violationDetailProvider';
}

/// See also [violationDetail].
class ViolationDetailProvider
    extends AutoDisposeFutureProvider<ComplianceViolation> {
  /// See also [violationDetail].
  ViolationDetailProvider(String id)
    : this._internal(
        (ref) => violationDetail(ref as ViolationDetailRef, id),
        from: violationDetailProvider,
        name: r'violationDetailProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$violationDetailHash,
        dependencies: ViolationDetailFamily._dependencies,
        allTransitiveDependencies:
            ViolationDetailFamily._allTransitiveDependencies,
        id: id,
      );

  ViolationDetailProvider._internal(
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
    FutureOr<ComplianceViolation> Function(ViolationDetailRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ViolationDetailProvider._internal(
        (ref) => create(ref as ViolationDetailRef),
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
  AutoDisposeFutureProviderElement<ComplianceViolation> createElement() {
    return _ViolationDetailProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ViolationDetailProvider && other.id == id;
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
mixin ViolationDetailRef on AutoDisposeFutureProviderRef<ComplianceViolation> {
  /// The parameter `id` of this provider.
  String get id;
}

class _ViolationDetailProviderElement
    extends AutoDisposeFutureProviderElement<ComplianceViolation>
    with ViolationDetailRef {
  _ViolationDetailProviderElement(super.provider);

  @override
  String get id => (origin as ViolationDetailProvider).id;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
