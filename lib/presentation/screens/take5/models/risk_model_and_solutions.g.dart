// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'risk_model_and_solutions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RiskAndSolutionsModelImpl _$$RiskAndSolutionsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RiskAndSolutionsModelImpl(
      riskType: json['riskType'] as String,
      riskName: json['riskName'] as String,
      riskSolutions: (json['riskSolutions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$RiskAndSolutionsModelImplToJson(
        _$RiskAndSolutionsModelImpl instance) =>
    <String, dynamic>{
      'riskType': instance.riskType,
      'riskName': instance.riskName,
      'riskSolutions': instance.riskSolutions,
    };
