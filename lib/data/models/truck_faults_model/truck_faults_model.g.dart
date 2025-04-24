// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'truck_faults_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TruckFaultsModelImpl _$$TruckFaultsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TruckFaultsModelImpl(
      shortDescription: json['shortDescription'] as String?,
      longDescription: json['longDescription'] as String?,
      severityLevel: (json['severityLevel'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$TruckFaultsModelImplToJson(
        _$TruckFaultsModelImpl instance) =>
    <String, dynamic>{
      'shortDescription': instance.shortDescription,
      'longDescription': instance.longDescription,
      'severityLevel': instance.severityLevel,
    };
