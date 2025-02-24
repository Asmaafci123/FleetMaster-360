// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_assigned_trips_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetAssignedTripsResponseModelImpl
    _$$GetAssignedTripsResponseModelImplFromJson(Map<String, dynamic> json) =>
        _$GetAssignedTripsResponseModelImpl(
          message: json['message'] as String,
          data: (json['data'] as List<dynamic>)
              .map((e) => TripModel.fromJson(e as Map<String, dynamic>))
              .toList(),
        );

Map<String, dynamic> _$$GetAssignedTripsResponseModelImplToJson(
        _$GetAssignedTripsResponseModelImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };
