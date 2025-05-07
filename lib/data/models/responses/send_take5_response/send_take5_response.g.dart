// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_take5_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SendTake5ResponseModelAdapter
    extends TypeAdapter<SendTake5ResponseModel> {
  @override
  final int typeId = 151;

  @override
  SendTake5ResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SendTake5ResponseModel(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as TripUpdates?,
    );
  }

  @override
  void write(BinaryWriter writer, SendTake5ResponseModel obj) {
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
      other is SendTake5ResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SendTake5ResponseModelImpl _$$SendTake5ResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SendTake5ResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : TripUpdates.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SendTake5ResponseModelImplToJson(
        _$SendTake5ResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
