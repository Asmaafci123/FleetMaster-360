// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_stop_options_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetStopOptionsResponseModelImpl _$$GetStopOptionsResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GetStopOptionsResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => StopOptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GetStopOptionsResponseModelImplToJson(
        _$GetStopOptionsResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
