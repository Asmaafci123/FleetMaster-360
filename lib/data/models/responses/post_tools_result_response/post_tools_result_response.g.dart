// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_tools_result_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PostToolsResultResponseModelImpl _$$PostToolsResultResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PostToolsResultResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: DataInfoModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PostToolsResultResponseModelImplToJson(
        _$PostToolsResultResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
