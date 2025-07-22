// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loading_driver_comment_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LoadingDriverCommentDataModelAdapter
    extends TypeAdapter<LoadingDriverCommentDataModel> {
  @override
  final int typeId = 300;

  @override
  LoadingDriverCommentDataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LoadingDriverCommentDataModel(
      screen: fields[0] as String?,
      isConverted: fields[1] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, LoadingDriverCommentDataModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.screen)
      ..writeByte(1)
      ..write(obj.isConverted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoadingDriverCommentDataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoadingDriverCommentDataModelImpl
    _$$LoadingDriverCommentDataModelImplFromJson(Map<String, dynamic> json) =>
        _$LoadingDriverCommentDataModelImpl(
          screen: json['screen'] as String?,
          isConverted: json['isConverted'] as bool?,
        );

Map<String, dynamic> _$$LoadingDriverCommentDataModelImplToJson(
        _$LoadingDriverCommentDataModelImpl instance) =>
    <String, dynamic>{
      'screen': instance.screen,
      'isConverted': instance.isConverted,
    };
