import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'user_model.freezed.dart';
part 'user_model.g.dart';

@HiveType(typeId: 1)// unique id
@freezed
class UserModel with _$UserModel{
  factory UserModel({
    @HiveField(0)
    required final String userNumber,
    @HiveField(1)
    required final String userName,
    @HiveField(2)
    required final String userPhoneNumber,
  }) = _UserModel;
  factory  UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
}