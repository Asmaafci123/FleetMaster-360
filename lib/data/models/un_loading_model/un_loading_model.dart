import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'un_loading_model.freezed.dart';
part 'un_loading_model.g.dart';

@HiveType(typeId: 121)
@freezed
class Take5OperationModel with _$Take5OperationModel {
  factory Take5OperationModel(
      {@HiveField(0) required final double? receivedQty,
      @HiveField(1) required final int? hours,
      @HiveField(2) required final int? minutes,
      @HiveField(3) required final int? seconds,
      @HiveField(4) required final double? lat,
      @HiveField(5) required final double? lng,
      @HiveField(6) required final bool? locationStatus,
      @HiveField(7) required final DateTime? dateTime}) = _Take5OperationModel;
  factory Take5OperationModel.fromJson(Map<String, dynamic> json) =>
      _$Take5OperationModelFromJson(json);
}
