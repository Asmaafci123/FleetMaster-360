import 'package:fms/data/models/maintenance_data/maintenance_data_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'get_maintenance_data_response.freezed.dart';
part 'get_maintenance_data_response.g.dart';

@HiveType(typeId: 85)// unique id
@freezed
class GetMaintenanceDataResponse with _$GetMaintenanceDataResponse{
  factory GetMaintenanceDataResponse({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final MaintenanceDataModel data,
  }) = _GetMaintenanceDataResponse;
  factory GetMaintenanceDataResponse.fromJson(Map<String, dynamic> json) => _$GetMaintenanceDataResponseFromJson(json);
}