import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'destination_model.freezed.dart';
part 'destination_model.g.dart';

@HiveType(typeId: 29) // unique id
@freezed
class LocationModel with _$LocationModel{
  factory LocationModel({
    @HiveField(0) required final String? customerName,
    @HiveField(1) required final String? customerPhoneNumber,
    @HiveField(2) required final String? recipientName,
    @HiveField(3) required final String? recipientPhoneNumber,
    @HiveField(4) required final String? status,
    @HiveField(5) required final String? from,
    @HiveField(6) required final String? to,
    @HiveField(7) required final String? dateFrom,
    @HiveField(8) required final String? dateTo,
    @HiveField(9) required final double? latFrom,
    @HiveField(10) required final double? latTo,
    @HiveField(11) required final double? qty,
  }) = _LocationModel;
  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);
}
