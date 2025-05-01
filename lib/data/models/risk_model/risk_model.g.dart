// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'risk_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RiskModelAdapter extends TypeAdapter<RiskModel> {
  @override
  final int typeId = 5;

  @override
  RiskModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RiskModel(
      risk_ID: fields[0] as int?,
      risk_EN: fields[1] as String?,
      risk_AR: fields[2] as String?,
      lat: fields[3] as String?,
      long: fields[4] as String?,
      done: fields[5] as int?,
      distance: fields[6] as double?,
      active: fields[7] as dynamic,
      comment: fields[8] as String?,
      riskLevel: fields[9] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, RiskModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.risk_ID)
      ..writeByte(1)
      ..write(obj.risk_EN)
      ..writeByte(2)
      ..write(obj.risk_AR)
      ..writeByte(3)
      ..write(obj.lat)
      ..writeByte(4)
      ..write(obj.long)
      ..writeByte(5)
      ..write(obj.done)
      ..writeByte(6)
      ..write(obj.distance)
      ..writeByte(7)
      ..write(obj.active)
      ..writeByte(8)
      ..write(obj.comment)
      ..writeByte(9)
      ..write(obj.riskLevel);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RiskModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RiskModelImpl _$$RiskModelImplFromJson(Map<String, dynamic> json) =>
    _$RiskModelImpl(
      risk_ID: (json['risk_ID'] as num?)?.toInt(),
      risk_EN: json['risk_EN'] as String?,
      risk_AR: json['risk_AR'] as String?,
      lat: json['lat'] as String?,
      long: json['long'] as String?,
      done: (json['done'] as num?)?.toInt(),
      distance: (json['distance'] as num?)?.toDouble(),
      active: json['active'],
      comment: json['comment'] as String?,
      riskLevel: json['riskLevel'] as String?,
    );

Map<String, dynamic> _$$RiskModelImplToJson(_$RiskModelImpl instance) =>
    <String, dynamic>{
      'risk_ID': instance.risk_ID,
      'risk_EN': instance.risk_EN,
      'risk_AR': instance.risk_AR,
      'lat': instance.lat,
      'long': instance.long,
      'done': instance.done,
      'distance': instance.distance,
      'active': instance.active,
      'comment': instance.comment,
      'riskLevel': instance.riskLevel,
    };
