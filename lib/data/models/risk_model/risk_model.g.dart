// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'risk_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RiskModelImpl _$$RiskModelImplFromJson(Map<String, dynamic> json) =>
    _$RiskModelImpl(
      risk_ID: (json['risk_ID'] as num?)?.toInt(),
      risk_EN: json['risk_EN'] as String?,
      risk_AR: json['risk_AR'] as String?,
      lat: json['lat'] as String?,
      long: json['long'] as String?,
      done: (json['done'] as num?)?.toInt(),
      distance: (json['distance'] as num?)?.toDouble(),
      active: json['active'],
      comment: json['comment'] as String?,
      riskLevel: json['riskLevel'] as String?,
    );

Map<String, dynamic> _$$RiskModelImplToJson(_$RiskModelImpl instance) =>
    <String, dynamic>{
      'risk_ID': instance.risk_ID,
      'risk_EN': instance.risk_EN,
      'risk_AR': instance.risk_AR,
      'lat': instance.lat,
      'long': instance.long,
      'done': instance.done,
      'distance': instance.distance,
      'active': instance.active,
      'comment': instance.comment,
      'riskLevel': instance.riskLevel,
    };
