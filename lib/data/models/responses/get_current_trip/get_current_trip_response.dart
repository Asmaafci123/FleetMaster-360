import 'package:fms/data/models/trip_model/trip_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'get_current_trip_response.freezed.dart';
part 'get_current_trip_response.g.dart';

@HiveType(typeId: 4)// unique id
@freezed
class GetCurrentTripResponseModel with _$GetCurrentTripResponseModel{
  factory GetCurrentTripResponseModel({
    @HiveField(0)
    required final String message,
    @HiveField(1)
    required final TripModel data,
  }) = _GetCurrentTripResponseModel;
  factory  GetCurrentTripResponseModel.fromJson(Map<String, dynamic> json) => _$GetCurrentTripResponseModelFromJson(json);
}