import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'truck_model.freezed.dart';
part 'truck_model.g.dart';

@HiveType(typeId: 18)// unique id
@freezed
class TruckModel with _$TruckModel{
  factory TruckModel({
    @HiveField(0)
    required final String truckNumber,
    @HiveField(1)
    required final String truckId,
    @HiveField(2)
    required final String truckStatus,
    @HiveField(3)
    required final double truckLocationLat,
    @HiveField(4)
    required final double truckLocationLong,
    @HiveField(5)
    required final String truckLastCheck,
    @HiveField(6)
    required final String truckLastLocation,
  }) = _TruckModel;
  factory  TruckModel.fromJson(Map<String, dynamic> json) => _$TruckModelFromJson(json);
}

