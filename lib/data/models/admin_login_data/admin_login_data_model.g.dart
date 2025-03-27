// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_login_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminLoginDataModelImpl _$$AdminLoginDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AdminLoginDataModelImpl(
      tokenModel:
          TokenModel.fromJson(json['tokenModel'] as Map<String, dynamic>),
      userNumber: (json['userNumber'] as num?)?.toInt(),
      termsAndConditionsAccept: json['termsAndConditionsAccept'] as bool?,
    );

Map<String, dynamic> _$$AdminLoginDataModelImplToJson(
        _$AdminLoginDataModelImpl instance) =>
    <String, dynamic>{
      'tokenModel': instance.tokenModel,
      'userNumber': instance.userNumber,
      'termsAndConditionsAccept': instance.termsAndConditionsAccept,
    };
