import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final String? errorCode;
  final Map<String, dynamic>? data;

  ApiException({
    required this.message,
    this.statusCode,
    this.errorCode,
    this.data,
  });

  factory ApiException.fromDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException(message: 'Connection timeout. Please try again.');
      case DioExceptionType.badResponse:
        final response = dioError.response;
        final data = response?.data;
        String msg = 'An unexpected error occurred.';
        String? code;
        
        if (data is Map<String, dynamic>) {
          msg = data['message'] ?? msg;
          code = data['errorCode'];
        }
        
        return ApiException(
          message: msg,
          statusCode: response?.statusCode,
          errorCode: code,
          data: data is Map<String, dynamic> ? data : null,
        );
      case DioExceptionType.connectionError:
        return ApiException(message: 'No internet connection.');
      default:
        return ApiException(message: 'Network error occurred: ${dioError.message}');
    }
  }

  @override
  String toString() => 'ApiException: $message (Status: $statusCode, Code: $errorCode)';
}
