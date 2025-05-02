import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../answer_model/answer_model.dart';
part 'question_model.freezed.dart';
part 'question_model.g.dart';

@HiveType(typeId: 36)
@freezed
class QuestionModel with _$QuestionModel{
  factory QuestionModel({
    @HiveField(0) required final int? questionId,
    @HiveField(1) required final String? questionName,
    @HiveField(2) required final List<AnswerModel>? questionNAnswers,
    @HiveField(3) required final String? questionCategory,
  }) = _QuestionModel;
  factory QuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionModelFromJson(json);
}
