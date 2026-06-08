import 'package:dio/dio.dart';

class NetworkExceptionHandler implements Exception {
  final String message;
  final int? statusCode;
  final String? errorCode;
  final Map<String, dynamic>? data;

  NetworkExceptionHandler({
    required this.message,
    this.statusCode,
    this.errorCode,
    this.data,
  });

  factory NetworkExceptionHandler.fromDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkExceptionHandler(message: 'Connection timeout. Please try again.');
      case DioExceptionType.badResponse:
        final response = dioError.response;
        final data = response?.data;
        String msg = 'An unexpected error occurred.';
        String? code;
        
        if (data is Map<String, dynamic>) {
          msg = data['message'] ?? msg;
          code = data['errorCode'];
        }
        
        return NetworkExceptionHandler(
          message: msg,
          statusCode: response?.statusCode,
          errorCode: code,
          data: data is Map<String, dynamic> ? data : null,
        );
      case DioExceptionType.connectionError:
        return NetworkExceptionHandler(message: 'No internet connection.');
      default:
        return NetworkExceptionHandler(message: 'Network error occurred: ${dioError.message}');
    }
  }

  @override
  String toString() => 'NetworkExceptionHandler: $message';
}
