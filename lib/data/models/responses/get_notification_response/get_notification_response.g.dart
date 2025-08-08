// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_notification_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GetNotificationResponseModelAdapter
    extends TypeAdapter<GetNotificationResponseModel> {
  @override
  final int typeId = 301;

  @override
  GetNotificationResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GetNotificationResponseModel(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: (fields[2] as List).cast<NotificationModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, GetNotificationResponseModel obj) {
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
      other is GetNotificationResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetNotificationResponseModelImpl _$$GetNotificationResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GetNotificationResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => NotificationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GetNotificationResponseModelImplToJson(
        _$GetNotificationResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
