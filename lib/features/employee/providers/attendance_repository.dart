import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_response_parser.dart';
import '../models/attendance_models.dart';
import 'attendance_remote_data_source.dart';

final attendanceRepositoryProvider = Provider<AttendanceRepository>((ref) {
  return AttendanceRepository(ref.watch(attendanceRemoteDataSourceProvider));
});

class AttendanceRepository {
  final AttendanceRemoteDataSource _remoteDataSource;

  AttendanceRepository(this._remoteDataSource);

  Future<ApiResponseParser<ShiftResponse>> getTodayShift() async {
    return _remoteDataSource.getTodayShift();
  }

  Future<ApiResponseParser<ShiftResponse>> checkIn(CheckInRequest request) async {
    return _remoteDataSource.checkIn(request);
  }

  Future<ApiResponseParser<ShiftResponse>> checkOut(CheckOutRequest request) async {
    return _remoteDataSource.checkOut(request);
  }

  Future<ApiResponseParser<ShiftResponse>> startBreak() async {
    return _remoteDataSource.startBreak();
  }

  Future<ApiResponseParser<ShiftResponse>> endBreak() async {
    return _remoteDataSource.endBreak();
  }
}
