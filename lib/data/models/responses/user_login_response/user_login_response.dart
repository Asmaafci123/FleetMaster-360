import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../user_login_data/user_login_data_model.dart';
part 'user_login_response.freezed.dart';
part 'user_login_response.g.dart';

@HiveType(typeId: 23)// unique id
@freezed
class UserLoginResponseModel with _$UserLoginResponseModel{
  factory UserLoginResponseModel ({
    @HiveField(0)
    required bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final UserLoginDataModel data,
  }) = _UserLoginResponseModel;
  factory  UserLoginResponseModel.fromJson(Map<String, dynamic> json) => _$UserLoginResponseModelFromJson(json);
}