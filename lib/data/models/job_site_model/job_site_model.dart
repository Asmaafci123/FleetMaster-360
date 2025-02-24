import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'job_site_model.freezed.dart';
part 'job_site_model.g.dart';

@HiveType(typeId: 8)// unique id
@freezed
class JobSiteModel with _$JobSiteModel {
  factory JobSiteModel({
    @HiveField(0)
    required final String jobSiteId,
    @HiveField(1)
    required final String lat,
    @HiveField(2)
    required final String long,
    @HiveField(3)
    required final String jobSiteEn,
    @HiveField(4)
    required final String jobSiteAr,
    @HiveField(5)
    required final  String image,
  @HiveField(6)
  required final  String riskAr,
    @HiveField(6)
    required final  String riskEn,
  }) = _JobSiteModel;
  factory  JobSiteModel.fromJson(Map<String, dynamic> json) => _$JobSiteModelFromJson(json);
}