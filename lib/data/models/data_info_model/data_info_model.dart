import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../trip_model/trip_model.dart';
import '../user_model/user_model.dart';
part 'data_info_model.freezed.dart';
part 'data_info_model.g.dart';

@HiveType(typeId: 43)
@freezed
class DataInfoModel with _$DataInfoModel {
  factory DataInfoModel ({
    @HiveField(0) required final String route,
    @HiveField(1) required final bool? isConverted,
  }) = _DataInfoModel;
  factory  DataInfoModel.fromJson(Map<String, dynamic> json) => _$DataInfoModelFromJson(json);
}