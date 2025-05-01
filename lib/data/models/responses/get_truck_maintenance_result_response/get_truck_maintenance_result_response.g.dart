// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_truck_maintenance_result_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GetTruckMaintenanceResultResponseModelAdapter
    extends TypeAdapter<GetTruckMaintenanceResultResponseModel> {
  @override
  final int typeId = 53;

  @override
  GetTruckMaintenanceResultResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GetTruckMaintenanceResultResponseModel(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as TruckModel?,
    );
  }

  @override
  void write(BinaryWriter writer, GetTruckMaintenanceResultResponseModel obj) {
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
      other is GetTruckMaintenanceResultResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetTruckMaintenanceResultResponseModelImpl
    _$$GetTruckMaintenanceResultResponseModelImplFromJson(
            Map<String, dynamic> json) =>
        _$GetTruckMaintenanceResultResponseModelImpl(
          flag: json['flag'] as bool,
          message: json['message'] as String,
          data: json['data'] == null
              ? null
              : TruckModel.fromJson(json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$GetTruckMaintenanceResultResponseModelImplToJson(
        _$GetTruckMaintenanceResultResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
