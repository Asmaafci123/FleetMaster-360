// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_updates_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TripUpdatesAdapter extends TypeAdapter<TripUpdates> {
  @override
  final int typeId = 150;

  @override
  TripUpdates read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TripUpdates(
      parentFlag: fields[0] as bool?,
      subTripFlag: fields[1] as bool?,
      plant: fields[2] as LocationModel?,
      isConverted: fields[3] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, TripUpdates obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.parentFlag)
      ..writeByte(1)
      ..write(obj.subTripFlag)
      ..writeByte(2)
      ..write(obj.plant)
      ..writeByte(3)
      ..write(obj.isConverted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TripUpdatesAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TripUpdatesImpl _$$TripUpdatesImplFromJson(Map<String, dynamic> json) =>
    _$TripUpdatesImpl(
      parentFlag: json['parentFlag'] as bool?,
      subTripFlag: json['subTripFlag'] as bool?,
      plant: json['plant'] == null
          ? null
          : LocationModel.fromJson(json['plant'] as Map<String, dynamic>),
      isConverted: json['isConverted'] as bool?,
    );

Map<String, dynamic> _$$TripUpdatesImplToJson(_$TripUpdatesImpl instance) =>
    <String, dynamic>{
      'parentFlag': instance.parentFlag,
      'subTripFlag': instance.subTripFlag,
      'plant': instance.plant,
      'isConverted': instance.isConverted,
    };
