// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preCheck_question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PreCheckQuestionModelImpl _$$PreCheckQuestionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PreCheckQuestionModelImpl(
      questionId: (json['questionId'] as num?)?.toInt(),
      questionName: json['questionName'] as String?,
      questionNAnswers: (json['questionNAnswers'] as List<dynamic>?)
          ?.map((e) => AnswerModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      questionCategory: json['questionCategory'] as String?,
    );

Map<String, dynamic> _$$PreCheckQuestionModelImplToJson(
        _$PreCheckQuestionModelImpl instance) =>
    <String, dynamic>{
      'questionId': instance.questionId,
      'questionName': instance.questionName,
      'questionNAnswers': instance.questionNAnswers,
      'questionCategory': instance.questionCategory,
    };
