// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'risk_add_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RiskAddModelAdapter extends TypeAdapter<RiskAddModel> {
  @override
  final int typeId = 12;

  @override
  RiskAddModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RiskAddModel(
      risk_ID: fields[0] as int?,
      risk_En: fields[1] as String?,
      risk_Ar: fields[2] as String?,
      lat: fields[3] as String?,
      long: fields[4] as String?,
      distance: fields[5] as double?,
      comment: fields[6] as String?,
      riskLevel: fields[7] as String?,
      status: fields[8] as String?,
      mobileNumber: fields[9] as String?,
      shipment_Id: fields[10] as String?,
      country: fields[11] as String?,
      company: fields[12] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, RiskAddModel obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.risk_ID)
      ..writeByte(1)
      ..write(obj.risk_En)
      ..writeByte(2)
      ..write(obj.risk_Ar)
      ..writeByte(3)
      ..write(obj.lat)
      ..writeByte(4)
      ..write(obj.long)
      ..writeByte(5)
      ..write(obj.distance)
      ..writeByte(6)
      ..write(obj.comment)
      ..writeByte(7)
      ..write(obj.riskLevel)
      ..writeByte(8)
      ..write(obj.status)
      ..writeByte(9)
      ..write(obj.mobileNumber)
      ..writeByte(10)
      ..write(obj.shipment_Id)
      ..writeByte(11)
      ..write(obj.country)
      ..writeByte(12)
      ..write(obj.company);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RiskAddModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RiskAddModelImpl _$$RiskAddModelImplFromJson(Map<String, dynamic> json) =>
    _$RiskAddModelImpl(
      risk_ID: (json['risk_ID'] as num?)?.toInt(),
      risk_En: json['risk_En'] as String?,
      risk_Ar: json['risk_Ar'] as String?,
      lat: json['lat'] as String?,
      long: json['long'] as String?,
      distance: (json['distance'] as num?)?.toDouble(),
      comment: json['comment'] as String?,
      riskLevel: json['riskLevel'] as String?,
      status: json['status'] as String?,
      mobileNumber: json['mobileNumber'] as String?,
      shipment_Id: json['shipment_Id'] as String?,
      country: json['country'] as String?,
      company: json['company'] as String?,
    );

Map<String, dynamic> _$$RiskAddModelImplToJson(_$RiskAddModelImpl instance) =>
    <String, dynamic>{
      'risk_ID': instance.risk_ID,
      'risk_En': instance.risk_En,
      'risk_Ar': instance.risk_Ar,
      'lat': instance.lat,
      'long': instance.long,
      'distance': instance.distance,
      'comment': instance.comment,
      'riskLevel': instance.riskLevel,
      'status': instance.status,
      'mobileNumber': instance.mobileNumber,
      'shipment_Id': instance.shipment_Id,
      'country': instance.country,
      'company': instance.company,
    };
