// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_truck_faults_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GetTruckFaultsResponseModelAdapter
    extends TypeAdapter<GetTruckFaultsResponseModel> {
  @override
  final int typeId = 51;

  @override
  GetTruckFaultsResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GetTruckFaultsResponseModel(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as TruckFaultsDataModel,
    );
  }

  @override
  void write(BinaryWriter writer, GetTruckFaultsResponseModel obj) {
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
      other is GetTruckFaultsResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetTruckFaultsResponseModelImpl _$$GetTruckFaultsResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GetTruckFaultsResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: TruckFaultsDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GetTruckFaultsResponseModelImplToJson(
        _$GetTruckFaultsResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
