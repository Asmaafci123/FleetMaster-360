import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../driver_model/driver_model.dart';
part 'trip_model.freezed.dart';
part 'trip_model.g.dart';

@HiveType(typeId: 7)// unique id
@freezed
class TripModel with _$TripModel  {
  factory TripModel({
    @HiveField(0)
    required final String shipmentNumber,
    @HiveField(1)
    required final String truckNumber,
    @HiveField(2)
    required final List<DriverModel> drivers ,
  }) = _TripModel;
  factory  TripModel.fromJson(Map<String, dynamic> json) => _$TripModelFromJson(json);
}