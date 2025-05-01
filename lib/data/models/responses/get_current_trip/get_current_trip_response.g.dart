// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_current_trip_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GetCurrentTripResponseModelAdapter
    extends TypeAdapter<GetCurrentTripResponseModel> {
  @override
  final int typeId = 4;

  @override
  GetCurrentTripResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GetCurrentTripResponseModel(
      message: fields[0] as String,
      data: fields[1] as TripModel,
    );
  }

  @override
  void write(BinaryWriter writer, GetCurrentTripResponseModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.message)
      ..writeByte(1)
      ..write(obj.data);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GetCurrentTripResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetCurrentTripResponseModelImpl _$$GetCurrentTripResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GetCurrentTripResponseModelImpl(
      message: json['message'] as String,
      data: TripModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GetCurrentTripResponseModelImplToJson(
        _$GetCurrentTripResponseModelImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };
