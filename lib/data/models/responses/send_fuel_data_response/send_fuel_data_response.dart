import 'package:fms/data/models/send_fuel_data_model/send_fuel_data_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'send_fuel_data_response.freezed.dart';
part 'send_fuel_data_response.g.dart';

@HiveType(typeId: 78) // unique id
@freezed
class SendFuelDataResponse with _$SendFuelDataResponse {
  factory SendFuelDataResponse({
    @HiveField(0) required final bool flag,
    @HiveField(1) required final String message,
    @HiveField(2) required final SendFuelDataModel? data,
  }) = _SendFuelDataResponse;
  factory SendFuelDataResponse.fromJson(Map<String, dynamic> json) =>
      _$SendFuelDataResponseFromJson(json);
}
