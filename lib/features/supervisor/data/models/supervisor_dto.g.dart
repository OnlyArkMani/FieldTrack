// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supervisor_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TeamMemberDtoImpl _$$TeamMemberDtoImplFromJson(Map<String, dynamic> json) =>
    _$TeamMemberDtoImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      role: json['role'] as String,
      status: json['status'] as String,
      attendancePercent: (json['attendancePercent'] as num).toDouble(),
      hoursToday: (json['hoursToday'] as num).toInt(),
    );

Map<String, dynamic> _$$TeamMemberDtoImplToJson(_$TeamMemberDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'role': instance.role,
      'status': instance.status,
      'attendancePercent': instance.attendancePercent,
      'hoursToday': instance.hoursToday,
    };
