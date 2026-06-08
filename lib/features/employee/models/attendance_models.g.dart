// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ShiftResponseImpl _$$ShiftResponseImplFromJson(Map<String, dynamic> json) =>
    _$ShiftResponseImpl(
      id: json['id'] as String,
      employeeId: json['employeeId'] as String,
      siteId: json['siteId'] as String?,
      shiftDate: json['shiftDate'] as String,
      status: json['status'] as String,
      checkInTime: json['checkInTime'] as String?,
      checkOutTime: json['checkOutTime'] as String?,
      durationMinutes: (json['durationMinutes'] as num?)?.toInt(),
      events:
          (json['events'] as List<dynamic>?)
              ?.map(
                (e) => ShiftEventResponse.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$ShiftResponseImplToJson(_$ShiftResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeId': instance.employeeId,
      'siteId': instance.siteId,
      'shiftDate': instance.shiftDate,
      'status': instance.status,
      'checkInTime': instance.checkInTime,
      'checkOutTime': instance.checkOutTime,
      'durationMinutes': instance.durationMinutes,
      'events': instance.events,
    };

_$ShiftEventResponseImpl _$$ShiftEventResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ShiftEventResponseImpl(
  id: json['id'] as String,
  eventType: json['eventType'] as String,
  eventTime: json['eventTime'] as String,
  latitude: (json['latitude'] as num?)?.toDouble(),
  longitude: (json['longitude'] as num?)?.toDouble(),
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$$ShiftEventResponseImplToJson(
  _$ShiftEventResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'eventType': instance.eventType,
  'eventTime': instance.eventTime,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'notes': instance.notes,
};

_$CheckInRequestImpl _$$CheckInRequestImplFromJson(Map<String, dynamic> json) =>
    _$CheckInRequestImpl(
      siteId: json['siteId'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$CheckInRequestImplToJson(
  _$CheckInRequestImpl instance,
) => <String, dynamic>{
  'siteId': instance.siteId,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'notes': instance.notes,
};

_$CheckOutRequestImpl _$$CheckOutRequestImplFromJson(
  Map<String, dynamic> json,
) => _$CheckOutRequestImpl(
  latitude: (json['latitude'] as num?)?.toDouble(),
  longitude: (json['longitude'] as num?)?.toDouble(),
  notes: json['notes'] as String?,
  additionalData: json['additionalData'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$$CheckOutRequestImplToJson(
  _$CheckOutRequestImpl instance,
) => <String, dynamic>{
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'notes': instance.notes,
  'additionalData': instance.additionalData,
};
