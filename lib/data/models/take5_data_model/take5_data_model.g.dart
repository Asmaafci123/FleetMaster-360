// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'take5_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class Take5DataModelAdapter extends TypeAdapter<Take5DataModel> {
  @override
  final int typeId = 116;

  @override
  Take5DataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Take5DataModel(
      stepOne: (fields[0] as List?)?.cast<QuestionModel>(),
      onSiteRisks: (fields[1] as List?)?.cast<OnSiteRiskModel>(),
      locationQtyData: fields[2] as LocationQtyDataModel?,
      stepTwo: (fields[3] as List?)?.cast<QuestionModel>(),
      isConverted: fields[4] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, Take5DataModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.stepOne)
      ..writeByte(1)
      ..write(obj.onSiteRisks)
      ..writeByte(2)
      ..write(obj.locationQtyData)
      ..writeByte(3)
      ..write(obj.stepTwo)
      ..writeByte(4)
      ..write(obj.isConverted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Take5DataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$Take5DataModelImpl _$$Take5DataModelImplFromJson(Map<String, dynamic> json) =>
    _$Take5DataModelImpl(
      stepOne: (json['stepOne'] as List<dynamic>?)
          ?.map((e) => QuestionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      onSiteRisks: (json['onSiteRisks'] as List<dynamic>?)
          ?.map((e) => OnSiteRiskModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      locationQtyData: json['locationQtyData'] == null
          ? null
          : LocationQtyDataModel.fromJson(
              json['locationQtyData'] as Map<String, dynamic>),
      stepTwo: (json['stepTwo'] as List<dynamic>?)
          ?.map((e) => QuestionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      isConverted: json['isConverted'] as bool?,
    );

Map<String, dynamic> _$$Take5DataModelImplToJson(
        _$Take5DataModelImpl instance) =>
    <String, dynamic>{
      'stepOne': instance.stepOne,
      'onSiteRisks': instance.onSiteRisks,
      'locationQtyData': instance.locationQtyData,
      'stepTwo': instance.stepTwo,
      'isConverted': instance.isConverted,
    };
