// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_qty_data_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LocationQtyDataModelAdapter extends TypeAdapter<LocationQtyDataModel> {
  @override
  final int typeId = 115;

  @override
  LocationQtyDataModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LocationQtyDataModel(
      totalQty: fields[0] as double?,
      remainingQty: fields[1] as double?,
      receivedQuantities: (fields[2] as List?)?.cast<ReceivedQuantityModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, LocationQtyDataModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.totalQty)
      ..writeByte(1)
      ..write(obj.remainingQty)
      ..writeByte(2)
      ..write(obj.receivedQuantities);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocationQtyDataModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LocationQtyDataModelImpl _$$LocationQtyDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$LocationQtyDataModelImpl(
      totalQty: (json['totalQty'] as num?)?.toDouble(),
      remainingQty: (json['remainingQty'] as num?)?.toDouble(),
      receivedQuantities: (json['receivedQuantities'] as List<dynamic>?)
          ?.map(
              (e) => ReceivedQuantityModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$LocationQtyDataModelImplToJson(
        _$LocationQtyDataModelImpl instance) =>
    <String, dynamic>{
      'totalQty': instance.totalQty,
      'remainingQty': instance.remainingQty,
      'receivedQuantities': instance.receivedQuantities,
    };
