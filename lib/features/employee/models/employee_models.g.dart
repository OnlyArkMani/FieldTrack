// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EmployeeResponseImpl _$$EmployeeResponseImplFromJson(
  Map<String, dynamic> json,
) => _$EmployeeResponseImpl(
  id: json['id'] as String,
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  phoneNumber: json['phoneNumber'] as String,
  role: json['role'] as String,
  status: json['status'] as String,
  teamId: json['teamId'] as String?,
  supervisorId: json['supervisorId'] as String?,
  isEnabled: json['isEnabled'] as bool,
);

Map<String, dynamic> _$$EmployeeResponseImplToJson(
  _$EmployeeResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'phoneNumber': instance.phoneNumber,
  'role': instance.role,
  'status': instance.status,
  'teamId': instance.teamId,
  'supervisorId': instance.supervisorId,
  'isEnabled': instance.isEnabled,
};
