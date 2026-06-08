// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NotificationResponseImpl _$$NotificationResponseImplFromJson(
  Map<String, dynamic> json,
) => _$NotificationResponseImpl(
  id: json['id'] as String,
  recipientId: json['recipientId'] as String,
  type: json['type'] as String,
  title: json['title'] as String,
  body: json['body'] as String,
  referenceId: json['referenceId'] as String?,
  referenceType: json['referenceType'] as String?,
  isRead: json['isRead'] as bool,
  readAt: json['readAt'] as String?,
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$$NotificationResponseImplToJson(
  _$NotificationResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'recipientId': instance.recipientId,
  'type': instance.type,
  'title': instance.title,
  'body': instance.body,
  'referenceId': instance.referenceId,
  'referenceType': instance.referenceType,
  'isRead': instance.isRead,
  'readAt': instance.readAt,
  'createdAt': instance.createdAt,
};

_$UpdateDeviceTokenRequestImpl _$$UpdateDeviceTokenRequestImplFromJson(
  Map<String, dynamic> json,
) => _$UpdateDeviceTokenRequestImpl(
  deviceToken: json['deviceToken'] as String,
  deviceType: json['deviceType'] as String,
);

Map<String, dynamic> _$$UpdateDeviceTokenRequestImplToJson(
  _$UpdateDeviceTokenRequestImpl instance,
) => <String, dynamic>{
  'deviceToken': instance.deviceToken,
  'deviceType': instance.deviceType,
};

_$PageResponseImpl<T> _$$PageResponseImplFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => _$PageResponseImpl<T>(
  content: (json['content'] as List<dynamic>).map(fromJsonT).toList(),
  totalElements: (json['totalElements'] as num).toInt(),
  totalPages: (json['totalPages'] as num).toInt(),
  size: (json['size'] as num).toInt(),
  number: (json['number'] as num).toInt(),
);

Map<String, dynamic> _$$PageResponseImplToJson<T>(
  _$PageResponseImpl<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'content': instance.content.map(toJsonT).toList(),
  'totalElements': instance.totalElements,
  'totalPages': instance.totalPages,
  'size': instance.size,
  'number': instance.number,
};
