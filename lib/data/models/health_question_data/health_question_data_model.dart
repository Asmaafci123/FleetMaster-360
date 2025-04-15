import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../precheck_question_model/preCheck_question_model.dart';
import '../trip_model/trip_model.dart';
import '../user_model/user_model.dart';
part 'health_question_data_model.freezed.dart';
part 'health_question_data_model.g.dart';

@HiveType(typeId: 40)
@freezed
class HealthQuestionDataModel with _$HealthQuestionDataModel{
  factory HealthQuestionDataModel({
    @HiveField(0) required final String? screen ,
    @HiveField(1)
    required final List<PreCheckQuestionModel>preCheckQuestions,
  }) = _HealthQuestionDataModel;
  factory  HealthQuestionDataModel.fromJson(Map<String, dynamic> json) => _$HealthQuestionDataModelFromJson(json);
}