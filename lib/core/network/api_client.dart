import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'network_exception_handler.dart';
import 'api_response_parser.dart';
import 'dio_config.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(ref.watch(dioConfigProvider));
});

class ApiClient {
  final Dio _dio;

  Dio get dio => _dio;

  ApiClient(this._dio);

  Future<ApiResponseParser<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    T Function(Object?)? fromJsonT,
  }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
      );
      return _parseResponse<T>(response.data, fromJsonT);
    } on DioException catch (e) {
      throw NetworkExceptionHandler.fromDioError(e);
    }
  }

  Future<ApiResponseParser<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(Object?)? fromJsonT,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return _parseResponse<T>(response.data, fromJsonT);
    } on DioException catch (e) {
      throw NetworkExceptionHandler.fromDioError(e);
    }
  }

  Future<ApiResponseParser<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(Object?)? fromJsonT,
  }) async {
    try {
      final response = await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return _parseResponse<T>(response.data, fromJsonT);
    } on DioException catch (e) {
      throw NetworkExceptionHandler.fromDioError(e);
    }
  }

  Future<ApiResponseParser<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(Object?)? fromJsonT,
  }) async {
    try {
      final response = await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return _parseResponse<T>(response.data, fromJsonT);
    } on DioException catch (e) {
      throw NetworkExceptionHandler.fromDioError(e);
    }
  }

  ApiResponseParser<T> _parseResponse<T>(
      Map<String, dynamic> data, T Function(Object?)? fromJsonT) {
    if (fromJsonT != null) {
      return ApiResponseParser<T>.fromJson(data, fromJsonT);
    }
    return ApiResponseParser<T>.fromJson(data, (json) => json as T);
  }
}
