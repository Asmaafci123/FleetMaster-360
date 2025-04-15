import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../answer_model/answer_model.dart';
part 'preCheck_question_model.freezed.dart';
part 'preCheck_question_model.g.dart';

@HiveType(typeId: 36)
@freezed
class PreCheckQuestionModel with _$PreCheckQuestionModel{
  factory PreCheckQuestionModel({
    @HiveField(0) required final int? questionId,
    @HiveField(1) required final String? questionName,
    @HiveField(2) required final List<AnswerModel>? questionNAnswers,
    @HiveField(3) required final String? questionCategory,
  }) = _PreCheckQuestionModel;
  factory PreCheckQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$PreCheckQuestionModelFromJson(json);
}
