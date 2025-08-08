// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_fuel_data_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SendFuelDataResponseAdapter extends TypeAdapter<SendFuelDataResponse> {
  @override
  final int typeId = 78;

  @override
  SendFuelDataResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SendFuelDataResponse(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as SendFuelDataModel?,
    );
  }

  @override
  void write(BinaryWriter writer, SendFuelDataResponse obj) {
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
      other is SendFuelDataResponseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SendFuelDataResponseImpl _$$SendFuelDataResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$SendFuelDataResponseImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : SendFuelDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SendFuelDataResponseImplToJson(
        _$SendFuelDataResponseImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
