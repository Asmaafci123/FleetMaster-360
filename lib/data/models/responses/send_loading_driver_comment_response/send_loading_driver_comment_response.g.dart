// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_loading_driver_comment_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SendLoadingDriverCommentResponseAdapter
    extends TypeAdapter<SendLoadingDriverCommentResponse> {
  @override
  final int typeId = 301;

  @override
  SendLoadingDriverCommentResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SendLoadingDriverCommentResponse(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as LoadingDriverCommentDataModel?,
    );
  }

  @override
  void write(BinaryWriter writer, SendLoadingDriverCommentResponse obj) {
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
      other is SendLoadingDriverCommentResponseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SendLoadingDriverCommentResponseImpl
    _$$SendLoadingDriverCommentResponseImplFromJson(
            Map<String, dynamic> json) =>
        _$SendLoadingDriverCommentResponseImpl(
          flag: json['flag'] as bool,
          message: json['message'] as String,
          data: json['data'] == null
              ? null
              : LoadingDriverCommentDataModel.fromJson(
                  json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$SendLoadingDriverCommentResponseImplToJson(
        _$SendLoadingDriverCommentResponseImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
