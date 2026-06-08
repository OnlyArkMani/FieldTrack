import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/providers/auth_provider.dart';

// Provider to handle the refresh token logic asynchronously
final refreshTokenLogicProvider = Provider<Future<bool> Function()>((ref) {
  return () async {
    final authNotifier = ref.read(authProvider.notifier);
    return await authNotifier.refreshToken();
  }; 
});

class RefreshTokenInterceptor extends Interceptor {
  final Dio dio;
  final Ref ref;

  RefreshTokenInterceptor({required this.dio, required this.ref});

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      if (err.requestOptions.path.contains('/auth/refresh')) {
        return handler.next(err);
      }

      try {
        final refreshLogic = ref.read(refreshTokenLogicProvider);
        final success = await refreshLogic();

        if (success) {
          final options = err.requestOptions;
          
          final response = await dio.request(
            options.path,
            options: Options(
              method: options.method,
              headers: options.headers,
            ),
            data: options.data,
            queryParameters: options.queryParameters,
          );
          
          return handler.resolve(response);
        }
      } catch (e) {
        // Refresh failed, proceed to throw error
      }
    }
    
    super.onError(err, handler);
  }
}
