// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preCheck_question_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PreCheckQuestionModelAdapter extends TypeAdapter<PreCheckQuestionModel> {
  @override
  final int typeId = 36;

  @override
  PreCheckQuestionModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PreCheckQuestionModel(
      questionId: fields[0] as int?,
      questionName: fields[1] as String?,
      questionNAnswers: (fields[2] as List?)?.cast<AnswerModel>(),
      questionCategory: fields[3] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, PreCheckQuestionModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.questionId)
      ..writeByte(1)
      ..write(obj.questionName)
      ..writeByte(2)
      ..write(obj.questionNAnswers)
      ..writeByte(3)
      ..write(obj.questionCategory);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PreCheckQuestionModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PreCheckQuestionModelImpl _$$PreCheckQuestionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PreCheckQuestionModelImpl(
      questionId: (json['questionId'] as num?)?.toInt(),
      questionName: json['questionName'] as String?,
      questionNAnswers: (json['questionNAnswers'] as List<dynamic>?)
          ?.map((e) => AnswerModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      questionCategory: json['questionCategory'] as String?,
    );

Map<String, dynamic> _$$PreCheckQuestionModelImplToJson(
        _$PreCheckQuestionModelImpl instance) =>
    <String, dynamic>{
      'questionId': instance.questionId,
      'questionName': instance.questionName,
      'questionNAnswers': instance.questionNAnswers,
      'questionCategory': instance.questionCategory,
    };
