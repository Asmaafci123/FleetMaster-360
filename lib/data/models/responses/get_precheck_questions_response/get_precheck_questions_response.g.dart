// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_precheck_questions_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GetPreCheckQuestionsResponseModelAdapter
    extends TypeAdapter<GetPreCheckQuestionsResponseModel> {
  @override
  final int typeId = 45;

  @override
  GetPreCheckQuestionsResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GetPreCheckQuestionsResponseModel(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as QuestionDataModel,
    );
  }

  @override
  void write(BinaryWriter writer, GetPreCheckQuestionsResponseModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.flag)
      ..writeByte(1)
      ..write(obj.message)
      ..writeByte(2)
      ..write(obj.data);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GetPreCheckQuestionsResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetPreCheckQuestionsResponseModelImpl
    _$$GetPreCheckQuestionsResponseModelImplFromJson(
            Map<String, dynamic> json) =>
        _$GetPreCheckQuestionsResponseModelImpl(
          flag: json['flag'] as bool,
          message: json['message'] as String,
          data:
              QuestionDataModel.fromJson(json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$GetPreCheckQuestionsResponseModelImplToJson(
        _$GetPreCheckQuestionsResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
