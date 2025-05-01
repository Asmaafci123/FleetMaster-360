// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'truck_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TruckModelAdapter extends TypeAdapter<TruckModel> {
  @override
  final int typeId = 18;

  @override
  TruckModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TruckModel(
      truckNumber: fields[0] as String?,
      truckId: fields[1] as String?,
      truckStatus: fields[2] as String?,
      truckLocationLat: fields[3] as double?,
      truckLocationLong: fields[4] as double?,
      truckLastCheck: fields[5] as String?,
      truckLastLocation: fields[6] as String?,
      truckModel: fields[7] as String?,
      truckYear: fields[8] as String?,
      truckManufacturer: fields[9] as String?,
      truckChassis: fields[10] as String?,
      truckEngine: fields[11] as String?,
      truckLicenseNumber: fields[12] as String?,
      truckPhoneNumber: fields[13] as String?,
      deviceId: fields[14] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, TruckModel obj) {
    writer
      ..writeByte(15)
      ..writeByte(0)
      ..write(obj.truckNumber)
      ..writeByte(1)
      ..write(obj.truckId)
      ..writeByte(2)
      ..write(obj.truckStatus)
      ..writeByte(3)
      ..write(obj.truckLocationLat)
      ..writeByte(4)
      ..write(obj.truckLocationLong)
      ..writeByte(5)
      ..write(obj.truckLastCheck)
      ..writeByte(6)
      ..write(obj.truckLastLocation)
      ..writeByte(7)
      ..write(obj.truckModel)
      ..writeByte(8)
      ..write(obj.truckYear)
      ..writeByte(9)
      ..write(obj.truckManufacturer)
      ..writeByte(10)
      ..write(obj.truckChassis)
      ..writeByte(11)
      ..write(obj.truckEngine)
      ..writeByte(12)
      ..write(obj.truckLicenseNumber)
      ..writeByte(13)
      ..write(obj.truckPhoneNumber)
      ..writeByte(14)
      ..write(obj.deviceId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TruckModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TruckModelImpl _$$TruckModelImplFromJson(Map<String, dynamic> json) =>
    _$TruckModelImpl(
      truckNumber: json['truckNumber'] as String?,
      truckId: json['truckId'] as String?,
      truckStatus: json['truckStatus'] as String?,
      truckLocationLat: (json['truckLocationLat'] as num?)?.toDouble(),
      truckLocationLong: (json['truckLocationLong'] as num?)?.toDouble(),
      truckLastCheck: json['truckLastCheck'] as String?,
      truckLastLocation: json['truckLastLocation'] as String?,
      truckModel: json['truckModel'] as String?,
      truckYear: json['truckYear'] as String?,
      truckManufacturer: json['truckManufacturer'] as String?,
      truckChassis: json['truckChassis'] as String?,
      truckEngine: json['truckEngine'] as String?,
      truckLicenseNumber: json['truckLicenseNumber'] as String?,
      truckPhoneNumber: json['truckPhoneNumber'] as String?,
      deviceId: json['deviceId'] as String?,
    );

Map<String, dynamic> _$$TruckModelImplToJson(_$TruckModelImpl instance) =>
    <String, dynamic>{
      'truckNumber': instance.truckNumber,
      'truckId': instance.truckId,
      'truckStatus': instance.truckStatus,
      'truckLocationLat': instance.truckLocationLat,
      'truckLocationLong': instance.truckLocationLong,
      'truckLastCheck': instance.truckLastCheck,
      'truckLastLocation': instance.truckLastLocation,
      'truckModel': instance.truckModel,
      'truckYear': instance.truckYear,
      'truckManufacturer': instance.truckManufacturer,
      'truckChassis': instance.truckChassis,
      'truckEngine': instance.truckEngine,
      'truckLicenseNumber': instance.truckLicenseNumber,
      'truckPhoneNumber': instance.truckPhoneNumber,
      'deviceId': instance.deviceId,
    };
