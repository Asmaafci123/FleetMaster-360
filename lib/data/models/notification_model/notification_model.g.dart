// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class NotificationModelAdapter extends TypeAdapter<NotificationModel> {
  @override
  final int typeId = 300;

  @override
  NotificationModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return NotificationModel(
      notificationId: fields[0] as int?,
      notificationTitle: fields[1] as String?,
      notificationDescription: fields[2] as String?,
      notificationTime: fields[3] as DateTime?,
      notificationStatus: fields[4] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, NotificationModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.notificationId)
      ..writeByte(1)
      ..write(obj.notificationTitle)
      ..writeByte(2)
      ..write(obj.notificationDescription)
      ..writeByte(3)
      ..write(obj.notificationTime)
      ..writeByte(4)
      ..write(obj.notificationStatus);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NotificationModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NotificationModelImpl _$$NotificationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$NotificationModelImpl(
      notificationId: (json['notificationId'] as num?)?.toInt(),
      notificationTitle: json['notificationTitle'] as String?,
      notificationDescription: json['notificationDescription'] as String?,
      notificationTime: json['notificationTime'] == null
          ? null
          : DateTime.parse(json['notificationTime'] as String),
      notificationStatus: json['notificationStatus'] as bool?,
    );

Map<String, dynamic> _$$NotificationModelImplToJson(
        _$NotificationModelImpl instance) =>
    <String, dynamic>{
      'notificationId': instance.notificationId,
      'notificationTitle': instance.notificationTitle,
      'notificationDescription': instance.notificationDescription,
      'notificationTime': instance.notificationTime?.toIso8601String(),
      'notificationStatus': instance.notificationStatus,
    };
