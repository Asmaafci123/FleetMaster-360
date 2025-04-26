
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'stop_option_model.freezed.dart';
part 'stop_option_model.g.dart';

@HiveType(typeId: 58)
@freezed
class StopOptionModel with _$StopOptionModel{
  factory StopOptionModel({
    @HiveField(0) required final String? id,
    @HiveField(1)
    required final String? label,
    @HiveField(2)
    required final String? iconBath,
    @HiveField(3)
    required final String? color,
  }) = _StopOptionModel;
  factory  StopOptionModel.fromJson(Map<String, dynamic> json) => _$StopOptionModelFromJson(json);
}