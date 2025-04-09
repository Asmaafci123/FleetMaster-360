import 'package:fms/data/models/trip_model/trip_model.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../sub_trip/sub_trip.dart';
part 'get_sub_trip_details_response.freezed.dart';
part 'get_sub_trip_details_response.g.dart';

@HiveType(typeId: 33)// unique id
@freezed
class GetSubTripDetailsResponseModel with _$GetSubTripDetailsResponseModel{
  factory GetSubTripDetailsResponseModel({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final SubTripModel? data,
  }) = _GetSubTripDetailsResponseModel;
  factory  GetSubTripDetailsResponseModel.fromJson(Map<String, dynamic> json) => _$GetSubTripDetailsResponseModelFromJson(json);
}