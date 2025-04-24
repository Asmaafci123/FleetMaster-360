import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../truck_faults_model/truck_faults_model.dart';
part 'truck_faults_data_model.freezed.dart';
part 'truck_faults_data_model.g.dart';

@HiveType(typeId: 57)
@freezed
class TruckFaultsDataModel with _$TruckFaultsDataModel{
  factory TruckFaultsDataModel({
    @HiveField(0) required final DateTime? startTime,
    @HiveField(1)
    required final List<TruckFaultsModel> truckFaults,
  }) = _TruckFaultsDataModel;
  factory  TruckFaultsDataModel.fromJson(Map<String, dynamic> json) => _$TruckFaultsDataModelFromJson(json);
}