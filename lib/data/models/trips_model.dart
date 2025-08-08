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

  factory TripsModel.fromJson(Map<String, dynamic> json) {
    // لو جاي من الريموت (فيه "risks")
    if (json["data"] is Map && json["data"]["risks"] != null) {
      return TripsModel(
        data: List<RiskModel>.from(
          json["data"]["risks"].map((x) => RiskModel.fromJson(x)),
        ),
      );
    }
    // لو جاي من قاعدة البيانات مباشرة
    else if (json["data"] is List) {
      return TripsModel(
        data: List<RiskModel>.from(
          json["data"].map((x) => RiskModel.fromJson(x)),
        ),
      );
    } else {
      return TripsModel(data: []);
    }
  }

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
