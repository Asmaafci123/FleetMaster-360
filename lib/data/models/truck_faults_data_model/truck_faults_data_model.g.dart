// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'truck_faults_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TruckFaultsDataModelAdapter extends TypeAdapter<TruckFaultsDataModel> {
  @override
  final int typeId = 57;

  @override
  TruckFaultsDataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TruckFaultsDataModel(
      startTime: fields[0] as DateTime?,
      truckFaults: (fields[1] as List).cast<TruckFaultsModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, TruckFaultsDataModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.startTime)
      ..writeByte(1)
      ..write(obj.truckFaults);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TruckFaultsDataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TruckFaultsDataModelImpl _$$TruckFaultsDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TruckFaultsDataModelImpl(
      startTime: json['startTime'] == null
          ? null
          : DateTime.parse(json['startTime'] as String),
      truckFaults: (json['truckFaults'] as List<dynamic>)
          .map((e) => TruckFaultsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TruckFaultsDataModelImplToJson(
        _$TruckFaultsDataModelImpl instance) =>
    <String, dynamic>{
      'startTime': instance.startTime?.toIso8601String(),
      'truckFaults': instance.truckFaults,
    };
