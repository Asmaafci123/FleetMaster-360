// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_maintenance_data_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GetMaintenanceDataResponseAdapter
    extends TypeAdapter<GetMaintenanceDataResponse> {
  @override
  final int typeId = 85;

  @override
  GetMaintenanceDataResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GetMaintenanceDataResponse(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as MaintenanceDataModel,
    );
  }

  @override
  void write(BinaryWriter writer, GetMaintenanceDataResponse obj) {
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
      other is GetMaintenanceDataResponseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetMaintenanceDataResponseImpl _$$GetMaintenanceDataResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$GetMaintenanceDataResponseImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: MaintenanceDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GetMaintenanceDataResponseImplToJson(
        _$GetMaintenanceDataResponseImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
