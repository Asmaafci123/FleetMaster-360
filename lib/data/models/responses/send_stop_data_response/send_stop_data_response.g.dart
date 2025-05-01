// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_stop_data_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SendStopDataResponseModelAdapter
    extends TypeAdapter<SendStopDataResponseModel> {
  @override
  final int typeId = 70;

  @override
  SendStopDataResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SendStopDataResponseModel(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, SendStopDataResponseModel obj) {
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
      other is SendStopDataResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SendStopDataResponseModelImpl _$$SendStopDataResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SendStopDataResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: json['data'] as String?,
    );

Map<String, dynamic> _$$SendStopDataResponseModelImplToJson(
        _$SendStopDataResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
