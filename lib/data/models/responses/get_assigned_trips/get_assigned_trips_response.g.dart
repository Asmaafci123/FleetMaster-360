// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_assigned_trips_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GetAssignedTripsResponseModelAdapter
    extends TypeAdapter<GetAssignedTripsResponseModel> {
  @override
  final int typeId = 3;

  @override
  GetAssignedTripsResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GetAssignedTripsResponseModel(
      message: fields[0] as String,
      data: (fields[1] as List).cast<TripModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, GetAssignedTripsResponseModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.message)
      ..writeByte(1)
      ..write(obj.data);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GetAssignedTripsResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetAssignedTripsResponseModelImpl
    _$$GetAssignedTripsResponseModelImplFromJson(Map<String, dynamic> json) =>
        _$GetAssignedTripsResponseModelImpl(
          message: json['message'] as String,
          data: (json['data'] as List<dynamic>)
              .map((e) => TripModel.fromJson(e as Map<String, dynamic>))
              .toList(),
        );

Map<String, dynamic> _$$GetAssignedTripsResponseModelImplToJson(
        _$GetAssignedTripsResponseModelImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };
