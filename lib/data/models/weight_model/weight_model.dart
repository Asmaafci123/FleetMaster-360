import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'weight_model.freezed.dart';
part 'weight_model.g.dart';

@HiveType(typeId: 220)// unique id
@freezed
class WeightModel with _$WeightModel{
  factory WeightModel({
    @HiveField(0)
    required final DateTime? startTime,
    @HiveField(1)
    required final DateTime? endTime,
    @HiveField(2)
    required final double? weight,
  }) = _WeightModel;
  factory  WeightModel.fromJson(Map<String, dynamic> json) => _$WeightModelFromJson(json);
}