
import 'package:fms/data/models/loading_driver_comment_data_model/loading_driver_comment_data_model.dart';
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'send_loading_driver_comment_response.freezed.dart';
part 'send_loading_driver_comment_response.g.dart';

@HiveType(typeId:301)// unique id
@freezed
class SendLoadingDriverCommentResponse with _$SendLoadingDriverCommentResponse{
  factory SendLoadingDriverCommentResponse({
    @HiveField(0)
    required final bool flag,
    @HiveField(1)
    required final String message,
    @HiveField(2)
    required final LoadingDriverCommentDataModel? data,
  }) = _SendLoadingDriverCommentResponse;
  factory SendLoadingDriverCommentResponse.fromJson(Map<String, dynamic> json) => _$SendLoadingDriverCommentResponseFromJson(json);
}