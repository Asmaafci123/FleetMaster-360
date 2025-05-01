// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'way_to_deal_with_truck_breakdowns.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class WayToDealWithTruckBreakdownsModelAdapter
    extends TypeAdapter<WayToDealWithTruckBreakdownsModel> {
  @override
  final int typeId = 81;

  @override
  WayToDealWithTruckBreakdownsModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WayToDealWithTruckBreakdownsModel(
      id: fields[0] as String?,
      name: fields[1] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, WayToDealWithTruckBreakdownsModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WayToDealWithTruckBreakdownsModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WayToDealWithTruckBreakdownsModelImpl
    _$$WayToDealWithTruckBreakdownsModelImplFromJson(
            Map<String, dynamic> json) =>
        _$WayToDealWithTruckBreakdownsModelImpl(
          id: json['id'] as String?,
          name: json['name'] as String?,
        );

Map<String, dynamic> _$$WayToDealWithTruckBreakdownsModelImplToJson(
        _$WayToDealWithTruckBreakdownsModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
