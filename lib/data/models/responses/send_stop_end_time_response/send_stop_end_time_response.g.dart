// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_stop_end_time_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SendStopEndTimeResponseAdapter
    extends TypeAdapter<SendStopEndTimeResponse> {
  @override
  final int typeId = 320;

  @override
  SendStopEndTimeResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SendStopEndTimeResponse(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as SendStopEndTimeDataInfoModel?,
    );
  }

  @override
  void write(BinaryWriter writer, SendStopEndTimeResponse obj) {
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
      other is SendStopEndTimeResponseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SendStopEndTimeResponseImpl _$$SendStopEndTimeResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$SendStopEndTimeResponseImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : SendStopEndTimeDataInfoModel.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SendStopEndTimeResponseImplToJson(
        _$SendStopEndTimeResponseImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
