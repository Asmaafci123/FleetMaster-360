// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'received_quantity_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ReceivedQuantityModelAdapter extends TypeAdapter<ReceivedQuantityModel> {
  @override
  final int typeId = 114;

  @override
  ReceivedQuantityModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ReceivedQuantityModel(
      qty: fields[0] as double?,
      receivedDateTime: fields[1] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, ReceivedQuantityModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.qty)
      ..writeByte(1)
      ..write(obj.receivedDateTime);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReceivedQuantityModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReceivedQuantityModelImpl _$$ReceivedQuantityModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ReceivedQuantityModelImpl(
      qty: (json['qty'] as num?)?.toDouble(),
      receivedDateTime: json['receivedDateTime'] == null
          ? null
          : DateTime.parse(json['receivedDateTime'] as String),
    );

Map<String, dynamic> _$$ReceivedQuantityModelImplToJson(
        _$ReceivedQuantityModelImpl instance) =>
    <String, dynamic>{
      'qty': instance.qty,
      'receivedDateTime': instance.receivedDateTime?.toIso8601String(),
    };
