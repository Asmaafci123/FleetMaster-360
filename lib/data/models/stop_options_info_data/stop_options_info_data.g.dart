// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stop_options_info_data.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StopOptionsInfoDataModelAdapter
    extends TypeAdapter<StopOptionsInfoDataModel> {
  @override
  final int typeId = 305;

  @override
  StopOptionsInfoDataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StopOptionsInfoDataModel(
      isConverted: fields[0] as bool,
      stopOptions: (fields[1] as List?)?.cast<StopOptionModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, StopOptionsInfoDataModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.isConverted)
      ..writeByte(1)
      ..write(obj.stopOptions);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StopOptionsInfoDataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StopOptionsInfoDataModelImpl _$$StopOptionsInfoDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$StopOptionsInfoDataModelImpl(
      isConverted: json['isConverted'] as bool,
      stopOptions: (json['stopOptions'] as List<dynamic>?)
          ?.map((e) => StopOptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$StopOptionsInfoDataModelImplToJson(
        _$StopOptionsInfoDataModelImpl instance) =>
    <String, dynamic>{
      'isConverted': instance.isConverted,
      'stopOptions': instance.stopOptions,
    };
