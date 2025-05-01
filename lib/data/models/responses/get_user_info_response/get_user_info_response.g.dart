// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_user_info_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GetUserInfoResponseModelAdapter
    extends TypeAdapter<GetUserInfoResponseModel> {
  @override
  final int typeId = 32;

  @override
  GetUserInfoResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GetUserInfoResponseModel(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as UserModel,
    );
  }

  @override
  void write(BinaryWriter writer, GetUserInfoResponseModel obj) {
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
      other is GetUserInfoResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetUserInfoResponseModelImpl _$$GetUserInfoResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GetUserInfoResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: UserModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GetUserInfoResponseModelImplToJson(
        _$GetUserInfoResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
