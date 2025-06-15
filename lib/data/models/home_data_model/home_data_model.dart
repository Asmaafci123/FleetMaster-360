import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../trip_model/trip_model.dart';
import '../user_model/user_model.dart';
part 'home_data_model.freezed.dart';
part 'home_data_model.g.dart';

@HiveType(typeId: 35)
@freezed
class HomeDataModel with _$HomeDataModel{
  factory HomeDataModel({
  @HiveField(0) required final UserModel driver,
  @HiveField(1)
  required final List<TripModel> trips,
  @HiveField(2)
  required int userUnSeenNotificationCount,
  }) = _HomeDataModel;
  factory  HomeDataModel.fromJson(Map<String, dynamic> json) => _$HomeDataModelFromJson(json);
}