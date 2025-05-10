import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../sub_trip_start_data_model/sub_trip_start_data-model.dart';
part 'get_sub_trip_start_response.freezed.dart';
part 'get_sub_trip_start_response.g.dart';

@HiveType(typeId: 200)
@freezed
class GetSubTripStartResponse with _$GetSubTripStartResponse{
  factory GetSubTripStartResponse({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final SubTripStartDataModel data,
  }) = _GetSubTripStartResponse;
  factory GetSubTripStartResponse.fromJson(Map<String, dynamic> json) => _$GetSubTripStartResponseFromJson(json);
}