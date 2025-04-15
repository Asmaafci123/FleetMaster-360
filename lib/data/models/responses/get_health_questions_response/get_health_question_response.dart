import 'package:fms/data/models/trip_model/trip_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../health_question_data/health_question_data_model.dart';
part 'get_health_question_response.freezed.dart';
part 'get_health_question_response.g.dart';

@HiveType(typeId: 39)// unique id
@freezed
class GetHealthQuestionResponseModel with _$GetHealthQuestionResponseModel{
  factory GetHealthQuestionResponseModel({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final HealthQuestionDataModel data,
  }) = _GetHealthQuestionResponseModel;
  factory  GetHealthQuestionResponseModel.fromJson(Map<String, dynamic> json) => _$GetHealthQuestionResponseModelFromJson(json);
}