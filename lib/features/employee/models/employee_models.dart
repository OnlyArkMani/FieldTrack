import 'package:freezed_annotation/freezed_annotation.dart';

part 'employee_models.freezed.dart';
part 'employee_models.g.dart';

@freezed
class EmployeeResponse with _$EmployeeResponse {
  const factory EmployeeResponse({
    required String id,
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String role,
    required String status,
    String? teamId,
    String? supervisorId,
    required bool isEnabled,
  }) = _EmployeeResponse;

  factory EmployeeResponse.fromJson(Map<String, dynamic> json) =>
      _$EmployeeResponseFromJson(json);
}
