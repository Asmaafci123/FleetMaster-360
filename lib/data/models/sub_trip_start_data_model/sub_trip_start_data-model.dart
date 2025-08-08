import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../question_model/question_model.dart';
part 'sub_trip_start_data-model.freezed.dart';
part 'sub_trip_start_data-model.g.dart';

@HiveType(typeId: 201) // unique id
@freezed
class SubTripStartDataModel with _$SubTripStartDataModel{
  factory SubTripStartDataModel({
    @HiveField(0) required final bool? medicalStatus,
    @HiveField(1) required final String? screen,
    @HiveField(2) required final bool? isConverted,
    @HiveField(3) required final List<QuestionModel>? preCheckQuestions,
  }) = _SubTripStartDataModel;
  factory SubTripStartDataModel.fromJson(Map<String, dynamic> json) =>
      _$SubTripStartDataModelFromJson(json);
}
