import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../stop_model/stop_model.dart';
part 'send_start_time_response.freezed.dart';
part 'send_start_time_response.g.dart';

@HiveType(typeId:86)
@freezed
class SendStartTimeResponse with _$SendStartTimeResponse {
  factory SendStartTimeResponse ({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final StopModel? data,
  }) = _SendStartTimeResponse;
  factory SendStartTimeResponse.fromJson(Map<String, dynamic> json) => _$SendStartTimeResponseFromJson(json);
}