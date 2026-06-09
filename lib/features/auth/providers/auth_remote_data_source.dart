import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_response_parser.dart';
import '../../../core/network/network_exception_handler.dart';

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSource(ref.watch(apiClientProvider));
});

class AuthRemoteDataSource {
  final ApiClient _apiClient;

  AuthRemoteDataSource(this._apiClient);

  Future<ApiResponseParser<Map<String, dynamic>>> login(String email, String password) async {
    final payload = {
      'email': email,
      'password': password,
    };
    
    final fullUrl = '${_apiClient.dio.options.baseUrl}/auth/login';
    debugPrint('AuthRemoteDataSource: Full endpoint URL: $fullUrl');
    debugPrint('AuthRemoteDataSource: Request payload: $payload');

    try {
      final response = await _apiClient.dio.post<Map<String, dynamic>>(
        '/auth/login',
        data: payload,
      );
      
      debugPrint('AuthRemoteDataSource: Response status code: ${response.statusCode}');
      debugPrint('AuthRemoteDataSource: Response body: ${response.data}');
      
      return ApiResponseParser<Map<String, dynamic>>.fromJson(response.data!, (json) => json as Map<String, dynamic>);
    } on DioException catch (e) {
      debugPrint('AuthRemoteDataSource: DioException: ${e.message}');
      if (e.response != null) {
        debugPrint('AuthRemoteDataSource: Error status code: ${e.response?.statusCode}');
        debugPrint('AuthRemoteDataSource: Error response body: ${e.response?.data}');
      }
      throw NetworkExceptionHandler.fromDioError(e);
    }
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
