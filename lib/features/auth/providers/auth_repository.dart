import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'auth_remote_data_source.dart';
import '../../../core/network/api_response_parser.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(authRemoteDataSourceProvider));
});

class AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepository(this._remoteDataSource);

  Future<ApiResponseParser<Map<String, dynamic>>> login(String email, String password) async {
    debugPrint('AuthRepository.login() called with email: $email');
    return _remoteDataSource.login(email, password);
  }

  Future<ApiResponseParser<Map<String, dynamic>>> refresh(String refreshToken) async {
    return _remoteDataSource.refresh(refreshToken);
  }
}
