import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../trip_updates/trip_updates_model.dart';
part 'send_take5_response.freezed.dart';
part 'send_take5_response.g.dart';

@HiveType(typeId: 151)
@freezed
class SendTake5ResponseModel with _$SendTake5ResponseModel{
  factory SendTake5ResponseModel({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final TripUpdates? data,
  }) = _SendTake5ResponseModel;
  factory  SendTake5ResponseModel.fromJson(Map<String, dynamic> json) => _$SendTake5ResponseModelFromJson(json);
}