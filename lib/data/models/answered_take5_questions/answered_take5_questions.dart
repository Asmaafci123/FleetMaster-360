import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'answered_take5_questions.freezed.dart';
part 'answered_take5_questions.g.dart';

@HiveType(typeId: 120)
@freezed
class AnsweredTake5QuestionsModel with _$AnsweredTake5QuestionsModel{
  factory AnsweredTake5QuestionsModel({
    @HiveField(0) required final List<int>falseIds,
    @HiveField(1)
    required final DateTime? start,
    @HiveField(2)
    required final DateTime? end,
    @HiveField(3)
    required final double? lat,
    @HiveField(4)
    required final double? lng,
  }) = _AnsweredTake5QuestionsModel;
  factory  AnsweredTake5QuestionsModel.fromJson(Map<String, dynamic> json) => _$AnsweredTake5QuestionsModelFromJson(json);
}