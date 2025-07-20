import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../location_model/location_model.dart';
part 'sub_trip.freezed.dart';
part 'sub_trip.g.dart';

@HiveType(typeId: 29) // unique id
@freezed
class SubTripModel with _$SubTripModel {
  factory SubTripModel({
    @HiveField(0) required final String? truckNumber,
    @HiveField(1) required final String truckId,
    @HiveField(2) required final String? tripId,
    @HiveField(3) required final String? material,
    @HiveField(4) required final double? quantity,
    @HiveField(5) required final String? status,
    @HiveField(6) required final int? start,
    @HiveField(7) required final String? fromAddress,
    @HiveField(8) required final String? toAddress,
    @HiveField(9) required final String? fromDate,
    @HiveField(10) required final String? toDate,
    @HiveField(11) required final int? tripType,
    @HiveField(12) required final List<LocationModel>? fromLocations,
    @HiveField(13) required final List<LocationModel>? toLocations,
    @HiveField(14) required final bool? isConverted,
  }) = _SubTripModel;
  factory SubTripModel.fromJson(Map<String, dynamic> json) =>
      _$SubTripModelFromJson(json);
}
