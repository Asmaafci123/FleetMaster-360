
import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'loading_driver_comment_data_model.freezed.dart';
part 'loading_driver_comment_data_model.g.dart';

@HiveType(typeId:300)// unique id
@freezed
class LoadingDriverCommentDataModel with _$LoadingDriverCommentDataModel{
  factory LoadingDriverCommentDataModel({
    @HiveField(0)
    required final String screen,
    @HiveField(1)
    required final String isConverted,
  }) = _LoadingDriverCommentDataModel;
  factory LoadingDriverCommentDataModel.fromJson(Map<String, dynamic> json) => _$LoadingDriverCommentDataModelFromJson(json);
}