import 'package:fms/data/models/stop_option_model/stop_option_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'stop_options_info_data.freezed.dart';
part 'stop_options_info_data.g.dart';

@HiveType(typeId:305)
@freezed
class StopOptionsInfoDataModel with _$StopOptionsInfoDataModel{
  factory StopOptionsInfoDataModel({
    @HiveField(0)
    required final bool isConverted,
    @HiveField(1)
    required final List<StopOptionModel>? stopOptions,
  }) = _StopOptionsInfoDataModel;
  factory StopOptionsInfoDataModel.fromJson(Map<String, dynamic> json) => _$StopOptionsInfoDataModelFromJson(json);
}