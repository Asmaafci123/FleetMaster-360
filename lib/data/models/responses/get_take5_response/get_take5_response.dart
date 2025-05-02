import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../take5_data_model/take5_data_model.dart';
part 'get_take5_response.freezed.dart';
part 'get_take5_response.g.dart';

@HiveType(typeId: 112)
@freezed
class GetTake5ResponseModel with _$GetTake5ResponseModel{
  factory GetTake5ResponseModel({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final Take5DataModel? data,
  }) = _GetTake5ResponseModel;
  factory  GetTake5ResponseModel.fromJson(Map<String, dynamic> json) => _$GetTake5ResponseModelFromJson(json);
}