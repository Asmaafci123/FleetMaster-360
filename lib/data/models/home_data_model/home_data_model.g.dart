// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HomeDataModelAdapter extends TypeAdapter<HomeDataModel> {
  @override
  final int typeId = 35;

  @override
  HomeDataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HomeDataModel(
      driver: fields[0] as UserModel,
      trips: (fields[1] as List).cast<TripModel>(),
      userUnSeenNotificationCount: fields[2] as int,
    );
  }

  @override
  void write(BinaryWriter writer, HomeDataModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.driver)
      ..writeByte(1)
      ..write(obj.trips)
      ..writeByte(2)
      ..write(obj.userUnSeenNotificationCount);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HomeDataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HomeDataModelImpl _$$HomeDataModelImplFromJson(Map<String, dynamic> json) =>
    _$HomeDataModelImpl(
      driver: UserModel.fromJson(json['driver'] as Map<String, dynamic>),
      trips: (json['trips'] as List<dynamic>)
          .map((e) => TripModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      userUnSeenNotificationCount:
          (json['userUnSeenNotificationCount'] as num).toInt(),
    );

Map<String, dynamic> _$$HomeDataModelImplToJson(_$HomeDataModelImpl instance) =>
    <String, dynamic>{
      'driver': instance.driver,
      'trips': instance.trips,
      'userUnSeenNotificationCount': instance.userUnSeenNotificationCount,
    };
