
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'send_fuel_data_model.freezed.dart';
part 'send_fuel_data_model.g.dart';

@HiveType(typeId:310)// unique id
@freezed
class SendFuelDataModel with _$SendFuelDataModel{
  factory  SendFuelDataModel({
    @HiveField(0)
    required final bool? isConverted,
  }) = _SendFuelDataModel;
  factory  SendFuelDataModel.fromJson(Map<String, dynamic> json) => _$SendFuelDataModelFromJson(json);
}