import '../../../data/datasources/compliance/compliance_remote_data_source.dart';
import '../../../data/models/compliance/compliance_dto.dart';

class ComplianceRepository {
  final ComplianceRemoteDataSource _api;
  ComplianceRepository(this._api);

  Future<ComplianceSnapshot> getSnapshot() async {
    final response = await _api.getSnapshot();
    if (!response.success) throw Exception(response.message);
    return response.data!;
  }

  Future<List<ComplianceViolation>> getViolations() async {
    final response = await _api.getViolations();
    if (!response.success) throw Exception(response.message);
    return response.data ?? [];
  }

  Future<ComplianceViolation> getViolationDetail(String id) async {
    final response = await _api.getViolationDetail(id);
    if (!response.success) throw Exception(response.message);
    return response.data!;
  }
}
