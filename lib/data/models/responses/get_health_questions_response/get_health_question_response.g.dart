// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_health_question_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetHealthQuestionResponseModelImpl
    _$$GetHealthQuestionResponseModelImplFromJson(Map<String, dynamic> json) =>
        _$GetHealthQuestionResponseModelImpl(
          flag: json['flag'] as bool,
          message: json['message'] as String,
          data: HealthQuestionDataModel.fromJson(
              json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$GetHealthQuestionResponseModelImplToJson(
        _$GetHealthQuestionResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
