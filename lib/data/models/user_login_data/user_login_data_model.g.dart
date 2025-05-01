// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_login_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserLoginDataModelAdapter extends TypeAdapter<UserLoginDataModel> {
  @override
  final int typeId = 20;

  @override
  UserLoginDataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserLoginDataModel(
      tokenModel: fields[0] as TokenModel,
      userNumber: fields[1] as int?,
      termsAndConditionsAccept: fields[2] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, UserLoginDataModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.tokenModel)
      ..writeByte(1)
      ..write(obj.userNumber)
      ..writeByte(2)
      ..write(obj.termsAndConditionsAccept);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserLoginDataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserLoginDataModelImpl _$$UserLoginDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$UserLoginDataModelImpl(
      tokenModel:
          TokenModel.fromJson(json['tokenModel'] as Map<String, dynamic>),
      userNumber: (json['userNumber'] as num?)?.toInt(),
      termsAndConditionsAccept: json['termsAndConditionsAccept'] as bool?,
    );

Map<String, dynamic> _$$UserLoginDataModelImplToJson(
        _$UserLoginDataModelImpl instance) =>
    <String, dynamic>{
      'tokenModel': instance.tokenModel,
      'userNumber': instance.userNumber,
      'termsAndConditionsAccept': instance.termsAndConditionsAccept,
    };
