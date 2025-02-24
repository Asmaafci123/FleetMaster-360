// To parse this JSON data, do
//
//     final jobsiteList = jobsiteListFromJson(jsonString);

import 'dart:convert';

import 'job_site_model/job_site_model.dart';


JobSiteList jobSiteListFromJson(String str) => JobSiteList.fromJson(json.decode(str));

String jobSiteListToJson(JobSiteList data) => json.encode(data.toJson());

class JobSiteList {
  JobSiteList({
    this.data,
  });

  List<JobSiteModel>? data;

  JobSiteList copyWith({
    List<JobSiteModel>? data,
  }) =>
      JobSiteList(
        data: data ?? this.data,
      );

  factory JobSiteList.fromJson(Map<String, dynamic> json) => JobSiteList(
    data: json["data"] == null ? null : List<JobSiteModel>.from(json["data"].map((x) => JobSiteModel.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

