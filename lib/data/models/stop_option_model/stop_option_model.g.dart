// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stop_option_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StopOptionModelAdapter extends TypeAdapter<StopOptionModel> {
  @override
  final int typeId = 58;

  @override
  StopOptionModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StopOptionModel(
      id: fields[0] as String?,
      label: fields[1] as String?,
      iconBath: fields[2] as String?,
      color: fields[3] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, StopOptionModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.label)
      ..writeByte(2)
      ..write(obj.iconBath)
      ..writeByte(3)
      ..write(obj.color);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StopOptionModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StopOptionModelImpl _$$StopOptionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$StopOptionModelImpl(
      id: json['id'] as String?,
      label: json['label'] as String?,
      iconBath: json['iconBath'] as String?,
      color: json['color'] as String?,
    );

Map<String, dynamic> _$$StopOptionModelImplToJson(
        _$StopOptionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'iconBath': instance.iconBath,
      'color': instance.color,
    };
