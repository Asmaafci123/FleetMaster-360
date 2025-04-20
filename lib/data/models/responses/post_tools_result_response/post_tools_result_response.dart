import 'package:fms/data/models/trip_model/trip_model.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data_info_model/data_info_model.dart';
import '../../home_data_model/home_data_model.dart';
part 'post_tools_result_response.freezed.dart';
part 'post_tools_result_response.g.dart';

@HiveType(typeId: 45)
@freezed
class PostToolsResultResponseModel with _$PostToolsResultResponseModel{
  factory PostToolsResultResponseModel({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final  DataInfoModel data,
  }) = _PostToolsResultResponseModel;
  factory  PostToolsResultResponseModel.fromJson(Map<String, dynamic> json) => _$PostToolsResultResponseModelFromJson(json);
}