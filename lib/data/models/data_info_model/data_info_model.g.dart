// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_info_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DataInfoModelAdapter extends TypeAdapter<DataInfoModel> {
  @override
  final int typeId = 43;

  @override
  DataInfoModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DataInfoModel(
      route: fields[0] as String,
      isConverted: fields[1] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, DataInfoModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.route)
      ..writeByte(1)
      ..write(obj.isConverted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DataInfoModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DataInfoModelImpl _$$DataInfoModelImplFromJson(Map<String, dynamic> json) =>
    _$DataInfoModelImpl(
      route: json['route'] as String,
      isConverted: json['isConverted'] as bool?,
    );

Map<String, dynamic> _$$DataInfoModelImplToJson(_$DataInfoModelImpl instance) =>
    <String, dynamic>{
      'route': instance.route,
      'isConverted': instance.isConverted,
    };
