
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'stop_model.freezed.dart';
part 'stop_model.g.dart';

@HiveType(typeId:100)
@freezed
class StopModel with _$StopModel{
  factory  StopModel({
    @HiveField(0) required final String? causeOfFailure,
    @HiveField(1)
    required final String? wayOfDeal,
    @HiveField(2)
    required final String? driverComment,
    @HiveField(3)
    required final double? lat,
    @HiveField(4)
    required final double? lng,
    @HiveField(5)
    required final DateTime? startTime,
    @HiveField(6)
    required final String? type,
    @HiveField(7)
    required final String? responsibleOption,
    @HiveField(8)
    required final bool? isConverted,
  }) = _StopModel;
  factory  StopModel.fromJson(Map<String, dynamic> json) => _$StopModelFromJson(json);
}