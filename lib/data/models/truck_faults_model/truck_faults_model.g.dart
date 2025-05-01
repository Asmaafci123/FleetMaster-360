// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'truck_faults_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TruckFaultsModelAdapter extends TypeAdapter<TruckFaultsModel> {
  @override
  final int typeId = 50;

  @override
  TruckFaultsModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TruckFaultsModel(
      shortDescription: fields[0] as String?,
      longDescription: fields[1] as String?,
      severityLevel: fields[2] as int?,
    );
  }

  @override
  void write(BinaryWriter writer, TruckFaultsModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.shortDescription)
      ..writeByte(1)
      ..write(obj.longDescription)
      ..writeByte(2)
      ..write(obj.severityLevel);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TruckFaultsModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TruckFaultsModelImpl _$$TruckFaultsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TruckFaultsModelImpl(
      shortDescription: json['shortDescription'] as String?,
      longDescription: json['longDescription'] as String?,
      severityLevel: (json['severityLevel'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$TruckFaultsModelImplToJson(
        _$TruckFaultsModelImpl instance) =>
    <String, dynamic>{
      'shortDescription': instance.shortDescription,
      'longDescription': instance.longDescription,
      'severityLevel': instance.severityLevel,
    };
