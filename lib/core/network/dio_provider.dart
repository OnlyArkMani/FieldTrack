import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'dio_config.dart';
import 'auth_interceptor.dart';
import 'refresh_token_interceptor.dart';

// Provide the base URL based on environment
final baseUrlProvider = Provider<String>((ref) {
  if (kIsWeb) {
    // For Web browser
    return 'http://localhost:8081/api/v1';
  } else {
    // For Android emulator testing against localhost
    return 'http://10.0.2.2:8081/api/v1'; 
  }
});

final dioProvider = Provider<Dio>((ref) {
  final baseUrl = ref.watch(baseUrlProvider);
  
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  dio.interceptors.addAll([
    AuthInterceptor(ref),
    RefreshTokenInterceptor(dio: dio, ref: ref),
    if (kDebugMode)
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        logPrint: (obj) => debugPrint(obj.toString()),
      ),
  ]);

  return dio;
});
