import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../sub_trip/sub_trip.dart';
import '../user_model/user_model.dart';
part 'trip_model.freezed.dart';
part 'trip_model.g.dart';

@HiveType(typeId: 7) // unique id
@freezed
class TripModel with _$TripModel {
  factory TripModel(
      {@HiveField(0) required final String? truckNumber,
      @HiveField(1) required final String? truckId,
      @HiveField(2) required final String? tripId,
      @HiveField(3) required final String? loadingDriver,
      @HiveField(4) required final String? roadDriver,
      @HiveField(5) required final List<SubTripModel>? subTrips,
      }) = _TripModel;
  factory TripModel.fromJson(Map<String, dynamic> json) =>
      _$TripModelFromJson(json);
}