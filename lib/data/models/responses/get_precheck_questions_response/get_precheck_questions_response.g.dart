// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_precheck_questions_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetPreCheckQuestionsResponseModelImpl
    _$$GetPreCheckQuestionsResponseModelImplFromJson(
            Map<String, dynamic> json) =>
        _$GetPreCheckQuestionsResponseModelImpl(
          flag: json['flag'] as bool,
          message: json['message'] as String,
          data:
              QuestionDataModel.fromJson(json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$GetPreCheckQuestionsResponseModelImplToJson(
        _$GetPreCheckQuestionsResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
