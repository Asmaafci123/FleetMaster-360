import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'risk_add_model.freezed.dart';
part 'risk_add_model.g.dart';

@HiveType(typeId: 12)// unique id
@freezed
class RiskAddModel with _$RiskAddModel{
  factory RiskAddModel({
    @HiveField(0)
    final int? risk_ID,
    @HiveField(1)
    final String? risk_En,
    @HiveField(2)
    final String? risk_Ar,
    @HiveField(3)
    final String? lat,
    @HiveField(4)
    final String? long,
    @HiveField(5)
    final double? distance,
    @HiveField(6)
    final String? comment,
    @HiveField(7)
    final String? riskLevel,
    @HiveField(8)
    final String? status,
    @HiveField(9)
    final String? mobileNumber,
    @HiveField(10)
    final String? shipment_Id,
    @HiveField(11)
    final String? country,
    @HiveField(12)
    final String? company,
  }) = _RiskAddModel;
  factory  RiskAddModel.fromJson(Map<String, dynamic> json) => _$RiskAddModelFromJson(json);
}
