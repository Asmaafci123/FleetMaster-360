// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TripModelImpl _$$TripModelImplFromJson(Map<String, dynamic> json) =>
    _$TripModelImpl(
      truckNumber: json['truckNumber'] as String?,
      truckId: json['truckId'] as String?,
      tripId: json['tripId'] as String?,
      loadingDriver: json['loadingDriver'] as String?,
      roadDriver: json['roadDriver'] as String?,
      subTrips: (json['subTrips'] as List<dynamic>?)
          ?.map((e) => SubTripModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TripModelImplToJson(_$TripModelImpl instance) =>
    <String, dynamic>{
      'truckNumber': instance.truckNumber,
      'truckId': instance.truckId,
      'tripId': instance.tripId,
      'loadingDriver': instance.loadingDriver,
      'roadDriver': instance.roadDriver,
      'subTrips': instance.subTrips,
    };
