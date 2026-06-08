import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../domain/repositories/compliance/compliance_repository.dart';
import '../../../data/datasources/compliance/compliance_remote_data_source.dart';

import '../../../data/models/compliance/compliance_dto.dart';

part 'compliance_provider.g.dart';

@riverpod
ComplianceRepository complianceRepository(ComplianceRepositoryRef ref) {
  return ComplianceRepository(
    ComplianceRemoteDataSource(ref.watch(complianceRemoteDataSourceProvider)),
  );
}

@riverpod
Future<ComplianceSnapshot> complianceSnapshot(ComplianceSnapshotRef ref) {
  return ref.watch(complianceRepositoryProvider).getSnapshot();
}

@riverpod
Future<List<ComplianceViolation>> complianceViolations(ComplianceViolationsRef ref) {
  return ref.watch(complianceRepositoryProvider).getViolations();
}

@riverpod
Future<ComplianceViolation> violationDetail(ViolationDetailRef ref, String id) {
  return ref.watch(complianceRepositoryProvider).getViolationDetail(id);
}
