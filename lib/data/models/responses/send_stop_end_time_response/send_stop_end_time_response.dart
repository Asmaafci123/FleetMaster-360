import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../send_stop_end_time_data_info_model/send_stop_end_time_data_info_model.dart';
part 'send_stop_end_time_response.freezed.dart';
part 'send_stop_end_time_response.g.dart';

@HiveType(typeId:320)// unique id
@freezed
class SendStopEndTimeResponse with _$SendStopEndTimeResponse{
  factory SendStopEndTimeResponse({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final SendStopEndTimeDataInfoModel? data,
  }) = _SendStopEndTimeResponse;
  factory SendStopEndTimeResponse.fromJson(Map<String, dynamic> json) => _$SendStopEndTimeResponseFromJson(json);
}