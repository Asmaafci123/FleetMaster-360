import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../driver_model/driver_model.dart';
part 'user_data_model.freezed.dart';
part 'user_data_model.g.dart';

@HiveType(typeId: 11)// unique id
@freezed
class UserDataModel with _$UserDataModel  {
  factory UserDataModel({
    @HiveField(0)
    required final String mobile,
    @HiveField(1)
    required final String shipmentId,
    @HiveField(2)
    required final String country,
    @HiveField(3)
    required final String supportNo,
    @HiveField(4)
    required final String company,
    @HiveField(5)
    required final String destination,
  }) = _UserDataModel;
  factory  UserDataModel.fromJson(Map<String, dynamic> json) => _$UserDataModelFromJson(json);
}