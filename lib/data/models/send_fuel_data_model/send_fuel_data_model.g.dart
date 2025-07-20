// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_fuel_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SendFuelDataModelAdapter extends TypeAdapter<SendFuelDataModel> {
  @override
  final int typeId = 310;

  @override
  SendFuelDataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SendFuelDataModel(
      isConverted: fields[0] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, SendFuelDataModel obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.isConverted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SendFuelDataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SendFuelDataModelImpl _$$SendFuelDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SendFuelDataModelImpl(
      isConverted: json['isConverted'] as bool?,
    );

Map<String, dynamic> _$$SendFuelDataModelImplToJson(
        _$SendFuelDataModelImpl instance) =>
    <String, dynamic>{
      'isConverted': instance.isConverted,
    };
