// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_current_trip_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetCurrentTripResponseModelImpl _$$GetCurrentTripResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GetCurrentTripResponseModelImpl(
      message: json['message'] as String,
      data: TripModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GetCurrentTripResponseModelImplToJson(
        _$GetCurrentTripResponseModelImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };
