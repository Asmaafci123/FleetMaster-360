import 'package:fms/data/models/trip_model/trip_model.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../home_data_model/home_data_model.dart';
part 'get_trips_response.freezed.dart';
part 'get_trips_response.g.dart';

@HiveType(typeId: 27)
@freezed
class GetTripsResponseModel with _$GetTripsResponseModel{
  factory GetTripsResponseModel({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final HomeDataModel data,
  }) = _GetTripsResponseModel;
  factory  GetTripsResponseModel.fromJson(Map<String, dynamic> json) => _$GetTripsResponseModelFromJson(json);
}