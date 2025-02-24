import 'dart:convert';

import 'risk_model/risk_model.dart';

TripsModel tripsModelFromJson(String str) =>
    TripsModel.fromJson(json.decode(str));

String tripsModelToJson(TripsModel data) => json.encode(data.toJson());

class TripsModel {
  TripsModel({
    required this.data,
  });

  List<RiskModel> data;

  TripsModel copyWith({
    required List<RiskModel> data,
  }) {
    return TripsModel(
      data: data ?? this.data,
    );
  }

  factory TripsModel.fromJson(Map<String, dynamic> json) => TripsModel(
    data:  List<RiskModel>.from(
      json["data"].map(
            (x) => RiskModel.fromJson(x),
      ),
    ),
  );

//  factory TripsModel.fromSqlJson(Map<String, dynamic> json) => TripsModel(
//    data: json["data"] == null ? null : List<RiskModel>.from(json["data"].map((x) => RiskModel.fromSqlJson(x))),
//  );

  Map<String, dynamic> toJson() => {
    "data": data == null
        ? null
        : List<dynamic>.from(
      data.map(
            (x) => x.toJson(),
      ),
    ),
  };
}
