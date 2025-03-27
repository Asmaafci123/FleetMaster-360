// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_truck_collection_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetTucksCollectionResponseModelImpl
    _$$GetTucksCollectionResponseModelImplFromJson(Map<String, dynamic> json) =>
        _$GetTucksCollectionResponseModelImpl(
          message: json['message'] as String,
          data: (json['data'] as List<dynamic>)
              .map((e) => TruckModel.fromJson(e as Map<String, dynamic>))
              .toList(),
        );

Map<String, dynamic> _$$GetTucksCollectionResponseModelImplToJson(
        _$GetTucksCollectionResponseModelImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };
