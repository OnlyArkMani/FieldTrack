import 'package:freezed_annotation/freezed_annotation.dart';

part 'geofence_dto.freezed.dart';
part 'geofence_dto.g.dart';

@freezed
class GeofenceDto with _$GeofenceDto {
  const factory GeofenceDto({
    required String id,
    required String siteId,
    required String name,
    required String type,
    required double latitude,
    required double longitude,
    required double radius,
    required bool isActive,
    required int violationsToday,
    required List<String> assignedEmployeeIds,
  }) = _GeofenceDto;

  factory GeofenceDto.fromJson(Map<String, dynamic> json) => _$GeofenceDtoFromJson(json);
}
