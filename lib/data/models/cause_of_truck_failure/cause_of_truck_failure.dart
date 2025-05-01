import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../precheck_question_model/preCheck_question_model.dart';
import '../trip_model/trip_model.dart';
import '../user_model/user_model.dart';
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