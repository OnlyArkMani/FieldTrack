import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../shared/models/employee_model.dart';

part 'supervisor_dto.freezed.dart';
part 'supervisor_dto.g.dart';

@freezed
class TeamMemberDto with _ {
  const factory TeamMemberDto({
    required String id,
    required String name,
    required String role,
    required String status,
    required double attendancePercent,
    required int hoursToday,
  }) = _TeamMemberDto;

  factory TeamMemberDto.fromJson(Map<String, dynamic> json) => _(json);
}
