import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../admin_login_data/admin_login_data_model.dart';
import '../../user_login_data/user_login_data.dart';
part 'admin_login_response.freezed.dart';
part 'admin_login_response.g.dart';

@HiveType(typeId: 23)// unique id
@freezed
class AdminLoginResponseModel with _$AdminLoginResponseModel{
  factory AdminLoginResponseModel ({
    @HiveField(0)
    required bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final AdminLoginDataModel data,
  }) = _AdminLoginResponseModel;
  factory  AdminLoginResponseModel.fromJson(Map<String, dynamic> json) => _$AdminLoginResponseModelFromJson(json);
}