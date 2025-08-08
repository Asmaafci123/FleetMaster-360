// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maintenance_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MaintenanceDataModelAdapter extends TypeAdapter<MaintenanceDataModel> {
  @override
  final int typeId = 82;

  @override
  MaintenanceDataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MaintenanceDataModel(
      causesOfTruckFailure:
          (fields[0] as List).cast<CauseOfTruckFailureModel>(),
      waysToDealWithTruckBreakdowns:
          (fields[1] as List).cast<WayToDealWithTruckBreakdownsModel>(),
      responsibleOptions: (fields[2] as List).cast<String>(),
      isConverted: fields[3] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, MaintenanceDataModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.causesOfTruckFailure)
      ..writeByte(1)
      ..write(obj.waysToDealWithTruckBreakdowns)
      ..writeByte(2)
      ..write(obj.responsibleOptions)
      ..writeByte(3)
      ..write(obj.isConverted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MaintenanceDataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MaintenanceDataModelImpl _$$MaintenanceDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$MaintenanceDataModelImpl(
      causesOfTruckFailure: (json['causesOfTruckFailure'] as List<dynamic>)
          .map((e) =>
              CauseOfTruckFailureModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      waysToDealWithTruckBreakdowns:
          (json['waysToDealWithTruckBreakdowns'] as List<dynamic>)
              .map((e) => WayToDealWithTruckBreakdownsModel.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      responsibleOptions: (json['responsibleOptions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      isConverted: json['isConverted'] as bool?,
    );

Map<String, dynamic> _$$MaintenanceDataModelImplToJson(
        _$MaintenanceDataModelImpl instance) =>
    <String, dynamic>{
      'causesOfTruckFailure': instance.causesOfTruckFailure,
      'waysToDealWithTruckBreakdowns': instance.waysToDealWithTruckBreakdowns,
      'responsibleOptions': instance.responsibleOptions,
      'isConverted': instance.isConverted,
    };
