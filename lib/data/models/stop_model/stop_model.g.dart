// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stop_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StopModelAdapter extends TypeAdapter<StopModel> {
  @override
  final int typeId = 100;

  @override
  StopModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StopModel(
      causeOfFailure: fields[0] as String?,
      wayOfDeal: fields[1] as String?,
      driverComment: fields[2] as String?,
      lat: fields[3] as double?,
      lng: fields[4] as double?,
      startTime: fields[5] as DateTime?,
      type: fields[6] as String?,
      responsibleOption: fields[7] as String?,
      isConverted: fields[8] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, StopModel obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.causeOfFailure)
      ..writeByte(1)
      ..write(obj.wayOfDeal)
      ..writeByte(2)
      ..write(obj.driverComment)
      ..writeByte(3)
      ..write(obj.lat)
      ..writeByte(4)
      ..write(obj.lng)
      ..writeByte(5)
      ..write(obj.startTime)
      ..writeByte(6)
      ..write(obj.type)
      ..writeByte(7)
      ..write(obj.responsibleOption)
      ..writeByte(8)
      ..write(obj.isConverted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StopModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StopModelImpl _$$StopModelImplFromJson(Map<String, dynamic> json) =>
    _$StopModelImpl(
      causeOfFailure: json['causeOfFailure'] as String?,
      wayOfDeal: json['wayOfDeal'] as String?,
      driverComment: json['driverComment'] as String?,
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
      startTime: json['startTime'] == null
          ? null
          : DateTime.parse(json['startTime'] as String),
      type: json['type'] as String?,
      responsibleOption: json['responsibleOption'] as String?,
      isConverted: json['isConverted'] as bool?,
    );

Map<String, dynamic> _$$StopModelImplToJson(_$StopModelImpl instance) =>
    <String, dynamic>{
      'causeOfFailure': instance.causeOfFailure,
      'wayOfDeal': instance.wayOfDeal,
      'driverComment': instance.driverComment,
      'lat': instance.lat,
      'lng': instance.lng,
      'startTime': instance.startTime?.toIso8601String(),
      'type': instance.type,
      'responsibleOption': instance.responsibleOption,
      'isConverted': instance.isConverted,
    };
