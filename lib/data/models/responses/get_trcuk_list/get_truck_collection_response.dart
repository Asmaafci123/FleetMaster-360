import 'package:fms/data/models/trip_model/trip_model.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'get_truck_collection_response.freezed.dart';
part 'get_truck_collection_response.g.dart';

@HiveType(typeId: 21)// unique id
@freezed
class GetTucksCollectionResponseModel with _$GetTucksCollectionResponseModel {
  factory GetTucksCollectionResponseModel({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final List<TruckModel> data,
  }) = _GetTucksCollectionResponseModel;
  factory  GetTucksCollectionResponseModel.fromJson(Map<String, dynamic> json) => _$GetTucksCollectionResponseModelFromJson(json);
}