// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'truck_faults_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TruckFaultsDataModelImpl _$$TruckFaultsDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TruckFaultsDataModelImpl(
      startTime: json['startTime'] == null
          ? null
          : DateTime.parse(json['startTime'] as String),
      truckFaults: (json['truckFaults'] as List<dynamic>)
          .map((e) => TruckFaultsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TruckFaultsDataModelImplToJson(
        _$TruckFaultsDataModelImpl instance) =>
    <String, dynamic>{
      'startTime': instance.startTime?.toIso8601String(),
      'truckFaults': instance.truckFaults,
    };
