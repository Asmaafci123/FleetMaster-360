import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'get_truck_maintenance_result_response.freezed.dart';
part 'get_truck_maintenance_result_response.g.dart';

@HiveType(typeId: 53)
@freezed
class GetTruckMaintenanceResultResponseModel with _$GetTruckMaintenanceResultResponseModel{
  factory GetTruckMaintenanceResultResponseModel({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final TruckModel? data,
  }) = _GetTruckMaintenanceResultResponseModel;
  factory GetTruckMaintenanceResultResponseModel.fromJson(Map<String, dynamic> json) => _$GetTruckMaintenanceResultResponseModelFromJson(json);
}