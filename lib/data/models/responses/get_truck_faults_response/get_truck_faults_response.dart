
import 'package:fms/data/models/truck_faults_model/truck_faults_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../truck_faults_data_model/truck_faults_data_model.dart';
part 'get_truck_faults_response.freezed.dart';
part 'get_truck_faults_response.g.dart';

@HiveType(typeId: 51)
@freezed
class GetTruckFaultsResponseModel with _$GetTruckFaultsResponseModel{
  factory GetTruckFaultsResponseModel({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final TruckFaultsDataModel data,
  }) = _GetTruckFaultsResponseModel;
  factory GetTruckFaultsResponseModel.fromJson(Map<String, dynamic> json) => _$GetTruckFaultsResponseModelFromJson(json);
}