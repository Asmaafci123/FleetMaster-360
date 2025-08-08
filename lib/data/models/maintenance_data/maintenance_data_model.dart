import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../cause_of_truck_failure/cause_of_truck_failure.dart';
import '../way_to_deal_with_truck_breakdowns/way_to_deal_with_truck_breakdowns.dart';
part 'maintenance_data_model.freezed.dart';
part 'maintenance_data_model.g.dart';

@HiveType(typeId: 82)
@freezed
class MaintenanceDataModel with _$MaintenanceDataModel {
  factory MaintenanceDataModel(
      {@HiveField(0)
      required final List<CauseOfTruckFailureModel> causesOfTruckFailure,
      @HiveField(1)
      required final List<WayToDealWithTruckBreakdownsModel>
          waysToDealWithTruckBreakdowns,
      @HiveField(2) required final List<String> responsibleOptions,
      @HiveField(3) required final bool? isConverted}) = _MaintenanceDataModel;
  factory MaintenanceDataModel.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceDataModelFromJson(json);
}
