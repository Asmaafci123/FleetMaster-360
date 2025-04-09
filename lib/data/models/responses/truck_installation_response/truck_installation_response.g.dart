// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'truck_installation_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InstallTruckResponseModelImpl _$$InstallTruckResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$InstallTruckResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: TruckModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$InstallTruckResponseModelImplToJson(
        _$InstallTruckResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
