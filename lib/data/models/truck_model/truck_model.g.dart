// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'truck_model.dart';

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
