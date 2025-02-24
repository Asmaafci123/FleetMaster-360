// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserDataModelImpl _$$UserDataModelImplFromJson(Map<String, dynamic> json) =>
    _$UserDataModelImpl(
      mobile: json['mobile'] as String,
      shipmentId: json['shipmentId'] as String,
      country: json['country'] as String,
      supportNo: json['supportNo'] as String,
      company: json['company'] as String,
      destination: json['destination'] as String,
    );

Map<String, dynamic> _$$UserDataModelImplToJson(_$UserDataModelImpl instance) =>
    <String, dynamic>{
      'mobile': instance.mobile,
      'shipmentId': instance.shipmentId,
      'country': instance.country,
      'supportNo': instance.supportNo,
      'company': instance.company,
      'destination': instance.destination,
    };
