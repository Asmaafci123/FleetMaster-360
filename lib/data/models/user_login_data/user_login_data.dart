import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../token_model/token_model.dart';
part 'user_login_data.freezed.dart';
part 'user_login_data.g.dart';

@HiveType(typeId: 8)// unique id
@freezed
class UserLoginDataModel with _$UserLoginDataModel {
  factory UserLoginDataModel ({
    @HiveField(0)
    required final TokenModel tokenModel,
    @HiveField(1)
    required final String userNumber,
  }) = _UserLoginDataModel;
  factory  UserLoginDataModel.fromJson(Map<String, dynamic> json) => _$UserLoginDataModelFromJson(json);
}