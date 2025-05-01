import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../precheck_question_model/preCheck_question_model.dart';
import '../trip_model/trip_model.dart';
import '../user_model/user_model.dart';
part 'answer_model.freezed.dart';
part 'answer_model.g.dart';

@HiveType(typeId: 101)
@freezed
class AnswerModel with _$AnswerModel{
  factory AnswerModel({
    @HiveField(0) required final String? answerName,
    @HiveField(1)
    required final bool? answerValue,
  }) = _AnswerModel;
  factory  AnswerModel.fromJson(Map<String, dynamic> json) => _$AnswerModelFromJson(json);
}