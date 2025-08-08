// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sub_trip_start_data-model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SubTripStartDataModelAdapter extends TypeAdapter<SubTripStartDataModel> {
  @override
  final int typeId = 201;

  @override
  SubTripStartDataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SubTripStartDataModel(
      medicalStatus: fields[0] as bool?,
      screen: fields[1] as String?,
      isConverted: fields[2] as bool?,
      preCheckQuestions: (fields[3] as List?)?.cast<QuestionModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, SubTripStartDataModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.medicalStatus)
      ..writeByte(1)
      ..write(obj.screen)
      ..writeByte(2)
      ..write(obj.isConverted)
      ..writeByte(3)
      ..write(obj.preCheckQuestions);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SubTripStartDataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubTripStartDataModelImpl _$$SubTripStartDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubTripStartDataModelImpl(
      medicalStatus: json['medicalStatus'] as bool?,
      screen: json['screen'] as String?,
      isConverted: json['isConverted'] as bool?,
      preCheckQuestions: (json['preCheckQuestions'] as List<dynamic>?)
          ?.map((e) => QuestionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$SubTripStartDataModelImplToJson(
        _$SubTripStartDataModelImpl instance) =>
    <String, dynamic>{
      'medicalStatus': instance.medicalStatus,
      'screen': instance.screen,
      'isConverted': instance.isConverted,
      'preCheckQuestions': instance.preCheckQuestions,
    };
