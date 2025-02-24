import 'package:fms/data/models/risk_model/risk_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'get_all_risks_response.freezed.dart';
part 'get_all_risks_response.g.dart';

@HiveType(typeId: 2)// unique id
@freezed
class GetAllRisksResponseModel with _$GetAllRisksResponseModel{
  factory GetAllRisksResponseModel({
    @HiveField(0)
    required final String message,
    @HiveField(1)
    required final List<RiskModel> data,
  }) = _GetAllRisksResponseModel;
  factory  GetAllRisksResponseModel.fromJson(Map<String, dynamic> json) => _$GetAllRisksResponseModelFromJson(json);
}