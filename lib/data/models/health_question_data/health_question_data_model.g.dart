// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_question_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HealthQuestionDataModelImpl _$$HealthQuestionDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$HealthQuestionDataModelImpl(
      screen: json['screen'] as String?,
      preCheckQuestions: (json['preCheckQuestions'] as List<dynamic>)
          .map((e) => PreCheckQuestionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$HealthQuestionDataModelImplToJson(
        _$HealthQuestionDataModelImpl instance) =>
    <String, dynamic>{
      'screen': instance.screen,
      'preCheckQuestions': instance.preCheckQuestions,
    };
