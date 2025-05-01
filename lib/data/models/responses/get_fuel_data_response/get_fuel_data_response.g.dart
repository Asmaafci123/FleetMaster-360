// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_fuel_data_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GetFuelDataResponseAdapter extends TypeAdapter<GetFuelDataResponse> {
  @override
  final int typeId = 75;

  @override
  GetFuelDataResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GetFuelDataResponse(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as FuelDataModel,
    );
  }

  @override
  void write(BinaryWriter writer, GetFuelDataResponse obj) {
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
      other is GetFuelDataResponseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetFuelDataResponseImpl _$$GetFuelDataResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$GetFuelDataResponseImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: FuelDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GetFuelDataResponseImplToJson(
        _$GetFuelDataResponseImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
