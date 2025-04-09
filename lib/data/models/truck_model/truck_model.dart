import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'truck_model.freezed.dart';
part 'truck_model.g.dart';

@HiveType(typeId: 18)// unique id
@freezed
class TruckModel with _$TruckModel{
  factory TruckModel({
    @HiveField(0)
    required final String? truckNumber,
    @HiveField(1)
    required final String?  truckId,
    @HiveField(2)
    required final String? truckStatus,
    @HiveField(3)
    required final double? truckLocationLat,
    @HiveField(4)
    required final double? truckLocationLong,
    @HiveField(5)
    required final String? truckLastCheck,
    @HiveField(6)
    required final String? truckLastLocation,
    @HiveField(7)
    required final String? truckModel,
    @HiveField(8)
    required final String? truckYear,
    @HiveField(9)
    required final String? truckManufacturer,
    @HiveField(10)
    required final String? truckChassis,
    @HiveField(11)
    required final String? truckEngine,
    @HiveField(12)
    required final String? truckLicenseNumber,
    @HiveField(13)
    required final String? truckPhoneNumber,
    @HiveField(14)
    required final String? deviceId,
  }) = _TruckModel;
  factory  TruckModel.fromJson(Map<String, dynamic> json) => _$TruckModelFromJson(json);
}

