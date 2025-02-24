// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TripModelImpl _$$TripModelImplFromJson(Map<String, dynamic> json) =>
    _$TripModelImpl(
      shipmentNumber: json['shipmentNumber'] as String,
      truckNumber: json['truckNumber'] as String,
      drivers: (json['drivers'] as List<dynamic>)
          .map((e) => DriverModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TripModelImplToJson(_$TripModelImpl instance) =>
    <String, dynamic>{
      'shipmentNumber': instance.shipmentNumber,
      'truckNumber': instance.truckNumber,
      'drivers': instance.drivers,
    };
