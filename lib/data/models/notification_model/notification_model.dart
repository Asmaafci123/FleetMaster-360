import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

@HiveType(typeId: 300)
@freezed
class NotificationModel with _$NotificationModel{
  factory NotificationModel({
    @HiveField(0) required final int? notificationId,
    @HiveField(1)
    required final String? notificationTitle,
    @HiveField(2) required final String? notificationDescription,
    @HiveField(3)
    required final DateTime? notificationTime,
    @HiveField(4)
    required final bool?  notificationStatus,
  }) = _NotificationModel;
  factory  NotificationModel.fromJson(Map<String, dynamic> json) => _$NotificationModelFromJson(json);
}