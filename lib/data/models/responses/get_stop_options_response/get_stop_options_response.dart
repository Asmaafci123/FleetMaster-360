
import 'package:fms/data/models/stop_option_model/stop_option_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'get_stop_options_response.freezed.dart';
part 'get_stop_options_response.g.dart';

@HiveType(typeId:60)// unique id
@freezed
class GetStopOptionsResponseModel with _$GetStopOptionsResponseModel{
  factory GetStopOptionsResponseModel({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final List<StopOptionModel>? data,
  }) = _GetStopOptionsResponseModel;
  factory GetStopOptionsResponseModel.fromJson(Map<String, dynamic> json) => _$GetStopOptionsResponseModelFromJson(json);
}