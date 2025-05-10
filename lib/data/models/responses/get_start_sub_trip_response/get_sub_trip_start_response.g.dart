// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_sub_trip_start_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GetSubTripStartResponseAdapter
    extends TypeAdapter<GetSubTripStartResponse> {
  @override
  final int typeId = 200;

  @override
  GetSubTripStartResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GetSubTripStartResponse(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as SubTripStartDataModel,
    );
  }

  @override
  void write(BinaryWriter writer, GetSubTripStartResponse obj) {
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
      other is GetSubTripStartResponseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetSubTripStartResponseImpl _$$GetSubTripStartResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$GetSubTripStartResponseImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data:
          SubTripStartDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GetSubTripStartResponseImplToJson(
        _$GetSubTripStartResponseImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
