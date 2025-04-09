// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_user_info_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetUserInfoResponseModelImpl _$$GetUserInfoResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GetUserInfoResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: UserModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GetUserInfoResponseModelImplToJson(
        _$GetUserInfoResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
