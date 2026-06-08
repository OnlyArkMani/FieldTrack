// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supervisor_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$supervisorRepositoryHash() =>
    r'763c8f78104c73d84e3dd8c28fb163e95eb9d9ef';

/// See also [supervisorRepository].
@ProviderFor(supervisorRepository)
final supervisorRepositoryProvider =
    AutoDisposeProvider<SupervisorRepository>.internal(
      supervisorRepository,
      name: r'supervisorRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$supervisorRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SupervisorRepositoryRef = AutoDisposeProviderRef<SupervisorRepository>;
String _$teamMembersHash() => r'ee92593b5a1bbf33ba3e75857318fbc039618699';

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

/// See also [teamMembers].
@ProviderFor(teamMembers)
const teamMembersProvider = TeamMembersFamily();

/// See also [teamMembers].
class TeamMembersFamily extends Family<AsyncValue<List<EmployeeModel>>> {
  /// See also [teamMembers].
  const TeamMembersFamily();

  /// See also [teamMembers].
  TeamMembersProvider call(String teamId) {
    return TeamMembersProvider(teamId);
  }

  @override
  TeamMembersProvider getProviderOverride(
    covariant TeamMembersProvider provider,
  ) {
    return call(provider.teamId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'teamMembersProvider';
}

/// See also [teamMembers].
class TeamMembersProvider
    extends AutoDisposeFutureProvider<List<EmployeeModel>> {
  /// See also [teamMembers].
  TeamMembersProvider(String teamId)
    : this._internal(
        (ref) => teamMembers(ref as TeamMembersRef, teamId),
        from: teamMembersProvider,
        name: r'teamMembersProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$teamMembersHash,
        dependencies: TeamMembersFamily._dependencies,
        allTransitiveDependencies: TeamMembersFamily._allTransitiveDependencies,
        teamId: teamId,
      );

  TeamMembersProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.teamId,
  }) : super.internal();

  final String teamId;

  @override
  Override overrideWith(
    FutureOr<List<EmployeeModel>> Function(TeamMembersRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: TeamMembersProvider._internal(
        (ref) => create(ref as TeamMembersRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        teamId: teamId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<EmployeeModel>> createElement() {
    return _TeamMembersProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is TeamMembersProvider && other.teamId == teamId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, teamId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin TeamMembersRef on AutoDisposeFutureProviderRef<List<EmployeeModel>> {
  /// The parameter `teamId` of this provider.
  String get teamId;
}

class _TeamMembersProviderElement
    extends AutoDisposeFutureProviderElement<List<EmployeeModel>>
    with TeamMembersRef {
  _TeamMembersProviderElement(super.provider);

  @override
  String get teamId => (origin as TeamMembersProvider).teamId;
}

String _$employeeDetailsHash() => r'3022c260ed6365ef5b66ef9510ee5ad26fcfd2d3';

/// See also [employeeDetails].
@ProviderFor(employeeDetails)
const employeeDetailsProvider = EmployeeDetailsFamily();

/// See also [employeeDetails].
class EmployeeDetailsFamily extends Family<AsyncValue<EmployeeModel>> {
  /// See also [employeeDetails].
  const EmployeeDetailsFamily();

  /// See also [employeeDetails].
  EmployeeDetailsProvider call(String employeeId) {
    return EmployeeDetailsProvider(employeeId);
  }

  @override
  EmployeeDetailsProvider getProviderOverride(
    covariant EmployeeDetailsProvider provider,
  ) {
    return call(provider.employeeId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'employeeDetailsProvider';
}

/// See also [employeeDetails].
class EmployeeDetailsProvider extends AutoDisposeFutureProvider<EmployeeModel> {
  /// See also [employeeDetails].
  EmployeeDetailsProvider(String employeeId)
    : this._internal(
        (ref) => employeeDetails(ref as EmployeeDetailsRef, employeeId),
        from: employeeDetailsProvider,
        name: r'employeeDetailsProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$employeeDetailsHash,
        dependencies: EmployeeDetailsFamily._dependencies,
        allTransitiveDependencies:
            EmployeeDetailsFamily._allTransitiveDependencies,
        employeeId: employeeId,
      );

  EmployeeDetailsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.employeeId,
  }) : super.internal();

  final String employeeId;

  @override
  Override overrideWith(
    FutureOr<EmployeeModel> Function(EmployeeDetailsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: EmployeeDetailsProvider._internal(
        (ref) => create(ref as EmployeeDetailsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        employeeId: employeeId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<EmployeeModel> createElement() {
    return _EmployeeDetailsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is EmployeeDetailsProvider && other.employeeId == employeeId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, employeeId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin EmployeeDetailsRef on AutoDisposeFutureProviderRef<EmployeeModel> {
  /// The parameter `employeeId` of this provider.
  String get employeeId;
}

class _EmployeeDetailsProviderElement
    extends AutoDisposeFutureProviderElement<EmployeeModel>
    with EmployeeDetailsRef {
  _EmployeeDetailsProviderElement(super.provider);

  @override
  String get employeeId => (origin as EmployeeDetailsProvider).employeeId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
