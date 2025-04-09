import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../token_model/token_model.dart';
part 'user_login_data_model.freezed.dart';
part 'user_login_data_model.g.dart';

@HiveType(typeId: 20)// unique id
@freezed
class UserLoginDataModel with _$UserLoginDataModel {
  factory UserLoginDataModel ({
    @HiveField(0)
    required final TokenModel tokenModel,
    @HiveField(1)
    required final int? userNumber,
    @HiveField(2)
    required final bool? termsAndConditionsAccept,
  }) = _UserLoginDataModel;
  factory  UserLoginDataModel.fromJson(Map<String, dynamic> json) => _$UserLoginDataModelFromJson(json);
}