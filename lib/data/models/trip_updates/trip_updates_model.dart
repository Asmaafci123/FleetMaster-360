import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../location_model/location_model.dart';
part 'trip_updates_model.freezed.dart';
part 'trip_updates_model.g.dart';

@HiveType(typeId: 150)
@freezed
class TripUpdates with _$TripUpdates {
  factory TripUpdates({
    @HiveField(0) required final bool? parentFlag,
    @HiveField(1) required final bool? subTripFlag,
    @HiveField(2) required final LocationModel? plant,
    @HiveField(3) required final bool? isConverted,
  }) = _TripUpdates;
  factory TripUpdates.fromJson(Map<String, dynamic> json) =>
      _$TripUpdatesFromJson(json);
}
