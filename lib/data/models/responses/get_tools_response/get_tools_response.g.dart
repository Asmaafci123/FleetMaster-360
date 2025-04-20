// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_tools_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetToolsResponseModelImpl _$$GetToolsResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GetToolsResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: QuestionDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GetToolsResponseModelImplToJson(
        _$GetToolsResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
