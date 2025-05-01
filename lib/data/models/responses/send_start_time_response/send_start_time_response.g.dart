// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_start_time_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SendStartTimeResponseAdapter extends TypeAdapter<SendStartTimeResponse> {
  @override
  final int typeId = 86;

  @override
  SendStartTimeResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SendStartTimeResponse(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as StopModel?,
    );
  }

  @override
  void write(BinaryWriter writer, SendStartTimeResponse obj) {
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
      other is SendStartTimeResponseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SendStartTimeResponseImpl _$$SendStartTimeResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$SendStartTimeResponseImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : StopModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SendStartTimeResponseImplToJson(
        _$SendStartTimeResponseImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
