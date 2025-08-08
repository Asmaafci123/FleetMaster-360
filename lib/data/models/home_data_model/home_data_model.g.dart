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
      isConverted: fields[0] as bool?,
      driver: fields[1] as UserModel,
      trips: (fields[2] as List).cast<TripModel>(),
      userUnSeenNotificationCount: fields[3] as int,
      plant: fields[4] as LocationModel?,
      screen: fields[5] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, HomeDataModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.isConverted)
      ..writeByte(1)
      ..write(obj.driver)
      ..writeByte(2)
      ..write(obj.trips)
      ..writeByte(3)
      ..write(obj.userUnSeenNotificationCount)
      ..writeByte(4)
      ..write(obj.plant)
      ..writeByte(5)
      ..write(obj.screen);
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
      isConverted: json['isConverted'] as bool?,
      driver: UserModel.fromJson(json['driver'] as Map<String, dynamic>),
      trips: (json['trips'] as List<dynamic>)
          .map((e) => TripModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      userUnSeenNotificationCount:
          (json['userUnSeenNotificationCount'] as num).toInt(),
      plant: json['plant'] == null
          ? null
          : LocationModel.fromJson(json['plant'] as Map<String, dynamic>),
      screen: json['screen'] as String?,
    );

Map<String, dynamic> _$$HomeDataModelImplToJson(_$HomeDataModelImpl instance) =>
    <String, dynamic>{
      'isConverted': instance.isConverted,
      'driver': instance.driver,
      'trips': instance.trips,
      'userUnSeenNotificationCount': instance.userUnSeenNotificationCount,
      'plant': instance.plant,
      'screen': instance.screen,
    };
