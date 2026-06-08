// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'geofence_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GeofenceDtoImpl _$$GeofenceDtoImplFromJson(Map<String, dynamic> json) =>
    _$GeofenceDtoImpl(
      id: json['id'] as String,
      siteId: json['siteId'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      radius: (json['radius'] as num).toDouble(),
      isActive: json['isActive'] as bool,
      violationsToday: (json['violationsToday'] as num).toInt(),
      assignedEmployeeIds: (json['assignedEmployeeIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$GeofenceDtoImplToJson(_$GeofenceDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'siteId': instance.siteId,
      'name': instance.name,
      'type': instance.type,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'radius': instance.radius,
      'isActive': instance.isActive,
      'violationsToday': instance.violationsToday,
      'assignedEmployeeIds': instance.assignedEmployeeIds,
    };
