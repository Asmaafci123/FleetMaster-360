
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../health_question_data/health_question_data_model.dart';
part 'get_tools_response.freezed.dart';
part 'get_tools_response.g.dart';

@HiveType(typeId: 41)// unique id
@freezed
class GetToolsResponseModel with _$GetToolsResponseModel{
  factory GetToolsResponseModel({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final QuestionDataModel data,
  }) = _GetToolsResponseModel;
  factory GetToolsResponseModel.fromJson(Map<String, dynamic> json) => _$GetToolsResponseModelFromJson(json);
}