// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LocationModelAdapter extends TypeAdapter<LocationModel> {
  @override
  final int typeId = 29;

  @override
  LocationModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LocationModel(
      tripLocationId: fields[0] as int?,
      customerName: fields[1] as String?,
      customerPhoneNumber: fields[2] as String?,
      recipientName: fields[3] as String?,
      recipientPhoneNumber: fields[4] as String?,
      locationStatus: fields[5] as bool?,
      address: fields[6] as String?,
      materialType: fields[7] as String?,
      lat: fields[8] as double?,
      lng: fields[9] as double?,
      qty: fields[10] as double?,
      remainqty: fields[11] as double?,
      locationType: fields[12] as int?,
      arrivalFlag: fields[13] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, LocationModel obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.tripLocationId)
      ..writeByte(1)
      ..write(obj.customerName)
      ..writeByte(2)
      ..write(obj.customerPhoneNumber)
      ..writeByte(3)
      ..write(obj.recipientName)
      ..writeByte(4)
      ..write(obj.recipientPhoneNumber)
      ..writeByte(5)
      ..write(obj.locationStatus)
      ..writeByte(6)
      ..write(obj.address)
      ..writeByte(7)
      ..write(obj.materialType)
      ..writeByte(8)
      ..write(obj.lat)
      ..writeByte(9)
      ..write(obj.lng)
      ..writeByte(10)
      ..write(obj.qty)
      ..writeByte(11)
      ..write(obj.remainqty)
      ..writeByte(12)
      ..write(obj.locationType)
      ..writeByte(13)
      ..write(obj.arrivalFlag);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocationModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LocationModelImpl _$$LocationModelImplFromJson(Map<String, dynamic> json) =>
    _$LocationModelImpl(
      tripLocationId: (json['tripLocationId'] as num?)?.toInt(),
      customerName: json['customerName'] as String?,
      customerPhoneNumber: json['customerPhoneNumber'] as String?,
      recipientName: json['recipientName'] as String?,
      recipientPhoneNumber: json['recipientPhoneNumber'] as String?,
      locationStatus: json['locationStatus'] as bool?,
      address: json['address'] as String?,
      materialType: json['materialType'] as String?,
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
      qty: (json['qty'] as num?)?.toDouble(),
      remainqty: (json['remainqty'] as num?)?.toDouble(),
      locationType: (json['locationType'] as num?)?.toInt(),
      arrivalFlag: json['arrivalFlag'] as bool?,
    );

Map<String, dynamic> _$$LocationModelImplToJson(_$LocationModelImpl instance) =>
    <String, dynamic>{
      'tripLocationId': instance.tripLocationId,
      'customerName': instance.customerName,
      'customerPhoneNumber': instance.customerPhoneNumber,
      'recipientName': instance.recipientName,
      'recipientPhoneNumber': instance.recipientPhoneNumber,
      'locationStatus': instance.locationStatus,
      'address': instance.address,
      'materialType': instance.materialType,
      'lat': instance.lat,
      'lng': instance.lng,
      'qty': instance.qty,
      'remainqty': instance.remainqty,
      'locationType': instance.locationType,
      'arrivalFlag': instance.arrivalFlag,
    };
