import 'package:fms/data/models/cash_payment_method_model/cash_payment_method_model.dart';
import 'package:fms/data/models/gas_station_model/gas_station_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'fuel_data_model.freezed.dart';
part 'fuel_data_model.g.dart';

@HiveType(typeId: 76)
@freezed
class FuelDataModel with _$FuelDataModel {
  factory FuelDataModel(
      {@HiveField(0) required final List<GasStationModel> gasStations,
      @HiveField(1)
      required final List<CashPaymentMethodModel> cashPaymentMethodModel,
      @HiveField(2) required final bool isConverted}) = _FuelDataModel;
  factory FuelDataModel.fromJson(Map<String, dynamic> json) =>
      _$FuelDataModelFromJson(json);
}
