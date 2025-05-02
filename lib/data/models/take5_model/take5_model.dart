import 'package:fms/data/models/onsite_risk_model/onsite_risk_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../question_model/question_model.dart';
part 'take5_model.freezed.dart';
part 'take5_model.g.dart';

@HiveType(typeId: 111)
@freezed
class Take5Model with _$Take5Model{
  factory Take5Model({
    @HiveField(0) required final List<QuestionModel>step1,
    @HiveField(1) required final List<OnSiteRiskModel> onSiteRisks,
    @HiveField(2) required final List<QuestionModel>step2,
  }) = _Take5Model;
  factory  Take5Model.fromJson(Map<String, dynamic> json) => _$Take5ModelFromJson(json);
}