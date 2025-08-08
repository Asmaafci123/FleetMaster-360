// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weight_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class WeightDataModelAdapter extends TypeAdapter<WeightDataModel> {
  @override
  final int typeId = 221;

  @override
  WeightDataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WeightDataModel(
      emptyWeight: fields[0] as WeightModel?,
      grossWeight: fields[1] as WeightModel?,
    );
  }

  @override
  void write(BinaryWriter writer, WeightDataModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.emptyWeight)
      ..writeByte(1)
      ..write(obj.grossWeight);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WeightDataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WeightDataModelImpl _$$WeightDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WeightDataModelImpl(
      emptyWeight: json['emptyWeight'] == null
          ? null
          : WeightModel.fromJson(json['emptyWeight'] as Map<String, dynamic>),
      grossWeight: json['grossWeight'] == null
          ? null
          : WeightModel.fromJson(json['grossWeight'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$WeightDataModelImplToJson(
        _$WeightDataModelImpl instance) =>
    <String, dynamic>{
      'emptyWeight': instance.emptyWeight,
      'grossWeight': instance.grossWeight,
    };
