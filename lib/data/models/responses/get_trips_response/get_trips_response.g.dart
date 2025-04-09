// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_trips_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetTripsResponseModelImpl _$$GetTripsResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GetTripsResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: HomeDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GetTripsResponseModelImplToJson(
        _$GetTripsResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
