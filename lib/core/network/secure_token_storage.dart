import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final secureTokenStorageProvider = Provider<SecureTokenStorage>((ref) {
  return SecureTokenStorage(const FlutterSecureStorage());
});

class SecureTokenStorage {
  final FlutterSecureStorage _storage;

  SecureTokenStorage(this._storage);

  static const _jwtKey = 'jwt_token';
  static const _refreshKey = 'refresh_token';
  static const _roleKey = 'user_role';

  Future<void> saveTokens({required String jwt, required String refresh, required String role}) async {
    await _storage.write(key: _jwtKey, value: jwt);
    await _storage.write(key: _refreshKey, value: refresh);
    await _storage.write(key: _roleKey, value: role);
  }

  Future<String?> getJwt() async => await _storage.read(key: _jwtKey);
  
  Future<String?> getRefresh() async => await _storage.read(key: _refreshKey);

  Future<String?> getRole() async => await _storage.read(key: _roleKey);

  Future<void> clearTokens() async {
    await _storage.delete(key: _jwtKey);
    await _storage.delete(key: _refreshKey);
    await _storage.delete(key: _roleKey);
  }
}
