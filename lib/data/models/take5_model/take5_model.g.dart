// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'take5_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class Take5ModelAdapter extends TypeAdapter<Take5Model> {
  @override
  final int typeId = 111;

  @override
  Take5Model read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Take5Model(
      step1: (fields[0] as List).cast<QuestionModel>(),
      onSiteRisks: (fields[1] as List).cast<OnSiteRiskModel>(),
      step2: (fields[2] as List).cast<QuestionModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, Take5Model obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.step1)
      ..writeByte(1)
      ..write(obj.onSiteRisks)
      ..writeByte(2)
      ..write(obj.step2);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Take5ModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$Take5ModelImpl _$$Take5ModelImplFromJson(Map<String, dynamic> json) =>
    _$Take5ModelImpl(
      step1: (json['step1'] as List<dynamic>)
          .map((e) => QuestionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      onSiteRisks: (json['onSiteRisks'] as List<dynamic>)
          .map((e) => OnSiteRiskModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      step2: (json['step2'] as List<dynamic>)
          .map((e) => QuestionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$Take5ModelImplToJson(_$Take5ModelImpl instance) =>
    <String, dynamic>{
      'step1': instance.step1,
      'onSiteRisks': instance.onSiteRisks,
      'step2': instance.step2,
    };
