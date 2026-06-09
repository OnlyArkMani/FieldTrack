// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$reportRepositoryHash() => r'a4736bede17abfd65ca29279808420b92bfbcb39';

/// See also [reportRepository].
@ProviderFor(reportRepository)
final reportRepositoryProvider = AutoDisposeProvider<ReportRepository>.internal(
  reportRepository,
  name: r'reportRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$reportRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ReportRepositoryRef = AutoDisposeProviderRef<ReportRepository>;
String _$attendanceReportHash() => r'2c41978b59d62ed92dd69dbe6a29255defafff73';

/// See also [attendanceReport].
@ProviderFor(attendanceReport)
final attendanceReportProvider =
    AutoDisposeFutureProvider<AttendanceReportDto>.internal(
      attendanceReport,
      name: r'attendanceReportProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$attendanceReportHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AttendanceReportRef = AutoDisposeFutureProviderRef<AttendanceReportDto>;
String _$complianceReportHash() => r'5e0a2a8bd460b647b6fb305742d302963ca3b6e1';

/// See also [complianceReport].
@ProviderFor(complianceReport)
final complianceReportProvider =
    AutoDisposeFutureProvider<ComplianceReportDto>.internal(
      complianceReport,
      name: r'complianceReportProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$complianceReportHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ComplianceReportRef = AutoDisposeFutureProviderRef<ComplianceReportDto>;
String _$teamPerformanceHash() => r'53e74b13bc2f93c37f2b9f4a38aea0a0eb032f8f';

/// See also [teamPerformance].
@ProviderFor(teamPerformance)
final teamPerformanceProvider =
    AutoDisposeFutureProvider<List<TeamPerformanceReportDto>>.internal(
      teamPerformance,
      name: r'teamPerformanceProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$teamPerformanceHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TeamPerformanceRef =
    AutoDisposeFutureProviderRef<List<TeamPerformanceReportDto>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
