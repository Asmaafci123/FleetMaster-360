
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../truck_model/truck_model.dart';
part 'truck_installation_response.freezed.dart';
part 'truck_installation_response.g.dart';

@HiveType(typeId: 24)// unique id
@freezed
class InstallTruckResponseModel with _$InstallTruckResponseModel{
  factory InstallTruckResponseModel({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final TruckModel data,
  }) = _InstallTruckResponseModel;
  factory  InstallTruckResponseModel.fromJson(Map<String, dynamic> json) => _$InstallTruckResponseModelFromJson(json);
}