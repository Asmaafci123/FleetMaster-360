import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'driver_model.freezed.dart';
part 'driver_model.g.dart';

@HiveType(typeId: 1)// unique id
@freezed
class DriverModel with _$DriverModel  {
  factory DriverModel({
    @HiveField(0)
    required final String driverNumber,
    @HiveField(1)
    required final String driverName,
    @HiveField(2)
    required final String driverRole,
  }) = _DriverModel;
  factory  DriverModel.fromJson(Map<String, dynamic> json) => _$DriverModelFromJson(json);
}