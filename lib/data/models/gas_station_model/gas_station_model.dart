import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../trip_model/trip_model.dart';
import '../user_model/user_model.dart';
part 'gas_station_model.freezed.dart';
part 'gas_station_model.g.dart';

@HiveType(typeId:71)
@freezed
class GasStationModel with _$GasStationModel{
  factory GasStationModel({
    @HiveField(0) required final String id,
    @HiveField(1) required final String name,
    @HiveField(2) required final double lat,
    @HiveField(3) required final double lng,
  }) = _GasStationModel;
  factory  GasStationModel.fromJson(Map<String, dynamic> json) => _$GasStationModelFromJson(json);
}