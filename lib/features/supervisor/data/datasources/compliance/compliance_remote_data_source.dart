import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/network/api_client.dart';
import '../../../../../core/network/api_response_parser.dart';
import '../../models/compliance/compliance_dto.dart';

final complianceRemoteDataSourceProvider = Provider<ComplianceRemoteDataSource>((ref) {
  return ComplianceRemoteDataSource(ref.watch(apiClientProvider));
});

class ComplianceRemoteDataSource {
  final ApiClient _apiClient;
  ComplianceRemoteDataSource(this._apiClient);

  Future<ApiResponseParser<ComplianceSnapshot>> getSnapshot() async {
    return _apiClient.get<ComplianceSnapshot>(
      'compliance/snapshots',
      fromJsonT: (json) => ComplianceSnapshot.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<ApiResponseParser<List<ComplianceViolation>>> getViolations() async {
    return _apiClient.get<List<ComplianceViolation>>(
      'compliance/violations',
      fromJsonT: (json) => (json as List).map((e) => ComplianceViolation.fromJson(e)).toList(),
    );
  }

  Future<ApiResponseParser<ComplianceViolation>> getViolationDetail(String id) async {
    return _apiClient.get<ComplianceViolation>(
      'compliance/violations/$id',
      fromJsonT: (json) => ComplianceViolation.fromJson(json as Map<String, dynamic>),
    );
  }
}
