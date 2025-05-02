import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'onsite_risk_model.freezed.dart';
part 'onsite_risk_model.g.dart';

@HiveType(typeId: 110)
@freezed
class OnSiteRiskModel with _$OnSiteRiskModel{
  factory OnSiteRiskModel({
    @HiveField(0) required final int id,
    @HiveField(1) required final String name,
    @HiveField(2) required final String category,
    @HiveField(3) required final List<String>waysToDealWithOnSiteRisk,
  }) = _OnSiteRiskModel;
  factory  OnSiteRiskModel.fromJson(Map<String, dynamic> json) => _$OnSiteRiskModelFromJson(json);
}