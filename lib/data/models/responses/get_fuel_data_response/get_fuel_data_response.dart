import 'package:fms/data/models/trip_model/trip_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../fuel_data/fuel_data_model.dart';
part 'get_fuel_data_response.freezed.dart';
part 'get_fuel_data_response.g.dart';

@HiveType(typeId: 75)// unique id
@freezed
class GetFuelDataResponse with _$GetFuelDataResponse{
  factory GetFuelDataResponse({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final FuelDataModel data,
  }) = _GetFuelDataResponse;
  factory GetFuelDataResponse.fromJson(Map<String, dynamic> json) => _$GetFuelDataResponseFromJson(json);
}