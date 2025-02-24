// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_site_model.dart';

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
