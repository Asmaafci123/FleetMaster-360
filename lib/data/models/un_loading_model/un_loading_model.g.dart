// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'un_loading_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class Take5UnLoadingModelAdapter extends TypeAdapter<Take5UnLoadingModel> {
  @override
  final int typeId = 121;

  @override
  Take5UnLoadingModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Take5UnLoadingModel(
      receivedQty: fields[0] as double?,
      hours: fields[1] as int?,
      minutes: fields[2] as int?,
      seconds: fields[3] as int?,
      lat: fields[4] as double?,
      lng: fields[5] as double?,
      locationStatus: fields[6] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, Take5UnLoadingModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.receivedQty)
      ..writeByte(1)
      ..write(obj.hours)
      ..writeByte(2)
      ..write(obj.minutes)
      ..writeByte(3)
      ..write(obj.seconds)
      ..writeByte(4)
      ..write(obj.lat)
      ..writeByte(5)
      ..write(obj.lng)
      ..writeByte(6)
      ..write(obj.locationStatus);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Take5UnLoadingModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$Take5UnLoadingModelImpl _$$Take5UnLoadingModelImplFromJson(
        Map<String, dynamic> json) =>
    _$Take5UnLoadingModelImpl(
      receivedQty: (json['receivedQty'] as num?)?.toDouble(),
      hours: (json['hours'] as num?)?.toInt(),
      minutes: (json['minutes'] as num?)?.toInt(),
      seconds: (json['seconds'] as num?)?.toInt(),
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
      locationStatus: json['locationStatus'] as bool?,
    );

Map<String, dynamic> _$$Take5UnLoadingModelImplToJson(
        _$Take5UnLoadingModelImpl instance) =>
    <String, dynamic>{
      'receivedQty': instance.receivedQty,
      'hours': instance.hours,
      'minutes': instance.minutes,
      'seconds': instance.seconds,
      'lat': instance.lat,
      'lng': instance.lng,
      'locationStatus': instance.locationStatus,
    };
