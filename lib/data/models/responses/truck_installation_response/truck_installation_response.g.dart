// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'truck_installation_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class InstallTruckResponseModelAdapter
    extends TypeAdapter<InstallTruckResponseModel> {
  @override
  final int typeId = 24;

  @override
  InstallTruckResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return InstallTruckResponseModel(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as TruckModel,
    );
  }

  @override
  void write(BinaryWriter writer, InstallTruckResponseModel obj) {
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
      other is InstallTruckResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InstallTruckResponseModelImpl _$$InstallTruckResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$InstallTruckResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: TruckModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$InstallTruckResponseModelImplToJson(
        _$InstallTruckResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
