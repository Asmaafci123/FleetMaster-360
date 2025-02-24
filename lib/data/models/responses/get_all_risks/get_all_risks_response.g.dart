// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_risks_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetAllRisksResponseModelImpl _$$GetAllRisksResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GetAllRisksResponseModelImpl(
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => RiskModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GetAllRisksResponseModelImplToJson(
        _$GetAllRisksResponseModelImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };
