// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_stop_options_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GetStopOptionsResponseModelAdapter
    extends TypeAdapter<GetStopOptionsResponseModel> {
  @override
  final int typeId = 60;

  @override
  GetStopOptionsResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GetStopOptionsResponseModel(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as StopOptionsInfoDataModel?,
    );
  }

  @override
  void write(BinaryWriter writer, GetStopOptionsResponseModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.flag)
      ..writeByte(1)
      ..write(obj.message)
      ..writeByte(2)
      ..write(obj.data);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GetStopOptionsResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetStopOptionsResponseModelImpl _$$GetStopOptionsResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GetStopOptionsResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : StopOptionsInfoDataModel.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GetStopOptionsResponseModelImplToJson(
        _$GetStopOptionsResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
