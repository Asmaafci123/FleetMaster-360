// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onsite_risk_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class OnSiteRiskModelAdapter extends TypeAdapter<OnSiteRiskModel> {
  @override
  final int typeId = 110;

  @override
  OnSiteRiskModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OnSiteRiskModel(
      id: fields[0] as int,
      name: fields[1] as String,
      category: fields[2] as String,
      waysToDealWithOnSiteRisk: (fields[3] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, OnSiteRiskModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.category)
      ..writeByte(3)
      ..write(obj.waysToDealWithOnSiteRisk);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OnSiteRiskModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OnSiteRiskModelImpl _$$OnSiteRiskModelImplFromJson(
        Map<String, dynamic> json) =>
    _$OnSiteRiskModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      category: json['category'] as String,
      waysToDealWithOnSiteRisk:
          (json['waysToDealWithOnSiteRisk'] as List<dynamic>)
              .map((e) => e as String)
              .toList(),
    );

Map<String, dynamic> _$$OnSiteRiskModelImplToJson(
        _$OnSiteRiskModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'category': instance.category,
      'waysToDealWithOnSiteRisk': instance.waysToDealWithOnSiteRisk,
    };
