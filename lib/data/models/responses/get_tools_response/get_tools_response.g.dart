// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_tools_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GetToolsResponseModelAdapter extends TypeAdapter<GetToolsResponseModel> {
  @override
  final int typeId = 41;

  @override
  GetToolsResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GetToolsResponseModel(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as QuestionDataModel,
    );
  }

  @override
  void write(BinaryWriter writer, GetToolsResponseModel obj) {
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
      other is GetToolsResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetToolsResponseModelImpl _$$GetToolsResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GetToolsResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: QuestionDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GetToolsResponseModelImplToJson(
        _$GetToolsResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
