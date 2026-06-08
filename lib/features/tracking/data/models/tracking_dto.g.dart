// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tracking_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RecordLocationRequestImpl _$$RecordLocationRequestImplFromJson(
  Map<String, dynamic> json,
) => _$RecordLocationRequestImpl(
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  accuracyMeters: (json['accuracyMeters'] as num).toDouble(),
  provider: json['provider'] as String,
  isMocked: json['isMocked'] as bool,
  batteryLevel: (json['batteryLevel'] as num).toInt(),
  isPowerSavingMode: json['isPowerSavingMode'] as bool,
  recordedAt: json['recordedAt'] as String,
);

Map<String, dynamic> _$$RecordLocationRequestImplToJson(
  _$RecordLocationRequestImpl instance,
) => <String, dynamic>{
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'accuracyMeters': instance.accuracyMeters,
  'provider': instance.provider,
  'isMocked': instance.isMocked,
  'batteryLevel': instance.batteryLevel,
  'isPowerSavingMode': instance.isPowerSavingMode,
  'recordedAt': instance.recordedAt,
};

_$LocationRecordResponseImpl _$$LocationRecordResponseImplFromJson(
  Map<String, dynamic> json,
) => _$LocationRecordResponseImpl(
  id: json['id'] as String,
  employeeId: json['employeeId'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  recordedAt: json['recordedAt'] as String,
  accuracyMeters: (json['accuracyMeters'] as num).toDouble(),
);

Map<String, dynamic> _$$LocationRecordResponseImplToJson(
  _$LocationRecordResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'employeeId': instance.employeeId,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'recordedAt': instance.recordedAt,
  'accuracyMeters': instance.accuracyMeters,
};

_$LastKnownLocationResponseImpl _$$LastKnownLocationResponseImplFromJson(
  Map<String, dynamic> json,
) => _$LastKnownLocationResponseImpl(
  employeeId: json['employeeId'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  recordedAt: json['recordedAt'] as String,
  accuracyMeters: (json['accuracyMeters'] as num).toDouble(),
  isStale: json['isStale'] as bool,
);

Map<String, dynamic> _$$LastKnownLocationResponseImplToJson(
  _$LastKnownLocationResponseImpl instance,
) => <String, dynamic>{
  'employeeId': instance.employeeId,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'recordedAt': instance.recordedAt,
  'accuracyMeters': instance.accuracyMeters,
  'isStale': instance.isStale,
};

_$DailyRouteResponseImpl _$$DailyRouteResponseImplFromJson(
  Map<String, dynamic> json,
) => _$DailyRouteResponseImpl(
  employeeId: json['employeeId'] as String,
  date: json['date'] as String,
  totalDistanceKm: (json['totalDistanceKm'] as num).toDouble(),
  locations:
      (json['locations'] as List<dynamic>?)
          ?.map(
            (e) => LocationRecordResponse.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
);

Map<String, dynamic> _$$DailyRouteResponseImplToJson(
  _$DailyRouteResponseImpl instance,
) => <String, dynamic>{
  'employeeId': instance.employeeId,
  'date': instance.date,
  'totalDistanceKm': instance.totalDistanceKm,
  'locations': instance.locations,
};

_$DistanceResponseImpl _$$DistanceResponseImplFromJson(
  Map<String, dynamic> json,
) => _$DistanceResponseImpl(
  employeeId: json['employeeId'] as String,
  date: json['date'] as String,
  distanceKm: (json['distanceKm'] as num).toDouble(),
);

Map<String, dynamic> _$$DistanceResponseImplToJson(
  _$DistanceResponseImpl instance,
) => <String, dynamic>{
  'employeeId': instance.employeeId,
  'date': instance.date,
  'distanceKm': instance.distanceKm,
};

_$GpsHealthResponseImpl _$$GpsHealthResponseImplFromJson(
  Map<String, dynamic> json,
) => _$GpsHealthResponseImpl(
  employeeId: json['employeeId'] as String,
  date: json['date'] as String,
  totalRecords: (json['totalRecords'] as num).toInt(),
  avgAccuracyMeters: (json['avgAccuracyMeters'] as num).toDouble(),
  accuracyDistribution: Map<String, int>.from(
    json['accuracyDistribution'] as Map,
  ),
  gpsDisabledDurationMinutes: (json['gpsDisabledDurationMinutes'] as num)
      .toInt(),
  isHealthy: json['isHealthy'] as bool,
);

Map<String, dynamic> _$$GpsHealthResponseImplToJson(
  _$GpsHealthResponseImpl instance,
) => <String, dynamic>{
  'employeeId': instance.employeeId,
  'date': instance.date,
  'totalRecords': instance.totalRecords,
  'avgAccuracyMeters': instance.avgAccuracyMeters,
  'accuracyDistribution': instance.accuracyDistribution,
  'gpsDisabledDurationMinutes': instance.gpsDisabledDurationMinutes,
  'isHealthy': instance.isHealthy,
};
