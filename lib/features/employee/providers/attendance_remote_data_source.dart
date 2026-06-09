import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_response_parser.dart';
import '../models/attendance_models.dart';

final attendanceRemoteDataSourceProvider = Provider<AttendanceRemoteDataSource>((ref) {
  return AttendanceRemoteDataSource(ref.watch(apiClientProvider));
});

class AttendanceRemoteDataSource {
  final ApiClient _apiClient;

  AttendanceRemoteDataSource(this._apiClient);

  Future<ApiResponseParser<ShiftResponse>> getTodayShift() async {
    return _apiClient.get<ShiftResponse>(
      'attendance/today',
      fromJsonT: (json) => ShiftResponse.fromJson(json as Map<String, dynamic>),
    );
  }

  // Backend: POST /api/v1/attendance/check-in
  Future<ApiResponseParser<ShiftResponse>> checkIn(CheckInRequest request) async {
    return _apiClient.post<ShiftResponse>(
      'attendance/check-in',
      data: request.toJson(),
      fromJsonT: (json) => ShiftResponse.fromJson(json as Map<String, dynamic>),
    );
  }

  // Backend: POST /api/v1/attendance/check-out
  Future<ApiResponseParser<ShiftResponse>> checkOut(CheckOutRequest request) async {
    return _apiClient.post<ShiftResponse>(
      'attendance/check-out',
      data: request.toJson(),
      fromJsonT: (json) => ShiftResponse.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<ApiResponseParser<ShiftResponse>> startBreak() async {
    return _apiClient.post<ShiftResponse>(
      'attendance/break/start',
      fromJsonT: (json) => ShiftResponse.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<ApiResponseParser<ShiftResponse>> endBreak() async {
    return _apiClient.post<ShiftResponse>(
      'attendance/break/end',
      fromJsonT: (json) => ShiftResponse.fromJson(json as Map<String, dynamic>),
    );
  }
}
