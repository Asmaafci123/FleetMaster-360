// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_tools_result_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PostToolsResultResponseModelAdapter
    extends TypeAdapter<PostToolsResultResponseModel> {
  @override
  final int typeId = 45;

  @override
  PostToolsResultResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PostToolsResultResponseModel(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as DataInfoModel,
    );
  }

  @override
  void write(BinaryWriter writer, PostToolsResultResponseModel obj) {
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
      other is PostToolsResultResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PostToolsResultResponseModelImpl _$$PostToolsResultResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PostToolsResultResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: DataInfoModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PostToolsResultResponseModelImplToJson(
        _$PostToolsResultResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
