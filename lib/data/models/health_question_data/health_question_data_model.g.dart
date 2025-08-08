// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_question_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class QuestionDataModelAdapter extends TypeAdapter<QuestionDataModel> {
  @override
  final int typeId = 40;

  @override
  QuestionDataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuestionDataModel(
      preCheckQuestions: (fields[0] as List).cast<QuestionModel>(),
      isConverted: fields[1] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, QuestionDataModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.preCheckQuestions)
      ..writeByte(1)
      ..write(obj.isConverted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuestionDataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuestionDataModelImpl _$$QuestionDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$QuestionDataModelImpl(
      preCheckQuestions: (json['preCheckQuestions'] as List<dynamic>)
          .map((e) => QuestionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      isConverted: json['isConverted'] as bool,
    );

Map<String, dynamic> _$$QuestionDataModelImplToJson(
        _$QuestionDataModelImpl instance) =>
    <String, dynamic>{
      'preCheckQuestions': instance.preCheckQuestions,
      'isConverted': instance.isConverted,
    };
