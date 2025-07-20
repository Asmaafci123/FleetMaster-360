// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fuel_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FuelDataModelAdapter extends TypeAdapter<FuelDataModel> {
  @override
  final int typeId = 76;

  @override
  FuelDataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FuelDataModel(
      gasStations: (fields[0] as List).cast<GasStationModel>(),
      cashPaymentMethodModel:
          (fields[1] as List).cast<CashPaymentMethodModel>(),
      isConverted: fields[2] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, FuelDataModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.gasStations)
      ..writeByte(1)
      ..write(obj.cashPaymentMethodModel)
      ..writeByte(2)
      ..write(obj.isConverted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FuelDataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FuelDataModelImpl _$$FuelDataModelImplFromJson(Map<String, dynamic> json) =>
    _$FuelDataModelImpl(
      gasStations: (json['gasStations'] as List<dynamic>)
          .map((e) => GasStationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      cashPaymentMethodModel: (json['cashPaymentMethodModel'] as List<dynamic>)
          .map(
              (e) => CashPaymentMethodModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      isConverted: json['isConverted'] as bool,
    );

Map<String, dynamic> _$$FuelDataModelImplToJson(_$FuelDataModelImpl instance) =>
    <String, dynamic>{
      'gasStations': instance.gasStations,
      'cashPaymentMethodModel': instance.cashPaymentMethodModel,
      'isConverted': instance.isConverted,
    };
