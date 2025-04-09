import 'package:fms/data/models/trip_model/trip_model.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:fms/data/models/user_model/user_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'get_user_info_response.freezed.dart';
part 'get_user_info_response.g.dart';

@HiveType(typeId:32)
@freezed
class GetUserInfoResponseModel with _$GetUserInfoResponseModel{
  factory GetUserInfoResponseModel({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final UserModel data,
  }) = _GetUserInfoResponseModel;
  factory  GetUserInfoResponseModel.fromJson(Map<String, dynamic> json) => _$GetUserInfoResponseModelFromJson(json);
}