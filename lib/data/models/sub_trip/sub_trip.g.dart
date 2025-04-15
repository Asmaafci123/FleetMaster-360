// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sub_trip.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubTripModelImpl _$$SubTripModelImplFromJson(Map<String, dynamic> json) =>
    _$SubTripModelImpl(
      truckNumber: json['truckNumber'] as String?,
      truckId: json['truckId'] as String,
      tripId: json['tripId'] as String?,
      material: json['material'] as String?,
      quantity: (json['quantity'] as num?)?.toDouble(),
      status: json['status'] as String?,
      start: (json['start'] as num?)?.toInt(),
      fromAddress: json['fromAddress'] as String?,
      toAddress: json['toAddress'] as String?,
      fromDate: json['fromDate'] as String?,
      toDate: json['toDate'] as String?,
      fromLocations: (json['fromLocations'] as List<dynamic>?)
          ?.map((e) => LocationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      toLocations: (json['toLocations'] as List<dynamic>?)
          ?.map((e) => LocationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$SubTripModelImplToJson(_$SubTripModelImpl instance) =>
    <String, dynamic>{
      'truckNumber': instance.truckNumber,
      'truckId': instance.truckId,
      'tripId': instance.tripId,
      'material': instance.material,
      'quantity': instance.quantity,
      'status': instance.status,
      'start': instance.start,
      'fromAddress': instance.fromAddress,
      'toAddress': instance.toAddress,
      'fromDate': instance.fromDate,
      'toDate': instance.toDate,
      'fromLocations': instance.fromLocations,
      'toLocations': instance.toLocations,
    };
