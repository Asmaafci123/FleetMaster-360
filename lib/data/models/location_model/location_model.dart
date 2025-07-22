import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'location_model.freezed.dart';
part 'location_model.g.dart';

@HiveType(typeId: 29)
@freezed
class LocationModel with _$LocationModel{
  factory LocationModel({
    @HiveField(0) required final int? tripLocationId,
    @HiveField(1) required final String? customerName,
    @HiveField(2) required final String? customerPhoneNumber,
    @HiveField(3) required final String? recipientName,
    @HiveField(4) required final String? recipientPhoneNumber,
    @HiveField(5) required final bool? locationStatus,
    @HiveField(6) required final String? address,
    @HiveField(7) required final String? materialType,
    @HiveField(8) required final double? lat,
    @HiveField(9) required final double? lng,
    @HiveField(10) required final double? qty,
    @HiveField(11) required final double? remainqty,
    @HiveField(12) required final int? locationType,
    @HiveField(13) required final bool? arrivalFlag,
  }) = _LocationModel;
  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);
}
