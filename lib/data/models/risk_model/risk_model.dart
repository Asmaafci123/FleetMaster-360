import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'risk_model.freezed.dart';
part 'risk_model.g.dart';

@HiveType(typeId: 5)// unique id
@freezed
class RiskModel with _$RiskModel  {
  factory RiskModel({
    @HiveField(0)
    final int? risk_ID,
    @HiveField(1)
     final String? risk_EN,
    @HiveField(2)
    final String? risk_AR,
    @HiveField(3)
     final String? lat,
    @HiveField(4)
     final String? long,
    @HiveField(5)
     final int? done,
    @HiveField(6)
    final double? distance,
    @HiveField(7)
     final dynamic active,
    @HiveField(8)
     final String? comment,
    @HiveField(8)
   final String? riskLevel,
  }) = _RiskModel;
  factory  RiskModel.fromJson(Map<String, dynamic> json) => _$RiskModelFromJson(json);
}
