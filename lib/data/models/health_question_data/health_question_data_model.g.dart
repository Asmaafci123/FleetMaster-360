// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_question_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuestionDataModelImpl _$$QuestionDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuestionDataModelImpl(
      preCheckQuestions: (json['preCheckQuestions'] as List<dynamic>)
          .map((e) => PreCheckQuestionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$QuestionDataModelImplToJson(
        _$QuestionDataModelImpl instance) =>
    <String, dynamic>{
      'preCheckQuestions': instance.preCheckQuestions,
    };
