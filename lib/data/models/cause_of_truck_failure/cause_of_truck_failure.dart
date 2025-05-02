import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'cause_of_truck_failure.freezed.dart';
part 'cause_of_truck_failure.g.dart';

@HiveType(typeId: 80)
@freezed
class CauseOfTruckFailureModel with _$CauseOfTruckFailureModel{
  factory CauseOfTruckFailureModel({
    @HiveField(0) required final String? id,
    @HiveField(1)
    required final String? name,
  }) = _CauseOfTruckFailureModel;
  factory CauseOfTruckFailureModel.fromJson(Map<String, dynamic> json) => _$CauseOfTruckFailureModelFromJson(json);
}