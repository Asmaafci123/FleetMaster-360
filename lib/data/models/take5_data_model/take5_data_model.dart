import 'package:fms/data/models/onsite_risk_model/onsite_risk_model.dart';
import 'package:fms/data/models/question_model/question_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../location_qty_data_model/location_qty_data_model.dart';
part 'take5_data_model.freezed.dart';
part 'take5_data_model.g.dart';

@HiveType(typeId:116)
@freezed
class Take5DataModel with _$Take5DataModel{
  factory  Take5DataModel({
    @HiveField(0)
    required final List<QuestionModel>? stepOne,
    @HiveField(1)
    required final List<OnSiteRiskModel> onSiteRisks,
    @HiveField(2)
    required final LocationQtyDataModel? locationQtyData,
    @HiveField(3)
    required final List<QuestionModel>? stepTwo,
  }) = _Take5DataModel;
  factory  Take5DataModel.fromJson(Map<String, dynamic> json) => _$Take5DataModelFromJson(json);
}