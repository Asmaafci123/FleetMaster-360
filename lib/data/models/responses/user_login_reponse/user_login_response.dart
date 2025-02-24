import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../user_login_data/user_login_data.dart';
part 'user_login_response.freezed.dart';
part 'user_login_response.g.dart';

@HiveType(typeId: 4)// unique id
@freezed
class UserLoginResponseModel with _$UserLoginResponseModel{
  factory UserLoginResponseModel ({
    @HiveField(0)
    required final String message,
    @HiveField(1)
    required final UserLoginDataModel data,
  }) = _UserLoginResponseModel;
  factory  UserLoginResponseModel.fromJson(Map<String, dynamic> json) => _$UserLoginResponseModelFromJson(json);
}