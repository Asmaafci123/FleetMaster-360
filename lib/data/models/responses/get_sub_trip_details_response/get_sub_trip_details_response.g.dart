// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_sub_trip_details_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetSubTripDetailsResponseModelImpl
    _$$GetSubTripDetailsResponseModelImplFromJson(Map<String, dynamic> json) =>
        _$GetSubTripDetailsResponseModelImpl(
          flag: json['flag'] as bool,
          message: json['message'] as String,
          data: json['data'] == null
              ? null
              : SubTripModel.fromJson(json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$GetSubTripDetailsResponseModelImplToJson(
        _$GetSubTripDetailsResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
