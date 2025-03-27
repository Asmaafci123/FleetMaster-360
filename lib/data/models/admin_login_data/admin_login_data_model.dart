import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../token_model/token_model.dart';
part 'admin_login_data_model.freezed.dart';
part 'admin_login_data_model.g.dart';

@HiveType(typeId: 20)// unique id
@freezed
class AdminLoginDataModel with _$AdminLoginDataModel {
  factory AdminLoginDataModel ({
    @HiveField(0)
    required final TokenModel tokenModel,
    @HiveField(1)
    required final int? userNumber,
    @HiveField(2)
    required final bool? termsAndConditionsAccept,
  }) = _AdminLoginDataModel;
  factory  AdminLoginDataModel.fromJson(Map<String, dynamic> json) => _$AdminLoginDataModelFromJson(json);
}