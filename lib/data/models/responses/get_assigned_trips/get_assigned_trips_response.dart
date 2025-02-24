import 'package:fms/data/models/trip_model/trip_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'get_assigned_trips_response.freezed.dart';
part 'get_assigned_trips_response.g.dart';

@HiveType(typeId: 3)// unique id
@freezed
class GetAssignedTripsResponseModel with _$GetAssignedTripsResponseModel{
  factory GetAssignedTripsResponseModel({
    @HiveField(0)
    required final String message,
    @HiveField(1)
    required final List<TripModel> data,
  }) = _GetAssignedTripsResponseModel;
  factory  GetAssignedTripsResponseModel.fromJson(Map<String, dynamic> json) => _$GetAssignedTripsResponseModelFromJson(json);
}