import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../weight_model/weight_model.dart';
part 'weight_data_model.freezed.dart';
part 'weight_data_model.g.dart';

@HiveType(typeId: 221)// unique id
@freezed
class WeightDataModel with _$WeightDataModel{
  factory WeightDataModel({
    @HiveField(0)
    required final WeightModel? emptyWeight,
    @HiveField(1)
    required final WeightModel? grossWeight,
  }) = _WeightDataModel;
  factory  WeightDataModel.fromJson(Map<String, dynamic> json) => _$WeightDataModelFromJson(json);
}