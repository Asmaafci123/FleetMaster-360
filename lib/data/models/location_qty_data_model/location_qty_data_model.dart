import 'package:fms/data/models/question_model/question_model.dart';
import 'package:fms/data/models/risk_model/risk_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../received_quantity_model/received_quantity_model.dart';
part 'location_qty_data_model.freezed.dart';
part 'location_qty_data_model.g.dart';

@HiveType(typeId:115)
@freezed
class LocationQtyDataModel with _$LocationQtyDataModel{
  factory LocationQtyDataModel({
    @HiveField(0)
    required final double? totalQty,
    @HiveField(1)
    required final double? remainingQty,
    @HiveField(2)
    required final List<ReceivedQuantityModel>?receivedQuantities,
  }) = _LocationQtyDataModel;
  factory  LocationQtyDataModel.fromJson(Map<String, dynamic> json) => _$LocationQtyDataModelFromJson(json);
}