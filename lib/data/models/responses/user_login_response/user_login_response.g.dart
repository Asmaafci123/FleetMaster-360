// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_login_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserLoginResponseModelAdapter
    extends TypeAdapter<UserLoginResponseModel> {
  @override
  final int typeId = 23;

  @override
  UserLoginResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserLoginResponseModel(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as UserLoginDataModel,
    );
  }

  @override
  void write(BinaryWriter writer, UserLoginResponseModel obj) {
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
      other is UserLoginResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserLoginResponseModelImpl _$$UserLoginResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$UserLoginResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: UserLoginDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$UserLoginResponseModelImplToJson(
        _$UserLoginResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
