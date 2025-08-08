import 'package:fms/data/models/location_model/location_model.dart';
import 'package:fms/data/models/trip_model/trip_model.dart';
import 'package:fms/data/models/user_model/user_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_data_model.freezed.dart';
part 'home_data_model.g.dart';

@HiveType(typeId: 35)
@freezed
class HomeDataModel with _$HomeDataModel {
  factory HomeDataModel({
    @HiveField(0) final bool? isConverted,
    @HiveField(1) required final UserModel driver,
    @HiveField(2) required final List<TripModel> trips,
    @HiveField(3) required int userUnSeenNotificationCount,
    @HiveField(4) required LocationModel? plant,
    @HiveField(5) required String? screen,
  }) = _HomeDataModel;
  factory HomeDataModel.fromJson(Map<String, dynamic> json) =>
      _$HomeDataModelFromJson(json);
}
