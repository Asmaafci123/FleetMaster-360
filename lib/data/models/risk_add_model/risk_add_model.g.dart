// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'risk_add_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RiskAddModelImpl _$$RiskAddModelImplFromJson(Map<String, dynamic> json) =>
    _$RiskAddModelImpl(
      risk_ID: (json['risk_ID'] as num?)?.toInt(),
      riskEn: json['riskEn'] as String?,
      riskAr: json['riskAr'] as String?,
      lat: json['lat'] as String?,
      long: json['long'] as String?,
      distance: (json['distance'] as num?)?.toDouble(),
      comment: json['comment'] as String?,
      riskLevel: json['riskLevel'] as String?,
      status: json['status'] as String?,
      mobileNumber: json['mobileNumber'] as String?,
      shipmentId: json['shipmentId'] as String?,
      country: json['country'] as String?,
      company: json['company'] as String?,
    );

Map<String, dynamic> _$$RiskAddModelImplToJson(_$RiskAddModelImpl instance) =>
    <String, dynamic>{
      'risk_ID': instance.risk_ID,
      'riskEn': instance.riskEn,
      'riskAr': instance.riskAr,
      'lat': instance.lat,
      'long': instance.long,
      'distance': instance.distance,
      'comment': instance.comment,
      'riskLevel': instance.riskLevel,
      'status': instance.status,
      'mobileNumber': instance.mobileNumber,
      'shipmentId': instance.shipmentId,
      'country': instance.country,
      'company': instance.company,
    };
