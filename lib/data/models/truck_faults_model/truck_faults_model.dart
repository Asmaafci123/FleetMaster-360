import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'truck_faults_model.freezed.dart';
part 'truck_faults_model.g.dart';

@HiveType(typeId: 50)
@freezed
class TruckFaultsModel with _$TruckFaultsModel{
  factory TruckFaultsModel({
    @HiveField(0) required final String? shortDescription,
    @HiveField(1) required final String? longDescription,
    @HiveField(2) required final int? severityLevel,
  }) = _TruckFaultsModel;
  factory  TruckFaultsModel.fromJson(Map<String, dynamic> json) => _$TruckFaultsModelFromJson(json);
}