import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'risk_model_and_solutions.freezed.dart';
part 'risk_model_and_solutions.g.dart';

@HiveType(typeId: 20)// unique id
@freezed
class RiskAndSolutionsModel with _$RiskAndSolutionsModel {
  factory RiskAndSolutionsModel({
    @HiveField(0)
    required final String riskType,
    @HiveField(1)
    required final String riskName,
    @HiveField(2)
    required final List<String> riskSolutions,
  }) = _RiskAndSolutionsModel;
  factory  RiskAndSolutionsModel.fromJson(Map<String, dynamic> json) => _$RiskAndSolutionsModelFromJson(json);
}