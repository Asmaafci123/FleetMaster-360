import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'token_model.freezed.dart';
part 'token_model.g.dart';

@HiveType(typeId: 6)// unique id
@freezed
class TokenModel with _$TokenModel  {
  factory TokenModel({
    @HiveField(0)
    required final String accessToken,
    @HiveField(1)
    required final String refreshToken,
  }) = _TokenModel;
  factory  TokenModel.fromJson(Map<String, dynamic> json) => _$TokenModelFromJson(json);
}