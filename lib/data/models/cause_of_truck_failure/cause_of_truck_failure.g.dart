// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cause_of_truck_failure.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CauseOfTruckFailureModelAdapter
    extends TypeAdapter<CauseOfTruckFailureModel> {
  @override
  final int typeId = 80;

  @override
  CauseOfTruckFailureModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CauseOfTruckFailureModel(
      id: fields[0] as String?,
      name: fields[1] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, CauseOfTruckFailureModel obj) {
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
      other is CauseOfTruckFailureModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CauseOfTruckFailureModelImpl _$$CauseOfTruckFailureModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CauseOfTruckFailureModelImpl(
      id: json['id'] as String?,
      name: json['name'] as String?,
    );

Map<String, dynamic> _$$CauseOfTruckFailureModelImplToJson(
        _$CauseOfTruckFailureModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
