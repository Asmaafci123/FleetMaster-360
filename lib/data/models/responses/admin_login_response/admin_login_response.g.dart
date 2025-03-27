// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminLoginResponseModelImpl _$$AdminLoginResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AdminLoginResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: AdminLoginDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$AdminLoginResponseModelImplToJson(
        _$AdminLoginResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };
