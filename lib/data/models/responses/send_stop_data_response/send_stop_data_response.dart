import 'package:fms/data/models/trip_model/trip_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'send_stop_data_response.freezed.dart';
part 'send_stop_data_response.g.dart';

@HiveType(typeId: 70)// unique id
@freezed
class SendStopDataResponseModel with _$SendStopDataResponseModel{
  factory SendStopDataResponseModel({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final String? data,
  }) = _SendStopDataResponseModel;
  factory  SendStopDataResponseModel.fromJson(Map<String, dynamic> json) => _$SendStopDataResponseModelFromJson(json);
}