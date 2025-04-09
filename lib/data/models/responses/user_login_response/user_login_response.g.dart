// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserLoginResponseModelImpl _$$UserLoginResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$UserLoginResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: UserLoginDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$UserLoginResponseModelImplToJson(
        _$UserLoginResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
