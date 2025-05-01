// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'risk_model_and_solutions.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RiskAndSolutionsModelAdapter extends TypeAdapter<RiskAndSolutionsModel> {
  @override
  final int typeId = 20;

  @override
  RiskAndSolutionsModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RiskAndSolutionsModel(
      riskType: fields[0] as String,
      riskName: fields[1] as String,
      riskSolutions: (fields[2] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, RiskAndSolutionsModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.riskType)
      ..writeByte(1)
      ..write(obj.riskName)
      ..writeByte(2)
      ..write(obj.riskSolutions);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RiskAndSolutionsModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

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
