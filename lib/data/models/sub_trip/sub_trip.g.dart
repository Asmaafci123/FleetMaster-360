// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sub_trip.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SubTripModelAdapter extends TypeAdapter<SubTripModel> {
  @override
  final int typeId = 29;

  @override
  SubTripModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SubTripModel(
      truckNumber: fields[0] as String?,
      truckId: fields[1] as String,
      tripId: fields[2] as String?,
      material: fields[3] as String?,
      quantity: fields[4] as double?,
      status: fields[5] as String?,
      start: fields[6] as int?,
      fromAddress: fields[7] as String?,
      toAddress: fields[8] as String?,
      fromDate: fields[9] as String?,
      toDate: fields[10] as String?,
      tripType: fields[11] as int?,
      fromLocations: (fields[12] as List?)?.cast<LocationModel>(),
      toLocations: (fields[13] as List?)?.cast<LocationModel>(),
      isConverted: fields[14] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, SubTripModel obj) {
    writer
      ..writeByte(15)
      ..writeByte(0)
      ..write(obj.truckNumber)
      ..writeByte(1)
      ..write(obj.truckId)
      ..writeByte(2)
      ..write(obj.tripId)
      ..writeByte(3)
      ..write(obj.material)
      ..writeByte(4)
      ..write(obj.quantity)
      ..writeByte(5)
      ..write(obj.status)
      ..writeByte(6)
      ..write(obj.start)
      ..writeByte(7)
      ..write(obj.fromAddress)
      ..writeByte(8)
      ..write(obj.toAddress)
      ..writeByte(9)
      ..write(obj.fromDate)
      ..writeByte(10)
      ..write(obj.toDate)
      ..writeByte(11)
      ..write(obj.tripType)
      ..writeByte(12)
      ..write(obj.fromLocations)
      ..writeByte(13)
      ..write(obj.toLocations)
      ..writeByte(14)
      ..write(obj.isConverted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SubTripModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubTripModelImpl _$$SubTripModelImplFromJson(Map<String, dynamic> json) =>
    _$SubTripModelImpl(
      truckNumber: json['truckNumber'] as String?,
      truckId: json['truckId'] as String,
      tripId: json['tripId'] as String?,
      material: json['material'] as String?,
      quantity: (json['quantity'] as num?)?.toDouble(),
      status: json['status'] as String?,
      start: (json['start'] as num?)?.toInt(),
      fromAddress: json['fromAddress'] as String?,
      toAddress: json['toAddress'] as String?,
      fromDate: json['fromDate'] as String?,
      toDate: json['toDate'] as String?,
      tripType: (json['tripType'] as num?)?.toInt(),
      fromLocations: (json['fromLocations'] as List<dynamic>?)
          ?.map((e) => LocationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      toLocations: (json['toLocations'] as List<dynamic>?)
          ?.map((e) => LocationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      isConverted: json['isConverted'] as bool?,
    );

Map<String, dynamic> _$$SubTripModelImplToJson(_$SubTripModelImpl instance) =>
    <String, dynamic>{
      'truckNumber': instance.truckNumber,
      'truckId': instance.truckId,
      'tripId': instance.tripId,
      'material': instance.material,
      'quantity': instance.quantity,
      'status': instance.status,
      'start': instance.start,
      'fromAddress': instance.fromAddress,
      'toAddress': instance.toAddress,
      'fromDate': instance.fromDate,
      'toDate': instance.toDate,
      'tripType': instance.tripType,
      'fromLocations': instance.fromLocations,
      'toLocations': instance.toLocations,
      'isConverted': instance.isConverted,
    };
