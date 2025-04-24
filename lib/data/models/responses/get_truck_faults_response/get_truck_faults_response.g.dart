// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_truck_faults_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetTruckFaultsResponseModelImpl _$$GetTruckFaultsResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GetTruckFaultsResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: TruckFaultsDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GetTruckFaultsResponseModelImplToJson(
        _$GetTruckFaultsResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
