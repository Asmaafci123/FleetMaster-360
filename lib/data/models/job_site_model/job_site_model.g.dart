// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_site_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class JobSiteModelAdapter extends TypeAdapter<JobSiteModel> {
  @override
  final int typeId = 8;

  @override
  JobSiteModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return JobSiteModel(
      jobSiteId: fields[0] as String,
      lat: fields[1] as String,
      long: fields[2] as String,
      jobSiteEn: fields[3] as String,
      jobSiteAr: fields[4] as String,
      image: fields[5] as String,
      riskAr: fields[6] as String,
      riskEn: fields[7] as String,
    );
  }

  @override
  void write(BinaryWriter writer, JobSiteModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.jobSiteId)
      ..writeByte(1)
      ..write(obj.lat)
      ..writeByte(2)
      ..write(obj.long)
      ..writeByte(3)
      ..write(obj.jobSiteEn)
      ..writeByte(4)
      ..write(obj.jobSiteAr)
      ..writeByte(5)
      ..write(obj.image)
      ..writeByte(6)
      ..write(obj.riskAr)
      ..writeByte(7)
      ..write(obj.riskEn);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is JobSiteModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$JobSiteModelImpl _$$JobSiteModelImplFromJson(Map<String, dynamic> json) =>
    _$JobSiteModelImpl(
      jobSiteId: json['jobSiteId'] as String,
      lat: json['lat'] as String,
      long: json['long'] as String,
      jobSiteEn: json['jobSiteEn'] as String,
      jobSiteAr: json['jobSiteAr'] as String,
      image: json['image'] as String,
      riskAr: json['riskAr'] as String,
      riskEn: json['riskEn'] as String,
    );

Map<String, dynamic> _$$JobSiteModelImplToJson(_$JobSiteModelImpl instance) =>
    <String, dynamic>{
      'jobSiteId': instance.jobSiteId,
      'lat': instance.lat,
      'long': instance.long,
      'jobSiteEn': instance.jobSiteEn,
      'jobSiteAr': instance.jobSiteAr,
      'image': instance.image,
      'riskAr': instance.riskAr,
      'riskEn': instance.riskEn,
    };
