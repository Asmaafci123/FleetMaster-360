
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../health_question_data/health_question_data_model.dart';
part 'get_precheck_questions_response.freezed.dart';
part 'get_precheck_questions_response.g.dart';

@HiveType(typeId: 45)// unique id
@freezed
class GetPreCheckQuestionsResponseModel with _$GetPreCheckQuestionsResponseModel{
  factory GetPreCheckQuestionsResponseModel({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final QuestionDataModel data,
  }) = _GetPreCheckQuestionsResponseModel;
  factory GetPreCheckQuestionsResponseModel.fromJson(Map<String, dynamic> json) => _$GetPreCheckQuestionsResponseModelFromJson(json);
}