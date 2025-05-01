// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserDataModelAdapter extends TypeAdapter<UserDataModel> {
  @override
  final int typeId = 11;

  @override
  UserDataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserDataModel(
      mobile: fields[0] as String,
      shipmentId: fields[1] as String,
      country: fields[2] as String,
      supportNo: fields[3] as String,
      company: fields[4] as String,
      destination: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, UserDataModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.mobile)
      ..writeByte(1)
      ..write(obj.shipmentId)
      ..writeByte(2)
      ..write(obj.country)
      ..writeByte(3)
      ..write(obj.supportNo)
      ..writeByte(4)
      ..write(obj.company)
      ..writeByte(5)
      ..write(obj.destination);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserDataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserDataModelImpl _$$UserDataModelImplFromJson(Map<String, dynamic> json) =>
    _$UserDataModelImpl(
      mobile: json['mobile'] as String,
      shipmentId: json['shipmentId'] as String,
      country: json['country'] as String,
      supportNo: json['supportNo'] as String,
      company: json['company'] as String,
      destination: json['destination'] as String,
    );

Map<String, dynamic> _$$UserDataModelImplToJson(_$UserDataModelImpl instance) =>
    <String, dynamic>{
      'mobile': instance.mobile,
      'shipmentId': instance.shipmentId,
      'country': instance.country,
      'supportNo': instance.supportNo,
      'company': instance.company,
      'destination': instance.destination,
    };
