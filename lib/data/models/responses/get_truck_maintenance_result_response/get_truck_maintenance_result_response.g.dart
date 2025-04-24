// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_truck_maintenance_result_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetTruckMaintenanceResultResponseModelImpl
    _$$GetTruckMaintenanceResultResponseModelImplFromJson(
            Map<String, dynamic> json) =>
        _$GetTruckMaintenanceResultResponseModelImpl(
          flag: json['flag'] as bool,
          message: json['message'] as String,
          data: json['data'] == null
              ? null
              : TruckModel.fromJson(json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$GetTruckMaintenanceResultResponseModelImplToJson(
        _$GetTruckMaintenanceResultResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
