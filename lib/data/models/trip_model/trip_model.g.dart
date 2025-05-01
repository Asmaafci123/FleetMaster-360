// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TripModelAdapter extends TypeAdapter<TripModel> {
  @override
  final int typeId = 7;

  @override
  TripModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TripModel(
      truckNumber: fields[0] as String?,
      truckId: fields[1] as String?,
      tripId: fields[2] as String?,
      loadingDriver: fields[3] as String?,
      roadDriver: fields[4] as String?,
      subTrips: (fields[5] as List?)?.cast<SubTripModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, TripModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.truckNumber)
      ..writeByte(1)
      ..write(obj.truckId)
      ..writeByte(2)
      ..write(obj.tripId)
      ..writeByte(3)
      ..write(obj.loadingDriver)
      ..writeByte(4)
      ..write(obj.roadDriver)
      ..writeByte(5)
      ..write(obj.subTrips);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TripModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TripModelImpl _$$TripModelImplFromJson(Map<String, dynamic> json) =>
    _$TripModelImpl(
      truckNumber: json['truckNumber'] as String?,
      truckId: json['truckId'] as String?,
      tripId: json['tripId'] as String?,
      loadingDriver: json['loadingDriver'] as String?,
      roadDriver: json['roadDriver'] as String?,
      subTrips: (json['subTrips'] as List<dynamic>?)
          ?.map((e) => SubTripModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TripModelImplToJson(_$TripModelImpl instance) =>
    <String, dynamic>{
      'truckNumber': instance.truckNumber,
      'truckId': instance.truckId,
      'tripId': instance.tripId,
      'loadingDriver': instance.loadingDriver,
      'roadDriver': instance.roadDriver,
      'subTrips': instance.subTrips,
    };
