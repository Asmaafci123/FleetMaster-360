import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../question_model/question_model.dart';
part 'health_question_data_model.freezed.dart';
part 'health_question_data_model.g.dart';

@HiveType(typeId: 40)
@freezed
class QuestionDataModel with _$QuestionDataModel {
  factory QuestionDataModel(
      {@HiveField(0) required final List<QuestionModel> preCheckQuestions,
      @HiveField(1) required final bool isConverted}) = _QuestionDataModel;
  factory QuestionDataModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionDataModelFromJson(json);
}
