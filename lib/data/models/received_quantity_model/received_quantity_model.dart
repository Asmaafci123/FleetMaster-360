import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'received_quantity_model.freezed.dart';
part 'received_quantity_model.g.dart';

@HiveType(typeId:114)
@freezed
class ReceivedQuantityModel with _$ReceivedQuantityModel{
  factory ReceivedQuantityModel({
    @HiveField(0)
    required final double? qty,
    @HiveField(1)
    required final DateTime? receivedDateTime,
  }) = _ReceivedQuantityModel;
  factory ReceivedQuantityModel.fromJson(Map<String, dynamic> json) => _$ReceivedQuantityModelFromJson(json);
}