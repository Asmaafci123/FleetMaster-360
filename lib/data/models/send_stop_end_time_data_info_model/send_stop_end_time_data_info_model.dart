import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'send_stop_end_time_data_info_model.freezed.dart';
part 'send_stop_end_time_data_info_model.g.dart';

@HiveType(typeId:330)// unique id
@freezed
class SendStopEndTimeDataInfoModel with _$SendStopEndTimeDataInfoModel {
  factory SendStopEndTimeDataInfoModel({
    @HiveField(0)
    required final bool? isConverted,
    @HiveField(1)
    required final String? maintenanceFeedback,
  }) = _SendStopEndTimeDataInfoModel;
  factory SendStopEndTimeDataInfoModel .fromJson(Map<String, dynamic> json) => _$SendStopEndTimeDataInfoModelFromJson(json);
}