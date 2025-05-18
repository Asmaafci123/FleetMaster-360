import 'package:fms/data/models/trip_model/trip_model.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:fms/data/models/user_model/user_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../weight_data_model/weight_data_model.dart';
part 'get_weight_response.freezed.dart';
part 'get_weight_response.g.dart';

@HiveType(typeId:251)
@freezed
class GetWeightResponseModel with _$GetWeightResponseModel{
  factory GetWeightResponseModel({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final WeightDataModel? data,
  }) = _GetWeightResponseModel;
  factory  GetWeightResponseModel.fromJson(Map<String, dynamic> json) => _$GetWeightResponseModelFromJson(json);
}