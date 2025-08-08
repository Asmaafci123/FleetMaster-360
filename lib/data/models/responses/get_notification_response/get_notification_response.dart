import 'package:fms/data/models/notification_model/notification_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'get_notification_response.freezed.dart';
part 'get_notification_response.g.dart';

@HiveType(typeId: 301)// unique id
@freezed
class GetNotificationResponseModel with _$GetNotificationResponseModel{
  factory GetNotificationResponseModel({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final List<NotificationModel> data,
  }) = _GetNotificationResponseModel;
  factory GetNotificationResponseModel.fromJson(Map<String, dynamic> json) => _$GetNotificationResponseModelFromJson(json);
}