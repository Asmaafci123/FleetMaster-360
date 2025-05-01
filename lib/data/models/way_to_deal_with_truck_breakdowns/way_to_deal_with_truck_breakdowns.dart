import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'way_to_deal_with_truck_breakdowns.freezed.dart';
part 'way_to_deal_with_truck_breakdowns.g.dart';

@HiveType(typeId: 81)
@freezed
class WayToDealWithTruckBreakdownsModel with _$WayToDealWithTruckBreakdownsModel{
  factory WayToDealWithTruckBreakdownsModel({
    @HiveField(0) required final String? id,
    @HiveField(1)
    required final String? name,
  }) = _WayToDealWithTruckBreakdownsModel;
  factory WayToDealWithTruckBreakdownsModel.fromJson(Map<String, dynamic> json) => _$WayToDealWithTruckBreakdownsModelFromJson(json);
}