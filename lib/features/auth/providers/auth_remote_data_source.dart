import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_response_parser.dart';

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSource(ref.watch(apiClientProvider));
});

class AuthRemoteDataSource {
  final ApiClient _apiClient;

  AuthRemoteDataSource(this._apiClient);

  Future<ApiResponseParser<Map<String, dynamic>>> login(String username, String password) async {
    return _apiClient.post<Map<String, dynamic>>(
      'auth/login',
      data: {
        'username': username,
        'password': password,
      },
    );
  }

  Future<ApiResponseParser<Map<String, dynamic>>> refresh(String refreshToken) async {
    return _apiClient.post<Map<String, dynamic>>(
      'auth/refresh',
      data: {
        'refreshToken': refreshToken,
      },
    );
  }
}
